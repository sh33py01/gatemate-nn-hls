#!/usr/bin/env python3
"""
mynet_narrow.py -- MyNet quantized to 8 or 10 total bits with NARROW data types, for the SODA flow.

Difference from mynet_int.py: there every tensor was int32, so Bambu built 32x32 multipliers and
32-bit memories even though the values were 16-bit. Here the input, the weights and the activations
are STORED as int8 (8 bits) or int16 (10 bits); only the accumulators are int32. The multiplier
operands are therefore 8/10-bit sign-extended values, which Bambu's bit-width analysis can shrink.

Formats (best of the bits_sweep.py search, 10,000 test images):
  8 bits : weights <8,1>  (7 fraction bits), input/activations <8,5>  (3 fraction bits)  94.53%
  10 bits: weights <10,1> (9 fraction bits), input/activations <10,6> (4 fraction bits)  95.23%
Arithmetic: values truncated (floor) and saturated; acc = sum(w*a) + (b << Fa) in int32;
hidden = clamp(ReLU(acc) / 2^Fw, max = 2^(W-1)-1) stored narrow; last layer returns acc.

  python3 hw/flow/mynet_narrow.py check  BITS model.pth test_set.npz       # accuracy + bit-exactness
  python3 hw/flow/mynet_narrow.py export BITS model.pth output/mynet_n8/01_tosa.mlir   (container)
  then: OUTFMT=int NOUT=2 bash hw/flow/flow_container.sh mynet_n8
"""
import os, re, sys
import numpy as np
import torch
import torch.nn.functional as Fn

FMT = {8: dict(W=8, Iw=1, Ia=5, dt=torch.int8), 10: dict(W=10, Iw=1, Ia=6, dt=torch.int16),
       # 32: CONTROL experiment -- exactly the int32 MyNet of mynet_int.py (ap_fixed<16,6>, int32 storage,
       # 32-bit products; identical outputs on all 10,000 test images) but written with the same gather
       # conv as the 8-bit model, so 8 vs 32 isolates the effect of the data width from the code structure
       32: dict(W=16, Iw=6, Ia=6, dt=torch.int32)}


def qnp(v, W, I):
    F = W - I
    r = np.floor(np.asarray(v, np.float64) * 2 ** F).astype(np.int64)
    return np.clip(r, -2 ** (W - 1), 2 ** (W - 1) - 1)


def fc_names(sd):
    n = len([k for k in sd if k.startswith('fc') and k.endswith('.weight')])
    return [f'fc{i}' for i in range(1, n + 1)]


class MyNetNarrow(torch.nn.Module):
    """conv and fc layers are written as explicit multiply + sum(dtype=int32), NOT Fn.conv2d / matmul:
    torch-mlir lowers integer conv2d/matmul with a 64-bit accumulator, which made Bambu build a
    32x32 multiplier and 64-bit adders even for int8 data (narrow_probe2.py / narrow_probe3.py).
    Products are computed in int16 for 8 bits (8x8 -> 16 bits fits) and int32 for 10 bits.
    Constants are int32 tensors (a Python number becomes an i64 constant in torch-mlir)."""

    def __init__(self, sd, bits, conv=None):
        super().__init__()
        self.conv = conv or os.environ.get('MYNET_CONV', 'gather')     # 'gather' (default) | 'slices'
        f = FMT[bits]; self.W, self.dt = f['W'], f['dt']
        self.pt = torch.int16 if bits <= 8 else torch.int32           # product type
        self.Fw, self.Fa = f['W'] - f['Iw'], f['W'] - f['Ia']
        self.names = fc_names(sd)
        wq = lambda k: torch.from_numpy(qnp(sd[k].numpy(), f['W'], f['Iw']))
        # weight constants: torch-mlir's importer rejects int16 constant tensors ("Unsupported import
        # tensor type ... CPUShortType"), so int16 formats (10 bits) keep their weights in int32 buffers;
        # int8 constants are accepted. Values are identical, only the storage type differs.
        self.wdt = torch.int32 if self.dt == torch.int16 else self.dt
        self.register_buffer('cw', wq('conv.weight').to(self.wdt))                    # [1,1,5,5]
        self.register_buffer('cb', (wq('conv.bias') << self.Fa).to(torch.int32).reshape(1, 1))
        for n in self.names:
            self.register_buffer(n + '_wt', wq(n + '.weight').t().contiguous().to(self.wdt))  # in x out
            self.register_buffer(n + '_b', (wq(n + '.bias') << self.Fa).to(torch.int32).reshape(1, -1))
        # gather conv: padded row/column 2*o+k for output o (0..15) and kernel tap k (0..4), int32 indices
        o, k = torch.arange(16, dtype=torch.int32), torch.arange(5, dtype=torch.int32)
        self.register_buffer('gidx', (2 * o.reshape(16, 1) + k.reshape(1, 5)).reshape(80))
        self.register_buffer('div', torch.tensor(2 ** self.Fw, dtype=torch.int32))
        self.register_buffer('amax', torch.tensor(2 ** (self.W - 1) - 1, dtype=torch.int32))

    def requant(self, acc):                       # int32 -> narrow activation (ReLU, truncate, saturate)
        h = torch.div(torch.relu(acc), self.div, rounding_mode='trunc')
        return torch.minimum(h, self.amax).to(self.dt)

    def conv_slices(self, x):                     # 25 shifted slices: 25 separate loops (too big in Bambu)
        xp = Fn.pad(x.to(self.pt), (2, 2, 2, 2))
        w = self.cw.to(self.pt)
        acc = None
        for i in range(5):
            for j in range(5):
                t = (xp[:, :, i:i + 32:2, j:j + 32:2] * w[0, 0, i, j]).to(torch.int32)
                acc = t if acc is None else acc + t
        return acc

    def conv_gather(self, x):                     # gather once (2 index_selects), then ONE multiply loop + sums
        # narrow_bisect.py: Fn.pad on int8 crashes torch-mlir, and sum over two dims at once fails ->
        # pad in the product type (int16/int32) and sum over one dimension at a time.
        xp = Fn.pad(x.to(self.pt), (2, 2, 2, 2))[0, 0]                         # [36,36]
        rows = torch.index_select(xp, 0, self.gidx)                            # [80,36]
        pat = torch.index_select(rows, 1, self.gidx).reshape(16, 5, 16, 5)     # [oy,i,ox,j]
        w = self.cw.to(self.pt).reshape(1, 5, 1, 5)
        return (pat * w).sum(3, dtype=torch.int32).sum(1, dtype=torch.int32)   # [16,16] int32

    def forward(self, x):                         # x: int8/int16 [1,1,32,32]
        acc = self.conv_gather(x) if self.conv == 'gather' else self.conv_slices(x)
        h = self.requant(acc.reshape(1, 256) + self.cb)                        # [1,256] narrow
        for i, n in enumerate(self.names):
            wt = getattr(self, n + '_wt').to(self.pt)
            acc = (h.to(self.pt).unsqueeze(2) * wt.unsqueeze(0)).sum(1, dtype=torch.int32) + getattr(self, n + '_b')
            if i == len(self.names) - 1:
                return acc
            h = self.requant(acc)


