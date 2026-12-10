#!/usr/bin/env python3
"""Replace MyNet's gather convolution (pad -> row gather -> MAC -> second sum) in the FUSED tensor-level MLIR
with one linalg.generic: out[oh,ow] = sum_{kh,kw} x[2oh+kh-2, 2ow+kw-2] * w[kh,kw] (zero outside 0..31).
Each tap keeps the original op sequence of its variant:
  n8  (mynet_narrow 8):  x i8 -> i16, w i8 -> i16, muli i16, extsi i16 -> i32, addi i32
  n10 (mynet_narrow 10): x i16 -> i32, w i32, muli i32, addi i32
  n32 (mynet_narrow 32): x i32, w i32, muli i32, addi i32
Usage: explicit_conv.py IN_fused_on_tensors.mlir OUT.mlir
Aborts unless the input is exactly one of the expected structures (5x5 kernel, stride 2, pad 2, 32x32 -> 16x16)."""
import re, sys

BOUNDS = '''      %xc_oh = linalg.index 0 : index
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
'''
HEAD = '''    %xc_c0 = arith.constant 0 : index
    %xc_c32 = arith.constant 32 : index
    %xc_e = tensor.empty() : tensor<16x16xi32>
    %xc_f = linalg.fill ins(%c0_i32 : i32) outs(%xc_e : tensor<16x16xi32>) -> tensor<16x16xi32>
'''
GEN = ('    %xc_conv = linalg.generic {{indexing_maps = [affine_map<(d0, d1, d2, d3) -> ({wmap})>, '
       'affine_map<(d0, d1, d2, d3) -> (d0, d1)>], iterator_types = ["parallel", "parallel", "reduction", "reduction"]}} '
       'ins({w} : {wty}) outs(%xc_f : tensor<16x16xi32>) {{\n')

