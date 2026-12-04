#!/usr/bin/env python3
"""
narrow_probe.py -- do int8 data types survive torch-mlir + MLIR lowering? (run in the SODA container)

A tiny int8 layer (int8 input, int8 constant weights, int32 products/sums, requantized int8 output)
is exported to linalg, optionally fused with standard MLIR passes, lowered to LLVM the same way the
flow does, and the LLVM is checked for 8-bit loads and for multiplications on sign-extended i8.
  python3 hw/flow/narrow_probe.py            # writes narrow_probe/*.mlir *.ll and prints a summary
"""
import os, re, subprocess
import torch

try:
    from torch_mlir import torchscript as tm
except ImportError:
    import torch_mlir as tm

D = 'narrow_probe'
os.makedirs(D, exist_ok=True)


class Tiny(torch.nn.Module):
    def __init__(self):
        super().__init__()
        g = torch.Generator().manual_seed(0)
        self.register_buffer('w', torch.randint(-100, 100, (64, 8), generator=g, dtype=torch.int8))
        self.register_buffer('cw', torch.randint(-100, 100, (1, 1, 5, 5), generator=g, dtype=torch.int8))

    def forward(self, x):                                   # x: int8 [1,1,32,32]
        c = torch.nn.functional.conv2d(x.to(torch.int32), self.cw.to(torch.int32), stride=2, padding=2)
        h = torch.clamp(torch.div(torch.relu(c), 128, rounding_mode='trunc'), max=127).to(torch.int8)
        h = h.reshape(1, 256)[:, :64]
        acc = torch.matmul(h.to(torch.int32), self.w.to(torch.int32))   # int32 accumulation
        return acc


def run(cmd):
    r = subprocess.run(cmd, shell=True, capture_output=True, text=True)
    if r.returncode:
        print("   FAILED:", cmd.split()[0], "\n  ", "\n   ".join(r.stderr.strip().splitlines()[:6]))
    return r.returncode == 0


m = Tiny().eval()
x = torch.ones(1, 1, 32, 32, dtype=torch.int8)
txt = str(tm.compile(m, x, output_type="linalg-on-tensors", use_tracing=True))
open(f'{D}/01.mlir', 'w').write(txt)
print("export: OK; types in MLIR:", sorted(set(re.findall(r'\bi(?:8|16|32|64)\b', txt))))

LOWER = ("--promote-buffers-to-stack='max-alloc-size-in-bytes=65536 max-rank-of-allocated-memref=4' "
         "-expand-strided-metadata -memref-expand -convert-linalg-to-loops -lower-affine -arith-expand "
         "-convert-math-to-llvm -convert-scf-to-cf -finalize-memref-to-llvm='index-bitwidth=32' "
         "--convert-func-to-llvm='use-bare-ptr-memref-call-conv=1 index-bitwidth=32' "
         "--convert-arith-to-llvm='index-bitwidth=32' --convert-cf-to-llvm='index-bitwidth=32' "
         "--reconcile-unrealized-casts")
BUF = ("--one-shot-bufferize='bufferize-function-boundaries function-boundary-type-conversion=identity-layout-map' "
       "--buffer-deallocation-pipeline")

for tag, pre in (("plain", ""), ("fused", "--linalg-generalize-named-ops --linalg-fuse-elementwise-ops --canonicalize")):
    print(f"\n== {tag}")
    src = f'{D}/01.mlir'
    if pre and not run(f"mlir-opt {pre} {src} -o {D}/02_{tag}.mlir"):
        continue
    if pre:
        src = f'{D}/02_{tag}.mlir'
    if not run(f"mlir-opt {BUF} {src} -o {D}/03_{tag}.mlir"):
        continue
    if not run(f"mlir-opt {LOWER} {D}/03_{tag}.mlir -o {D}/04_{tag}.mlir"):
        continue
    if not run(f"mlir-translate --mlir-to-llvmir {D}/04_{tag}.mlir -o {D}/05_{tag}.ll"):
        continue
    ll = open(f'{D}/05_{tag}.ll').read()
    print("   loads by width:", {w: len(re.findall(rf'load i{w},', ll)) for w in (8, 16, 32, 64)},
          "  stores i8:", len(re.findall(r'store i8 ', ll)))
    print("   mul i32:", len(re.findall(r'= mul i32', ll)),
          "  sext i8->i32:", len(re.findall(r'sext i8 .* to i32', ll)),
          "  int32 buffers (alloca/global i32 arrays):", len(re.findall(r'\[\d+ x i32\]', ll)))
print(f"\nfiles in {D}/ ; send me this output")