def numpy_reference(sd, X, bits):
    f = FMT[bits]; W, Fw = f['W'], f['W'] - f['Iw']; Fa = W - f['Ia']
    wq = lambda k: qnp(sd[k].numpy(), W, f['Iw'])
    xq = qnp(X, W, f['Ia'])
    cw, cb = wq('conv.weight'), wq('conv.bias')
    xp = np.pad(xq, ((0, 0), (2, 2), (2, 2)))
    acc = np.full((len(X), 16, 16), cb[0] << Fa, np.int64)
    for i in range(5):
        for j in range(5):
            acc += cw[0, 0, i, j] * xp[:, i:i + 32:2, j:j + 32:2]
    rq = lambda a: np.clip(np.maximum(a, 0) >> Fw, 0, 2 ** (W - 1) - 1)
    h = rq(acc).reshape(len(X), 256)
    names = fc_names(sd)
    for k, n in enumerate(names):
        acc = h @ wq(n + '.weight').T + (wq(n + '.bias') << Fa)
        h = acc if k == len(names) - 1 else rq(acc)
    return h


def load_sd(path):
    return {k: v.float() for k, v in torch.load(path, map_location='cpu').items()}


def check(bits, pth, data):
    sd = load_sd(pth); d = np.load(data)
    X, Y = d['x'][:, 0].astype(np.float64), d['y']
    f = FMT[bits]
    ref = numpy_reference(sd, X, bits)
    print(f"{bits} bits: weights <{f['W']},{f['Iw']}>, activations <{f['W']},{f['Ia']}>, stored as {f['dt']}")
    print(f"integer accuracy (10,000 test images): {100 * (ref.argmax(1) == Y).mean():.2f}%   (float32 95.31%)")
    print(f"largest |accumulator| at the output: {np.abs(ref).max()}  ({int(np.abs(ref).max()).bit_length() + 1} bits)")
    n = 200
    m = MyNetNarrow(sd, bits).eval()
    xq = torch.from_numpy(qnp(X[:n], f['W'], f['Ia'])).to(f['dt'])[:, None]
    with torch.no_grad():
        out = torch.cat([m(xq[k:k + 1]) for k in range(n)]).numpy()
    print(f"PyTorch narrow module vs numpy reference: {int((out == ref[:n]).all(1).sum())}/{n} bit-exact")


def export(bits, pth, out):
    sd = load_sd(pth)
    model = MyNetNarrow(sd, bits).eval()
    x = torch.ones(1, 1, 32, 32, dtype=FMT[bits]['dt'])
    try:
        from torch_mlir import torchscript as tm
    except ImportError:
        import torch_mlir as tm
    text = str(tm.compile(model, x, output_type="linalg-on-tensors", use_tracing=True))
    os.makedirs(os.path.dirname(os.path.abspath(out)), exist_ok=True)
    open(out, 'w').write(text)
    nf = len(re.findall(r'\bf32\b|\bf64\b|xf32|xf64', text))
    ity = sorted(set(re.findall(r'x(i(?:8|16|32|64))>', text)))
    n64 = len(re.findall(r'arith\.\w+ .*: i64', text))
    print(f"wrote {out}: {len(text.splitlines())} lines, float types: {nf}, tensor element types: {ity}, "
          f"i64 arithmetic lines: {n64}")
    with torch.no_grad():
        print("expected RTL_OUT " + " ".join(str(v) for v in model(x)[0].tolist()) + "   (input: all raw values = 1)")


if __name__ == '__main__':
    if len(sys.argv) != 5 or sys.argv[1] not in ('check', 'export') or int(sys.argv[2]) not in FMT:
        raise SystemExit(__doc__)
    (check if sys.argv[1] == 'check' else export)(int(sys.argv[2]), sys.argv[3], sys.argv[4])
