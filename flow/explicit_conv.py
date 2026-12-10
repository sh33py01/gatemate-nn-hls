#!/usr/bin/env python3
"""Replace MyNet's gather convolution (pad -> row gather -> MAC -> second sum) in the FUSED tensor-level MLIR
with one linalg.generic: out[oh,ow] = sum_{kh,kw} x[2oh+kh-2, 2ow+kw-2] * w[kh,kw] (zero outside 0..31).
Same op sequence per tap as the original (extsi i8->i16, muli i16, extsi i16->i32, addi i32).
Usage: explicit_conv.py IN_fused_on_tensors.mlir OUT.mlir
Aborts unless the input is exactly the expected structure (5x5 kernel, stride 2, pad 2, 32x32 -> 16x16)."""
import re, sys
src, dst = sys.argv[1], sys.argv[2]
L = open(src).read().split('\n')
def one(pred, what):
    idx = [i for i, l in enumerate(L) if pred(l)]
    assert len(idx) == 1, f'{what}: expected 1 match, found {len(idx)}'
    return idx[0]
s = one(lambda l: l.strip() == '%0 = tensor.empty() : tensor<1x1x32x32xi16>', 'block start')
e = one(lambda l: l.strip().startswith('%expanded_10 = tensor.expand_shape %collapsed_9 [[0, 1]] output_shape [1, 256]'), 'block end')
assert s < e
blk = '\n'.join(L[s:e+1]); txt = '\n'.join(L)
for need in ['func.func @forward(%arg0: tensor<1x1x32x32xi8>)', '%c0_i32 = arith.constant 0 : i32',
             '%c0_i16 = arith.constant 0 : i16']:
    assert need in '\n'.join(L[:s]), f'missing before block: {need}'
for need in ['tensor.pad %1 low[0, 0, 2, 2] high[0, 0, 2, 2]', 'ins(%arg0 : tensor<1x1x32x32xi8>)',
             'ins(%cst_7 : tensor<80xi32>) outs(%2 : tensor<80x36xi16>)',
             'ins(%cst_6 : tensor<1x1x5x5xi8>) outs(%4 : tensor<1x1x5x5xi16>)',
             'ins(%cst_2, %expanded : tensor<16x5xi32>, tensor<1x5x1x5xi16>) outs(%7 : tensor<16x5x16xi32>)',
             'ins(%8 : tensor<16x5x16xi32>) outs(%10 : tensor<16x16xi32>)',
             '%31 = affine.apply #map7(%29, %28)', '#map7 = affine_map<(d0, d1) -> (d0 + d1 * 5)>',
             '#map5 = affine_map<(d0, d1, d2, d3) -> (0, d1, 0, d3)>', '#map4 = affine_map<(d0, d1, d2, d3) -> (d2, d3)>',
             '%32 = arith.muli %extracted, %in_14 : i16', '%33 = arith.extsi %32 : i16 to i32', '%34 = arith.addi %33, %out : i32']:
    assert need in (blk if not need.startswith('#map') else txt), f'unexpected structure, missing: {need}'
nums = lambda name, ty: [int(v) for v in re.findall(r'-?\d+', re.search(name + r' = arith.constant dense<(.*?)> : ' + re.escape(ty), txt).group(1))]
assert nums('%cst_7', 'tensor<80xi32>') == [2*i+k for i in range(16) for k in range(5)], 'row table is not 2i+k'
assert nums('%cst_2', 'tensor<16x5xi32>') == [2*i+k for i in range(16) for k in range(5)], 'col table is not 2i+k'
# top-level values defined in the block must not be used after it (except %expanded_10)
defs = re.findall(r'^    (%[\w]+) = ', blk, re.M)
after = '\n'.join(L[e+1:])
for d in defs:
    if d != '%expanded_10':
        assert not re.search(re.escape(d) + r'\b', after), f'{d} is used after the block'
assert '%xc_' not in txt, 'name prefix %xc_ already used'
new = '''    %xc_c0 = arith.constant 0 : index
    %xc_c32 = arith.constant 32 : index
    %xc_e = tensor.empty() : tensor<16x16xi32>
    %xc_f = linalg.fill ins(%c0_i32 : i32) outs(%xc_e : tensor<16x16xi32>) -> tensor<16x16xi32>
    %xc_conv = linalg.generic {indexing_maps = [affine_map<(d0, d1, d2, d3) -> (0, 0, d2, d3)>, affine_map<(d0, d1, d2, d3) -> (d0, d1)>], iterator_types = ["parallel", "parallel", "reduction", "reduction"]} ins(%cst_6 : tensor<1x1x5x5xi8>) outs(%xc_f : tensor<16x16xi32>) {
    ^bb0(%xc_w8: i8, %xc_acc: i32):
      %xc_oh = linalg.index 0 : index
      %xc_ow = linalg.index 1 : index
      %xc_kh = linalg.index 2 : index
      %xc_kw = linalg.index 3 : index
      %xc_r = affine.apply affine_map<(d0, d1) -> (d0 * 2 + d1 - 2)>(%xc_oh, %xc_kh)
      %xc_c = affine.apply affine_map<(d0, d1) -> (d0 * 2 + d1 - 2)>(%xc_ow, %xc_kw)
      %xc_r0 = arith.cmpi sge, %xc_r, %xc_c0 : index
      %xc_r1 = arith.cmpi slt, %xc_r, %xc_c32 : index
      %xc_k0 = arith.cmpi sge, %xc_c, %xc_c0 : index
      %xc_k1 = arith.cmpi slt, %xc_c, %xc_c32 : index
      %xc_a0 = arith.andi %xc_r0, %xc_r1 : i1
      %xc_a1 = arith.andi %xc_k0, %xc_k1 : i1
      %xc_in = arith.andi %xc_a0, %xc_a1 : i1
      %xc_rs = arith.select %xc_in, %xc_r, %xc_c0 : index
      %xc_cs = arith.select %xc_in, %xc_c, %xc_c0 : index
      %xc_x8 = tensor.extract %arg0[%xc_c0, %xc_c0, %xc_rs, %xc_cs] : tensor<1x1x32x32xi8>
      %xc_x16 = arith.extsi %xc_x8 : i8 to i16
      %xc_xs = arith.select %xc_in, %xc_x16, %c0_i16 : i16
      %xc_w16 = arith.extsi %xc_w8 : i8 to i16
      %xc_p = arith.muli %xc_xs, %xc_w16 : i16
      %xc_p32 = arith.extsi %xc_p : i16 to i32
      %xc_s = arith.addi %xc_p32, %xc_acc : i32
      linalg.yield %xc_s : i32
    } -> tensor<16x16xi32>
    %collapsed_9 = tensor.collapse_shape %xc_conv [[0, 1]] : tensor<16x16xi32> into tensor<256xi32>
    %expanded_10 = tensor.expand_shape %collapsed_9 [[0, 1]] output_shape [1, 256] : tensor<256xi32> into tensor<1x256xi32>'''
out = L[:s] + new.split('\n') + L[e+1:]
open(dst, 'w').write('\n'.join(out))
print(f'explicit_conv: replaced lines {s+1}-{e+1} ({e-s+1} lines) with one conv generic -> {dst}')
