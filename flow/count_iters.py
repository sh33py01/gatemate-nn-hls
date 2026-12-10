"""Iteration count per linalg op in a bufferized MLIR file (static shapes only).
generic: each loop dim's extent is taken from an operand whose indexing map has exactly d_i at a result position.
fill: product of output shape. Fails loudly if a dim cannot be resolved."""
import re, sys
from math import prod
src = open(sys.argv[1]).read()
maps = {m: (ins.split(','), [r.strip() for r in res.split(',')] if res.strip() else [])
        for m, ins, res in re.findall(r'^(#map\d*) = affine_map<\(([^)]*)\) -> \(([^)]*)\)>', src, re.M)}
def shape(t):
    s = re.match(r'memref<([^,>]*)', t).group(1).split('x')[:-1]
    return [int(x) for x in s]
rows = []; total = 0
for ln, line in enumerate(src.split('\n'), 1):
    if 'linalg.fill' in line:
        n = prod(shape(re.search(r'outs\(%\w+ : (memref<[^>]*>)', line).group(1)))
        rows.append((ln, 'fill', n)); total += n
    elif 'linalg.generic' in line:
        mnames = re.search(r'indexing_maps = \[([^\]]*)\]', line).group(1).split(', ')
        its = re.search(r'iterator_types = \[([^\]]*)\]', line).group(1).split(', ')
        types = re.findall(r'(memref<[^>]*>)', line.split('ins(')[1])
        assert len(types) == len(mnames), (ln, types, mnames)
        ext = [None] * len(its)
        for mn, t in zip(mnames, types):
            dims, res = maps[mn]; sh = shape(t)
            for k, r in enumerate(res):
                m = re.fullmatch(r'd(\d+)', r)
                if m:
                    d = int(m.group(1)); assert ext[d] in (None, sh[k]), (ln, d, ext[d], sh[k]); ext[d] = sh[k]
        assert None not in ext, (ln, ext)
        n = prod(ext); red = 'R' if any('reduction' in i for i in its) else ' '
        rows.append((ln, f'generic{red} {ext}', n)); total += n
for r in rows: print(f'{r[0]:4d}  {r[1]:28s} {r[2]:7d}')
print('ops', len(rows), 'TOTAL', total)
