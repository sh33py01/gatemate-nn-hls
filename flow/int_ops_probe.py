#!/usr/bin/env python3
"""
int_ops_probe.py -- which integer operations can this torch-mlir export? (run in the SODA container)

Exports tiny one-operation models on int32 tensors to TOSA and to linalg-on-tensors and
prints OK/FAIL for each, plus the full error of the first failures in int_ops_probe.log.
  python3 hw/flow/int_ops_probe.py
"""
import torch
import torch.nn.functional as Fn

try:
    from torch_mlir import torchscript as tm
except ImportError:
    import torch_mlir as tm

x4 = torch.ones(1, 1, 32, 32, dtype=torch.int32)
x2 = torch.ones(1, 256, dtype=torch.int32)
W = torch.ones(256, 8, dtype=torch.int32)


class Op(torch.nn.Module):
    def __init__(self, f):
        super().__init__(); self.f = f

    def forward(self, x):
        return self.f(x)


ops = {
    'add scalar':          (lambda x: x + 3, x2),
    'mul scalar':          (lambda x: 5 * x, x2),
    'mul tensor (bcast)':  (lambda x: x.unsqueeze(2) * W.unsqueeze(0), x2),
    'sum dtype=int32':     (lambda x: (x.unsqueeze(2) * W.unsqueeze(0)).sum(1, dtype=torch.int32), x2),
    'sum (default dtype)': (lambda x: (x.unsqueeze(2) * W.unsqueeze(0)).sum(1), x2),
    'matmul int32':        (lambda x: torch.matmul(x, W), x2),
    'clamp min=0':         (lambda x: torch.clamp(x, min=0), x2),
    'relu':                (lambda x: torch.relu(x), x2),
    'bitwise_right_shift': (lambda x: torch.bitwise_right_shift(x, 10), x2),
    '>> operator':         (lambda x: x >> 10, x2),
    'div floor':           (lambda x: torch.div(x, 1024, rounding_mode='floor'), x2),
    'div trunc':           (lambda x: torch.div(x, 1024, rounding_mode='trunc'), x2),
    'floor_divide':        (lambda x: torch.floor_divide(x, 1024), x2),
    'pad (int)':           (lambda x: Fn.pad(x, (2, 2, 2, 2)), x4),
    'slice step 1':        (lambda x: x[:, :, 2:34, 2:34], x4),
    'slice step 2':        (lambda x: x[:, :, ::2, ::2], x4),
    'reshape + slice':     (lambda x: x.reshape(1, 1, 16, 2, 16, 2)[:, :, :, 0:1, :, 0:1].reshape(1, 1, 16, 16), x4),
    'conv2d int32':        (lambda x: Fn.conv2d(x, torch.ones(1, 1, 5, 5, dtype=torch.int32), stride=2, padding=2), x4),
}

log = open('int_ops_probe.log', 'w')
print(f"{'operation':22s} {'TOSA':6s} {'linalg':6s}")
for name, (f, x) in ops.items():
    res = []
    for out_type in ('tosa', 'linalg-on-tensors'):
        try:
            m = tm.compile(Op(f).eval(), x, output_type=out_type, use_tracing=True)
            txt = str(m)
            res.append('OK' if 'f32' not in txt else 'OK*')
        except Exception as e:
            res.append('FAIL')
            log.write(f"===== {name} -> {out_type}\n{e}\n\n")
    print(f"{name:22s} {res[0]:6s} {res[1]:6s}")
log.close()
print("\nOK* = exported but contains f32.  Full errors: int_ops_probe.log")
