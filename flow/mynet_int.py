#!/usr/bin/env python3
"""
mynet_int.py -- MyNet without floating point, for the SODA flow.

The trained float32 MyNet is quantized after training to ap_fixed<16,6>-style integers
(value x 2^10, truncated, as hls4ml does) and rewritten as a PyTorch module that uses ONLY
int32 tensor operations. torch-mlir then exports integer linalg (its TOSA export does not
support integer conv/ReLU/division in this version; int_ops_probe.py), so SODA-OPT and Bambu
see no float at all (no fmul/fadd, no soft-float units).

Arithmetic (F = 10 fraction bits):
  input  x_q = floor(x * 2^10)                       (int32, the board receives these)
  conv   acc = sum(w_q * x_q) + (b_q << 10)          (20 fraction bits, exact)
         h   = ReLU(acc) >> 10                       (back to 10 fraction bits)
  fc1,fc2 the same;  fc3 = acc (20 fraction bits), no shift
  softmax removed: the larger of the 2 outputs is the class (0-4 or 5-9)
ReLU before the shift equals hls4ml's shift-then-ReLU (floor of a negative number is <= 0),
and makes every shift act on a non-negative number, so >>, floor- and trunc-division agree.
torch-mlir cannot export the >> operator, so the shift is written as a division by 2^10.

Usage
  python3 hw/flow/mynet_int.py check  output/trained/mynet_trained.pth output/trained/test_set.npz
      accuracy float vs integer + bit-exact check of the PyTorch integer module (any machine)
  python3 hw/flow/mynet_int.py export output/trained/mynet_trained.pth output/mynet_int/01_tosa.mlir
      (SODA devcontainer) integer export to linalg-on-tensors, written to the file name the
      flow expects (01_tosa.mlir; tosa_to_linalg.sh only bufferizes it)
"""
import os, re, sys
import numpy as np
import torch
import torch.nn.functional as Fn

F = 10


def quant(t):
    return torch.floor(torch.as_tensor(t, dtype=torch.float64) * 2 ** F).to(torch.int32)


class MyNetInt(torch.nn.Module):
    def __init__(self, sd, shift='floordiv'):
        super().__init__()
        self.shift_mode = shift
        self.register_buffer('cw', quant(sd['conv.weight']))                  # int32 [1,1,5,5]
        self.register_buffer('cb', (quant(sd['conv.bias']) << F).reshape(1, 1, 1, 1))
        for n in ('fc1', 'fc2', 'fc3'):
            self.register_buffer(n + '_wt', quant(sd[n + '.weight']).t().contiguous())   # in x out
            self.register_buffer(n + '_b', quant(sd[n + '.bias']) << F)

    def shr(self, v):                      # v >= 0 here (after ReLU): divide by 2^10
        if self.shift_mode == 'rshift':
            return torch.bitwise_right_shift(v, F)
        if self.shift_mode == 'floordiv':
            return torch.div(v, 2 ** F, rounding_mode='floor')
        return torch.div(v, 2 ** F, rounding_mode='trunc')

    def forward(self, x):                  # x: int32 [1,1,32,32]
        acc = Fn.conv2d(x, self.cw, stride=2, padding=2) + self.cb          # int32 convolution
        h = self.shr(torch.relu(acc)).reshape(-1, 256)
        h = self.shr(torch.relu(torch.matmul(h, self.fc1_wt) + self.fc1_b))
        h = self.shr(torch.relu(torch.matmul(h, self.fc2_wt) + self.fc2_b))
        return torch.matmul(h, self.fc3_wt) + self.fc3_b                    # [1,2], 20 fraction bits


