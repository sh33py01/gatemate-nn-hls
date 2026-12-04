#!/bin/bash
# yosys_profile.sh -- where does the logic of a Bambu kernel go? (WSL, OSS CAD Suite loaded)
# Synthesizes the kernel alone for GateMate WITHOUT flattening and lists, per Bambu module
# (summed over all its instances): logic cells (LUT trees / muxes), adder cells, flip-flops,
# multipliers (CC_MULT, expanded into many CPEs later by nextpnr) and block RAMs.
#
#   bash hw/flow/yosys_profile.sh output/mynet_int/var_i32_m1        # integer MyNet
#   bash hw/flow/yosys_profile.sh output/trained/sim                  # float MyNet, for comparison
set -e
K=$(cd "$1" && pwd)
SRC=06_gm.v; [ -f $K/$SRC ] || SRC=06_verilog.v
[ -f $K/$SRC ] || { echo "no 06_gm.v / 06_verilog.v in $K"; exit 1; }
cd $K
yosys -q -l profile_yosys.log -p "read_verilog -defer $SRC; hierarchy -top forward_kernel; \
  synth_gatemate -top forward_kernel -luttree -nomx8 -noflatten -noiopad -noclkbuf; \
  tee -o profile_stat.txt stat -top forward_kernel; \
  tee -o profile_mult.txt dump t:CC_MULT" >/dev/null
python3 - profile_stat.txt profile_mult.txt <<'PY'
import re, sys, collections
txt = open(sys.argv[1]).read()
secs = {m.group(1): m.group(2) for m in re.finditer(r"=== (\S+) ===(.*?)(?==== |\Z)", txt, re.S)}
mods = set(secs) - {'design'}
def cat(c):
    if c == 'CC_MULT': return 'mult'
    if c.startswith('CC_BRAM'): return 'ram'
    if c.startswith('CC_DFF') or c.startswith('CC_DLT'): return 'ff'
    if c.startswith('CC_ADDF'): return 'add'
    if re.match(r'CC_(L2T|LUT|MX)', c): return 'logic'
    return None
def own(mod):
    cats, subs = collections.Counter(), collections.Counter()
    for line in secs[mod].splitlines():
        mm = re.match(r"\s+(\d+)\s+(\S+)\s*$", line) or re.match(r"\s+(\S+)\s+(\d+)\s*$", line)
        if not mm: continue
        a, b = mm.groups()
        cnt, name = (int(a), b) if a.isdigit() else (int(b), a)
        if name in mods: subs[name] += cnt
        elif cat(name): cats[cat(name)] += cnt
    return cats, subs
per = collections.defaultdict(collections.Counter)
def walk(mod, k):
    cats, subs = own(mod)
    for c, n in cats.items(): per[mod][c] += n * k
    for s, c in subs.items(): walk(s, k * c)
walk('forward_kernel', 1)
tot = collections.Counter()
for c in per.values(): tot.update(c)
print(f"kernel total: logic {tot['logic']}, adders {tot['add']}, FF {tot['ff']}, "
      f"multiplier cells {tot['mult']}, BRAM {tot['ram']}")
def short(m):
    m = re.sub(r"^\$paramod\$[0-9a-f]+\\", "", m)
    m = re.sub(r"^\$paramod\\", "", m)
    m = re.sub(r"\\(\w+)=s32'0*([01]+)", lambda g: f" {g.group(1)}={int(g.group(2), 2)}", m)
    return m.replace("\\", " ")[:50]
print(f"{'module (all instances)':50s} {'logic':>7s} {'add':>6s} {'FF':>6s} {'mult':>5s} {'BRAM':>5s} logic%")
for mod, c in sorted(per.items(), key=lambda kv: -(kv[1]['logic'] + kv[1]['add']))[:18]:
    print(f"{short(mod):50s} {c['logic']:7d} {c['add']:6d} {c['ff']:6d} {c['mult']:5d} {c['ram']:5d} "
          f"{100 * c['logic'] / max(tot['logic'], 1):5.1f}%")
# multiplier widths
try:
    d = open(sys.argv[2]).read()
    widths = collections.Counter()
    for cell in re.split(r"\n\s*cell ", d)[1:]:
        a = re.search(r"parameter \\A_WIDTH (\d+)", cell); b = re.search(r"parameter \\B_WIDTH (\d+)", cell)
        if a and b: widths[f"{a.group(1)} x {b.group(1)}"] += 1
    if widths:
        print("multiplier cells by width: " + ", ".join(f"{n}x [{w}]" for w, n in widths.most_common()))
except FileNotFoundError:
    pass
PY
echo "(full statistics: $K/profile_stat.txt)"