VARIANTS = {
  'n8': dict(
    sig='func.func @forward(%arg0: tensor<1x1x32x32xi8>)',
    start='%0 = tensor.empty() : tensor<1x1x32x32xi16>',
    end='%expanded_10 = tensor.expand_shape %collapsed_9 [[0, 1]] output_shape [1, 256]',
    before=['%c0_i32 = arith.constant 0 : i32', '%c0_i16 = arith.constant 0 : i16'],
    block=['ins(%arg0 : tensor<1x1x32x32xi8>)', 'tensor.pad %1 low[0, 0, 2, 2] high[0, 0, 2, 2]',
           'tensor.yield %c0_i16 : i16',
           'ins(%cst_7 : tensor<80xi32>) outs(%2 : tensor<80x36xi16>)',
           'ins(%cst_6 : tensor<1x1x5x5xi8>) outs(%4 : tensor<1x1x5x5xi16>)',
           'ins(%cst_2, %expanded : tensor<16x5xi32>, tensor<1x5x1x5xi16>) outs(%7 : tensor<16x5x16xi32>)',
           'indexing_maps = [#map4, #map5, #map6]', '%28 = linalg.index 0 : index', '%29 = linalg.index 1 : index',
           '%31 = affine.apply #map7(%29, %28)', '%extracted = tensor.extract %3[%31, %30] : tensor<80x36xi16>',
           '%32 = arith.muli %extracted, %in_14 : i16', '%33 = arith.extsi %32 : i16 to i32',
           '%34 = arith.addi %33, %out : i32',
           'indexing_maps = [#map8, #map9]', 'ins(%8 : tensor<16x5x16xi32>) outs(%10 : tensor<16x16xi32>)'],
    maps=['#map4 = affine_map<(d0, d1, d2, d3) -> (d2, d3)>', '#map5 = affine_map<(d0, d1, d2, d3) -> (0, d1, 0, d3)>',
          '#map6 = affine_map<(d0, d1, d2, d3) -> (d0, d1, d2)>', '#map7 = affine_map<(d0, d1) -> (d0 + d1 * 5)>',
          '#map8 = affine_map<(d0, d1, d2) -> (d0, d1, d2)>', '#map9 = affine_map<(d0, d1, d2) -> (d0, d2)>'],
    tables=[('%cst_7', 'tensor<80xi32>'), ('%cst_2', 'tensor<16x5xi32>')],
    # n8 text kept byte-identical to the version tested on 10 Dec (conv_x)
    new=HEAD + GEN.format(wmap='0, 0, d2, d3', w='%cst_6', wty='tensor<1x1x5x5xi8>') + '''    ^bb0(%xc_w8: i8, %xc_acc: i32):
''' + BOUNDS + '''      %xc_x8 = tensor.extract %arg0[%xc_c0, %xc_c0, %xc_rs, %xc_cs] : tensor<1x1x32x32xi8>
      %xc_x16 = arith.extsi %xc_x8 : i8 to i16
      %xc_xs = arith.select %xc_in, %xc_x16, %c0_i16 : i16
      %xc_w16 = arith.extsi %xc_w8 : i8 to i16
      %xc_p = arith.muli %xc_xs, %xc_w16 : i16
      %xc_p32 = arith.extsi %xc_p : i16 to i32
      %xc_s = arith.addi %xc_p32, %xc_acc : i32
      linalg.yield %xc_s : i32
    } -> tensor<16x16xi32>
    %collapsed_9 = tensor.collapse_shape %xc_conv [[0, 1]] : tensor<16x16xi32> into tensor<256xi32>
    %expanded_10 = tensor.expand_shape %collapsed_9 [[0, 1]] output_shape [1, 256] : tensor<256xi32> into tensor<1x256xi32>'''),
  'n10': dict(
    sig='func.func @forward(%arg0: tensor<1x1x32x32xi16>)',
    start='%0 = tensor.empty() : tensor<1x1x32x32xi32>',
    end='%expanded = tensor.expand_shape %collapsed_8 [[0, 1]] output_shape [1, 256]',
    before=['%c0_i32 = arith.constant 0 : i32'],
    block=['ins(%arg0 : tensor<1x1x32x32xi16>) outs(%0 : tensor<1x1x32x32xi32>)', '%24 = arith.extsi %in : i16 to i32',
           'tensor.pad %1 low[0, 0, 2, 2] high[0, 0, 2, 2]', 'tensor.yield %c0_i32 : i32',
           'ins(%cst_7 : tensor<80xi32>) outs(%2 : tensor<80x36xi32>)',
           'ins(%cst_0, %cst : tensor<16x5xi32>, tensor<1x5x1x5xi32>) outs(%5 : tensor<16x5x16xi32>)',
           'indexing_maps = [#map4, #map5, #map6]', '%24 = linalg.index 0 : index', '%25 = linalg.index 1 : index',
           '%27 = affine.apply #map7(%25, %24)', '%extracted = tensor.extract %3[%27, %26] : tensor<80x36xi32>',
           '%28 = arith.muli %extracted, %in_12 : i32', '%29 = arith.addi %28, %out : i32',
           'indexing_maps = [#map8, #map9]', 'ins(%6 : tensor<16x5x16xi32>) outs(%8 : tensor<16x16xi32>)'],
    maps=['#map4 = affine_map<(d0, d1, d2, d3) -> (d2, d3)>', '#map5 = affine_map<(d0, d1, d2, d3) -> (0, d1, 0, d3)>',
          '#map6 = affine_map<(d0, d1, d2, d3) -> (d0, d1, d2)>', '#map7 = affine_map<(d0, d1) -> (d0 + d1 * 5)>',
          '#map8 = affine_map<(d0, d1, d2) -> (d0, d1, d2)>', '#map9 = affine_map<(d0, d1, d2) -> (d0, d2)>'],
    tables=[('%cst_7', 'tensor<80xi32>'), ('%cst_0', 'tensor<16x5xi32>')],
    new=HEAD + GEN.format(wmap='0, d2, 0, d3', w='%cst', wty='tensor<1x5x1x5xi32>') + '''    ^bb0(%xc_w: i32, %xc_acc: i32):
''' + BOUNDS + '''      %xc_x16 = tensor.extract %arg0[%xc_c0, %xc_c0, %xc_rs, %xc_cs] : tensor<1x1x32x32xi16>
      %xc_x = arith.extsi %xc_x16 : i16 to i32
      %xc_xs = arith.select %xc_in, %xc_x, %c0_i32 : i32
      %xc_p = arith.muli %xc_xs, %xc_w : i32
      %xc_s = arith.addi %xc_p, %xc_acc : i32
      linalg.yield %xc_s : i32
    } -> tensor<16x16xi32>
    %collapsed_8 = tensor.collapse_shape %xc_conv [[0, 1]] : tensor<16x16xi32> into tensor<256xi32>
    %expanded = tensor.expand_shape %collapsed_8 [[0, 1]] output_shape [1, 256] : tensor<256xi32> into tensor<1x256xi32>'''),
  'n32': dict(
    sig='func.func @forward(%arg0: tensor<1x1x32x32xi32>)',
    start='%padded = tensor.pad %arg0 low[0, 0, 2, 2] high[0, 0, 2, 2] {',
    end='%expanded = tensor.expand_shape %collapsed_8 [[0, 1]] output_shape [1, 256]',
    before=['%c0_i32 = arith.constant 0 : i32'],
    block=['tensor.yield %c0_i32 : i32',
           'ins(%cst_7 : tensor<80xi32>) outs(%0 : tensor<80x36xi32>)',
           'ins(%cst_0, %cst : tensor<16x5xi32>, tensor<1x5x1x5xi32>) outs(%3 : tensor<16x5x16xi32>)',
           'indexing_maps = [#map2, #map3, #map4]', '%22 = linalg.index 0 : index', '%23 = linalg.index 1 : index',
           '%25 = affine.apply #map5(%23, %22)', '%extracted = tensor.extract %1[%25, %24] : tensor<80x36xi32>',
           '%26 = arith.muli %extracted, %in_12 : i32', '%27 = arith.addi %26, %out : i32',
           'indexing_maps = [#map6, #map7]', 'ins(%4 : tensor<16x5x16xi32>) outs(%6 : tensor<16x16xi32>)'],
    maps=['#map2 = affine_map<(d0, d1, d2, d3) -> (d2, d3)>', '#map3 = affine_map<(d0, d1, d2, d3) -> (0, d1, 0, d3)>',
          '#map4 = affine_map<(d0, d1, d2, d3) -> (d0, d1, d2)>', '#map5 = affine_map<(d0, d1) -> (d0 + d1 * 5)>',
          '#map6 = affine_map<(d0, d1, d2) -> (d0, d1, d2)>', '#map7 = affine_map<(d0, d1, d2) -> (d0, d2)>'],
    tables=[('%cst_7', 'tensor<80xi32>'), ('%cst_0', 'tensor<16x5xi32>')],
    new=HEAD + GEN.format(wmap='0, d2, 0, d3', w='%cst', wty='tensor<1x5x1x5xi32>') + '''    ^bb0(%xc_w: i32, %xc_acc: i32):
''' + BOUNDS + '''      %xc_x = tensor.extract %arg0[%xc_c0, %xc_c0, %xc_rs, %xc_cs] : tensor<1x1x32x32xi32>
      %xc_xs = arith.select %xc_in, %xc_x, %c0_i32 : i32
      %xc_p = arith.muli %xc_xs, %xc_w : i32
      %xc_s = arith.addi %xc_p, %xc_acc : i32
      linalg.yield %xc_s : i32
    } -> tensor<16x16xi32>
    %collapsed_8 = tensor.collapse_shape %xc_conv [[0, 1]] : tensor<16x16xi32> into tensor<256xi32>
    %expanded = tensor.expand_shape %collapsed_8 [[0, 1]] output_shape [1, 256] : tensor<256xi32> into tensor<1x256xi32>'''),
}