def numpy_reference(sd, X):
    """Independent integer implementation (numpy, int64) of the same arithmetic."""
    q = lambda v: np.floor(np.asarray(v, np.float64) * 2 ** F).astype(np.int64)
    xq = q(X)
    w, b = q(sd['conv.weight'].numpy()), q(sd['conv.bias'].numpy())
    xp = np.pad(xq, ((0, 0), (2, 2), (2, 2)))
    acc = np.full((len(X), 16, 16), b[0] << F, np.int64)
    for i in range(5):
        for j in range(5):
            acc += w[0, 0, i, j] * xp[:, i:i + 32:2, j:j + 32:2]
    h = np.maximum(acc >> F, 0).reshape(len(X), 256)
    for n, last in (('fc1', False), ('fc2', False), ('fc3', True)):
        acc = h @ q(sd[n + '.weight'].numpy()).T + (q(sd[n + '.bias'].numpy()) << F)
        h = acc if last else np.maximum(acc >> F, 0)
    return h


def load_sd(path):
    sd = torch.load(path, map_location='cpu')
    return {k: v.float() for k, v in sd.items()}


def float_logits(sd, X):
    x = torch.from_numpy(X[:, None])
    h = torch.relu(Fn.conv2d(x, sd['conv.weight'], sd['conv.bias'], stride=2, padding=2)).flatten(1)
    h = torch.relu(Fn.linear(h, sd['fc1.weight'], sd['fc1.bias']))
    h = torch.relu(Fn.linear(h, sd['fc2.weight'], sd['fc2.bias']))
    return Fn.linear(h, sd['fc3.weight'], sd['fc3.bias']).numpy()


def check(pth, data):
    sd = load_sd(pth)
    d = np.load(data)
    X, Y = d['x'][:, 0].astype(np.float32), d['y']
    ref = numpy_reference(sd, X)
    pf = float_logits(sd, X).argmax(1)
    pi = ref.argmax(1)
    print(f"float32 accuracy (10,000 test images) : {100 * (pf == Y).mean():.2f}%")
    print(f"integer accuracy                      : {100 * (pi == Y).mean():.2f}%")
    print(f"same class as float32                 : {(pf == pi).sum()}/{len(Y)}")
    print(f"largest |fc3 output| raw              : {np.abs(ref).max()} (int32 limit 2147483647)")
    n = 200
    xq = torch.from_numpy(np.floor(X[:n].astype(np.float64) * 2 ** F).astype(np.int32))[:, None]
    for mode in ('rshift', 'floordiv', 'trunc'):
        m = MyNetInt(sd, mode).eval()
        with torch.no_grad():
            out = torch.cat([m(xq[k:k + 1]) for k in range(n)]).numpy()
        same = int((out == ref[:n]).all(1).sum())
        print(f"PyTorch integer module ({mode:8s}) vs numpy reference: {same}/{n} bit-exact, dtype {out.dtype}")


def export(pth, out):
    sd = load_sd(pth)
    x = torch.ones(1, 1, 32, 32, dtype=torch.int32)
    for mode in ('trunc', 'floordiv'):
        model = MyNetInt(sd, mode).eval()
        try:
            try:
                from torch_mlir import torchscript
                module = torchscript.compile(model, x, output_type="linalg-on-tensors", use_tracing=True)
            except ImportError:
                import torch_mlir
                module = torch_mlir.compile(model, x, output_type="linalg-on-tensors", use_tracing=True)
        except Exception as e:
            print(f"[{mode}] export failed:\n" + "\n".join(str(e).splitlines()[:6]))
            continue
        text = str(module)
        os.makedirs(os.path.dirname(os.path.abspath(out)), exist_ok=True)
        open(out, 'w').write(text)
        nf = len(re.findall(r'\bf32\b|\bf64\b|xf32|xf64', text))
        print(f"[{mode}] wrote {out}: {len(text.splitlines())} lines, float types in the MLIR: {nf}")
        with torch.no_grad():
            e = model(x)[0].tolist()
        print(f"expected RTL_OUT {e[0]} {e[1]}   (input: all raw values = 1)")
        if nf:
            print("WARNING: the exported MLIR still contains float types - send me: grep -n 'f32' " + out)
        return
    raise SystemExit("export failed - send me the messages above")


if __name__ == '__main__':
    if len(sys.argv) != 4 or sys.argv[1] not in ('check', 'export'):
        raise SystemExit(__doc__)
    (check if sys.argv[1] == 'check' else export)(sys.argv[2], sys.argv[3])
