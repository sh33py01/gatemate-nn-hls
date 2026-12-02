#!/usr/bin/env python3
"""
narrow_probe3.py -- which way of writing conv/matmul gives Bambu NARROW multipliers?
(run in the SODA container, tutorials/pytorch; takes a few minutes, Bambu runs 4 times)

torch's conv2d/matmul on integers are lowered by torch-mlir with a 64-bit accumulator, and Bambu
then built a 32x32 multiplier and 64-bit adders (narrow_probe2, case D). Here the same operations
are written by hand with explicit types, all on int8 data:
  M32  matmul = (a * w).sum(dtype=int32)   products in int32
  M16  matmul = (a * w).sum(dtype=int32)   products in int16  (8x8 products fit in 16 bits)
  C32  conv   = sum of 25 shifted slices x weight   products in int32
  C16  conv   = same, products in int16
Each is checked against torch's own conv2d/matmul, exported, lowered like the flow, and synthesized
by Bambu (no simulation). Printed: multiplier and adder units with their bit widths.
"""
import os, re, subprocess
import torch
import torch.nn.functional as Fn

try:
    from torch_mlir import torchscript as tm
except ImportError:
    tm = None

g = torch.Generator().manual_seed(0)
W8 = torch.randint(-128, 128, (64, 8), generator=g, dtype=torch.int8)
CW8 = torch.randint(-128, 128, (1, 1, 5, 5), generator=g, dtype=torch.int8)


class Mm(torch.nn.Module):
    def __init__(self, pt):
        super().__init__(); self.pt = pt
        self.register_buffer('w', W8.clone())

    def forward(self, x):                              # x int8 [1,64]
        p = x.to(self.pt).unsqueeze(2) * self.w.to(self.pt).unsqueeze(0)   # [1,64,8]
        return p.sum(1, dtype=torch.int32)


class Cv(torch.nn.Module):
    def __init__(self, pt):
        super().__init__(); self.pt = pt
        self.register_buffer('cw', CW8.clone())

    def forward(self, x):                              # x int8 [1,1,32,32]
        xp = Fn.pad(x.to(self.pt), (2, 2, 2, 2))
        w = self.cw.to(self.pt)
        acc = None
        for i in range(5):
            for j in range(5):
                t = (xp[:, :, i:i + 32:2, j:j + 32:2] * w[0, 0, i, j]).to(torch.int32)
                acc = t if acc is None else acc + t
        return acc


CASES = {
    'M32': (Mm(torch.int32), torch.randint(-128, 128, (1, 64), generator=g, dtype=torch.int8)),
    'M16': (Mm(torch.int16), None),
    'C32': (Cv(torch.int32), torch.randint(-128, 128, (1, 1, 32, 32), generator=g, dtype=torch.int8)),
    'C16': (Cv(torch.int16), None),
}
CASES['M16'] = (CASES['M16'][0], CASES['M32'][1])
CASES['C16'] = (CASES['C16'][0], CASES['C32'][1])

# 1) same results as torch's own operations?
for k, (m, x) in CASES.items():
    ref = (torch.matmul(x.to(torch.int32), W8.to(torch.int32)) if k[0] == 'M' else
           Fn.conv2d(x.to(torch.int32), CW8.to(torch.int32), stride=2, padding=2))
    print(f"{k}: equal to torch {'matmul' if k[0] == 'M' else 'conv2d'}: {torch.equal(m(x), ref)}")
if tm is None:
    raise SystemExit("(torch-mlir not available: stop here)")

BUF = ("--one-shot-bufferize='bufferize-function-boundaries function-boundary-type-conversion=identity-layout-map' "
       "--buffer-deallocation-pipeline")
LOWER = ("--promote-buffers-to-stack='max-alloc-size-in-bytes=65536 max-rank-of-allocated-memref=4' "
         "-expand-strided-metadata -memref-expand -convert-linalg-to-loops -lower-affine -arith-expand "
         "-convert-math-to-llvm -convert-scf-to-cf -finalize-memref-to-llvm='index-bitwidth=32' "
         "--convert-func-to-llvm='use-bare-ptr-memref-call-conv=1 index-bitwidth=32' "
         "--convert-arith-to-llvm='index-bitwidth=32' --convert-cf-to-llvm='index-bitwidth=32' "
         "--reconcile-unrealized-casts")
BAMBU = ("bambu -v2 --compiler=I386_CLANG16 --device=nangate45 --clock-period=5 "
         "--experimental-setup=BAMBU-BALANCED-MP --channels-number=2 --memory-allocation-policy=ALL_BRAM "
         "--top-fname=forward 05.ll")


def sh(cmd, cwd=None, log=None):
    r = subprocess.run(cmd, shell=True, capture_output=True, text=True, cwd=cwd)
    if log:
        open(log, 'w').write(r.stdout + r.stderr)
    if r.returncode:
        print("   FAILED:", cmd.split()[0], "|", " ".join((r.stderr or r.stdout).strip().splitlines()[-4:])[:400])
    return r.returncode == 0


for k, (m, x) in CASES.items():
    D = f'narrow_probe3/{k}'
    os.makedirs(D, exist_ok=True)
    print(f"\n===== {k}")
    try:
        txt = str(tm.compile(m.eval(), torch.zeros_like(x), output_type="linalg-on-tensors", use_tracing=True))
    except Exception as e:
        print("   export FAILED:", " ".join(str(e).splitlines()[:3])[:400]); continue
    open(f'{D}/01.mlir', 'w').write(txt)
    n64 = len(re.findall(r'arith\.\w+ .*: i64', txt))
    mt = sorted(set(re.findall(r'arith\.muli .*: (i\d+)', txt)))
    print(f"   MLIR: i64 arithmetic lines {n64}, muli types {mt}")
    if not (sh(f"mlir-opt {BUF} {D}/01.mlir -o {D}/03.mlir") and sh(f"mlir-opt {LOWER} {D}/03.mlir -o {D}/04.mlir")
            and sh(f"mlir-translate --mlir-to-llvmir {D}/04.mlir -o {D}/05.ll")):
        continue
    ll = open(f'{D}/05.ll').read()
    muls = {w: len(re.findall(r'= mul (?:nsw |nuw )*i%d ' % w, ll)) for w in (16, 32, 64)}
    print(f"   LLVM: mul by width {muls}")
    if not sh(BAMBU, cwd=D, log=f'{D}/bambu-log'):
        continue
    vs = [f for f in os.listdir(D) if f.endswith('.v') and 'testbench' not in f.lower()]
    v = open(os.path.join(D, max(vs, key=lambda f: os.path.getmtime(os.path.join(D, f))))).read()
    units = sorted(set(re.findall(r'\b((?:ui_)?(?:widen_)?(?:mult|plus|minus)_expr_FU_[0-9_]+?)_\d+_\b', v)))
    print("   Bambu arithmetic units (type_inwidth_inwidth_outwidth):")
    for u in units:
        print("      " + u)
print("\nsend me this output")