src, dst = sys.argv[1], sys.argv[2]
L = open(src).read().split('\n'); txt = '\n'.join(L)
names = [k for k, v in VARIANTS.items() if v['sig'] in txt]
assert len(names) == 1, f'expected exactly one known @forward signature, found {names}'
V = VARIANTS[names[0]]
def one(pred, what):
    idx = [i for i, l in enumerate(L) if pred(l)]
    assert len(idx) == 1, f'{what}: expected 1 match, found {len(idx)}'
    return idx[0]
s = one(lambda l: l.strip() == V['start'], 'block start')
e = one(lambda l: l.strip().startswith(V['end']), 'block end')
assert s < e
blk = '\n'.join(L[s:e+1]); pre = '\n'.join(L[:s])
for need in V['before']:
    assert need in pre, f'missing before block: {need}'
for need in V['block']:
    assert need in blk, f'unexpected structure, missing in block: {need}'
for need in V['maps']:
    assert need in L, f'unexpected structure, missing map: {need}'
for name, ty in V['tables']:
    m = re.search(re.escape(name) + r' = arith.constant dense<(.*?)> : ' + re.escape(ty), txt)
    assert m, f'table {name} : {ty} not found'
    assert [int(v) for v in re.findall(r'-?\d+', m.group(1))] == [2*i+k for i in range(16) for k in range(5)], \
        f'{name} is not the stride-2 window table 2i+k'
defs = re.findall(r'^    (%[\w]+) = ', blk, re.M)
after = '\n'.join(L[e+1:]); result = V['end'].split()[0]
for d in defs:
    if d != result:
        assert not re.search(re.escape(d) + r'\b', after), f'{d} is used after the block'
assert '%xc_' not in txt, 'name prefix %xc_ already used'
out = L[:s] + V['new'].split('\n') + L[e+1:]
open(dst, 'w').write('\n'.join(out))
print(f'explicit_conv[{names[0]}]: replaced lines {s+1}-{e+1} ({e-s+1} lines) with one conv generic -> {dst}')
