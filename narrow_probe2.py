#!/usr/bin/env python3
"""
narrow_probe2.py -- where does the 64-bit arithmetic come from, and does an int32 constant remove it?
(run in the SODA container, tutorials/pytorch)

Variant A: as narrow_probe.py   (division by the Python number 128, clamp(max=127))
Variant B: same arithmetic, but 128 and 127 are int32 tensors (torch.div by a tensor, torch.minimum)
Variant C: B's conv + requantization only;  Variant D: the int8 matmul only (to isolate the source)
For each variant (plain lowering, as in the flow) it prints:
  - the MLIR lines that compute with i64 (which PyTorch operation produced them)
  - LLVM: i8 loads, sign extensions by target width, i64 data loads, i64 arithmetic (mul/sdiv/add)
"""
import os, re, subprocess
import torch

try:
    from torch_mlir import torchscript as tm
except ImportError:
    import torch_mlir as tm


class Base(torch.nn.Module):
    def __init__(self):
        super().__init__()
        g = torch.Generator().manual_seed(0)
        self.register_buffer('w', torch.randint(-100, 100, (64, 8), generator=g, dtype=torch.int8))
        self.register_buffer('cw', torch.randint(-100, 100, (1, 1, 5, 5), generator=g, dtype=torch.int8))
        self.register_buffer('d', torch.tensor(128, dtype=torch.int32))
        self.register_buffer('mx', torch.tensor(127, dtype=torch.int32))


class A(Base):
    def forward(self, x):
        c = torch.nn.functional.conv2d(x.to(torch.int32), self.cw.to(torch.int32), stride=2, padding=2)
        h = torch.clamp(torch.div(torch.relu(c), 128, rounding_mode='trunc'), max=127).to(torch.int8)
        h = h.reshape(1, 256)[:, :64]
        return torch.matmul(h.to(torch.int32), self.w.to(torch.int32))


class B(Base):
    def forward(self, x):
        c = torch.nn.functional.conv2d(x.to(torch.int32), self.cw.to(torch.int32), stride=2, padding=2)
        h = torch.minimum(torch.div(torch.relu(c), self.d, rounding_mode='trunc'), self.mx).to(torch.int8)
        h = h.reshape(1, 256)[:, :64]
        return torch.matmul(h.to(torch.int32), self.w.to(torch.int32))


class Conly(Base):                      # conv + requant only: isolates the matmul from the rest
    def forward(self, x):
        c = torch.nn.functional.conv2d(x.to(torch.int32), self.cw.to(torch.int32), stride=2, padding=2)
        return torch.minimum(torch.div(torch.relu(c), self.d, rounding_mode='trunc'), self.mx).to(torch.int8)


class Monly(Base):                      # matmul only
    def forward(self, x):
        return torch.matmul(x.reshape(1, 1024)[:, :64].to(torch.int32), self.w.to(torch.int32))


BUF = ("--one-shot-bufferize='bufferize-function-boundaries function-boundary-type-conversion=identity-layout-map' "
       "--buffer-deallocation-pipeline")
LOWER = ("--promote-buffers-to-stack='max-alloc-size-in-bytes=65536 max-rank-of-allocated-memref=4' "
         "-expand-strided-metadata -memref-expand -convert-linalg-to-loops -lower-affine -arith-expand "
         "-convert-math-to-llvm -convert-scf-to-cf -finalize-memref-to-llvm='index-bitwidth=32' "
         "--convert-func-to-llvm='use-bare-ptr-memref-call-conv=1 index-bitwidth=32' "
         "--convert-arith-to-llvm='index-bitwidth=32' --convert-cf-to-llvm='index-bitwidth=32' "
         "--reconcile-unrealized-casts")


def sh(cmd):
    r = subprocess.run(cmd, shell=True, capture_output=True, text=True)
    if r.returncode:
        print("   FAILED:", cmd.split()[0], "|", " ".join(r.stderr.strip().splitlines()[:3]))
    return r.returncode == 0


x = torch.ones(1, 1, 32, 32, dtype=torch.int8)
for name, cls in (("A python scalars", A), ("B int32 constants", B), ("C conv+requant only", Conly), ("D matmul only", Monly)):
    D = 'narrow_probe2/' + name.split()[0]
    os.makedirs(D, exist_ok=True)
    print(f"\n===== {name}")
    try:
        txt = str(tm.compile(cls().eval(), x, output_type="linalg-on-tensors", use_tracing=True))
    except Exception as e:
        print("   export FAILED:", " ".join(str(e).splitlines()[:3])); continue
    open(f'{D}/01.mlir', 'w').write(txt)
    lines64 = [l.strip()[:120] for l in txt.splitlines()
               if re.search(r'arith\.(extsi|trunci|divsi|muli|addi|maxsi|minsi|cmpi|select)\b.*i64', l)]
    print(f"   MLIR lines computing with i64: {len(lines64)}")
    for l in lines64[:8]:
        print("      " + l)
    if not (sh(f"mlir-opt {BUF} {D}/01.mlir -o {D}/03.mlir") and sh(f"mlir-opt {LOWER} {D}/03.mlir -o {D}/04.mlir")
            and sh(f"mlir-translate --mlir-to-llvmir {D}/04.mlir -o {D}/05.ll")):
        continue
    ll = open(f'{D}/05.ll').read()
    sext = {t: len(re.findall(rf'sext i(?:8|16|32) \S+ to i{t}\b', ll)) for t in (32, 64)}
    print(f"   LLVM: i8 loads {len(re.findall(r'load i8,', ll))}, sext->i32 {sext[32]}, sext->i64 {sext[64]}, "
          f"i64 data loads {len(re.findall(r'load i64,', ll))}, "
          f"i64 mul/sdiv {len(re.findall(r'= (?:mul|sdiv|udiv) (?:nsw |nuw )*i64', ll))}, "
          f"i64 add {len(re.findall(r'= add (?:nsw |nuw )*i64', ll))}")
print("\nsend me this output")
