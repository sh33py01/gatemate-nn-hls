#!/usr/bin/env python3
"""
narrow_bisect.py -- which operation makes torch-mlir crash (segmentation fault)? (SODA container)

Each small model is exported in its OWN process, so a crash only kills that test.
  python3 hw/flow/narrow_bisect.py            # prints OK / CRASH / FAIL per test
"""
import subprocess, sys
import torch
import torch.nn.functional as Fn

I8, I16, I32 = torch.int8, torch.int16, torch.int32
x8 = torch.ones(1, 1, 32, 32, dtype=I8)
idx = (2 * torch.arange(16, dtype=I32).reshape(16, 1) + torch.arange(5, dtype=I32).reshape(1, 5)).reshape(80)
w = torch.ones(1, 5, 1, 5, dtype=I16)
idxs = idx // 2                     # 0..17: valid rows of an unpadded 32x32 image

TESTS = {
    'pad int8':                lambda x: Fn.pad(x, (2, 2, 2, 2)),
    'pad int16':               lambda x: Fn.pad(x.to(I16), (2, 2, 2, 2)),
    'pad int32':               lambda x: Fn.pad(x.to(I32), (2, 2, 2, 2)),
    '[0,0] select int16':      lambda x: x.to(I16)[0, 0] + 1,
    'index_select int8':       lambda x: torch.index_select(x[0, 0], 0, idxs),
    'index_select int16':      lambda x: torch.index_select(x.to(I16)[0, 0], 0, idxs),
    'index_select int32 data': lambda x: torch.index_select(x.to(I32)[0, 0], 0, idxs),
    'index_select idx int64':  lambda x: torch.index_select(x.to(I16)[0, 0], 0, idxs.to(torch.int64)),
    'sum dims (1,3) int32':    lambda x: (x.to(I16)[0, 0, :20, :20].reshape(4, 5, 4, 5) * w).sum((1, 3), dtype=I32),
    'gather conv, pad int16':  lambda x: (torch.index_select(torch.index_select(Fn.pad(x.to(I16), (2, 2, 2, 2))[0, 0], 0, idx),
                                          1, idx).reshape(16, 5, 16, 5) * w).sum((1, 3), dtype=I32),
}


class Op(torch.nn.Module):
    def __init__(self, f):
        super().__init__(); self.f = f

    def forward(self, x):
        return self.f(x)


if len(sys.argv) == 2:                                   # child: export one test
    try:
        from torch_mlir import torchscript as tm
    except ImportError:
        import torch_mlir as tm
    txt = str(tm.compile(Op(TESTS[sys.argv[1]]).eval(), x8, output_type="linalg-on-tensors", use_tracing=True))
    print("i64-ARITH", txt.count(': i64') - txt.count('arith.constant'))
    sys.exit(0)

log = open('narrow_bisect.log', 'w')
print(f"{'test':26s} result")
for name, f in TESTS.items():
    try:
        f(x8)                                            # eager PyTorch must work first
    except Exception as e:
        print(f"{name:26s} (eager PyTorch error: {str(e)[:60]})"); continue
    r = subprocess.run([sys.executable, sys.argv[0], name], capture_output=True, text=True)
    if r.returncode == 0:
        res = 'OK'
    elif r.returncode < 0 or 'Segmentation' in r.stderr:
        res = 'CRASH (segfault)'
    else:
        res = 'FAIL'
    print(f"{name:26s} {res}")
    log.write(f"===== {name}: {res}\n{r.stderr}\n\n")
log.close()
print("\nfull messages: narrow_bisect.log ; send me this output and:  grep -A12 'Diagnostics' narrow_bisect.log | head -40")
