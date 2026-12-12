#!/bin/bash
# verify_results.sh -- check every number reported for the 8-bit MyNet correction (Dec 2026)
# against the log it comes from. Read-only. Run from tutorials/pytorch (WSL or container).
#   bash verify_results.sh          (from tutorials/pytorch; the script itself may live anywhere)
# Prints one PASS/FAIL line per claim and a summary; exit status 0 only if everything passes.
[ -d output ] && [ -d hw/flow ] || { echo "run from tutorials/pytorch"; exit 2; }
P=0; F=0
ok()  { echo "PASS  $1"; P=$((P+1)); }
ko()  { echo "FAIL  $1   ($2)"; F=$((F+1)); }
has() { grep -qF -- "$3" "$2" 2>/dev/null && ok "$1" || ko "$1" "'$3' not in $2"; }
cyc() { has "$1 cycles=$3" "$2" "Average execution        : $3 cycles"; }
rtl() { has "$1 RTL_OUT $3" "$2" "RTL_OUT $3"; }
fmax() { local v; v=$(grep "Max frequency" "$2" 2>/dev/null | tail -1 | grep -oE '[0-9.]+ MHz' | head -1)
         [ "$v" = "$3 MHz" ] && ok "$1 fmax=$3" || ko "$1 fmax=$3" "post-route line says '${v:-none}' in $2"; }
util() { local v; v=$(grep -m1 -E " $3:" "$2" 2>/dev/null | grep -oE '[0-9]+/' | head -1)
         [ "$v" = "$4/" ] && ok "$1 $3=$4" || ko "$1 $3=$4" "found '${v:-none}' in $2"; }
iters() { local v; v=$(python3 hw/flow/count_iters.py "$2" 2>/dev/null | tail -1)
          [ "$v" = "$3" ] && ok "$1 '$3'" || ko "$1 '$3'" "count_iters says '${v:-error}'"; }
cpfu() { local n c; n=$(grep -n "Critical path report for clock" "$2" 2>/dev/null | tail -1 | cut -d: -f1)
         [ -n "$n" ] || { ko "$1" "no critical path report in $2"; return; }
         c=$(sed -n "$n,\$p" "$2" | grep -cE "expr_FU")
         if [ "$3" = none ]; then [ "$c" = 0 ] && ok "$1 (no Bambu unit on path)" || ko "$1" "$c expr_FU lines on path"
         else sed -n "$n,\$p" "$2" | grep -q "$3" && ok "$1 (path through $3)" || ko "$1" "$3 not on path"; fi; }
O=output; B=$O/board

echo "== repository"
git -C hw diff --quiet HEAD && ok "hw/: no changes to tracked files (HEAD $(git -C hw rev-parse --short HEAD))" || ko "hw/ tracked files" "uncommitted changes"
[ "$(sha256sum hw/flow/explicit_conv.py | cut -c1-8)" = 799049c3 ] && ok "explicit_conv.py sha256 799049c3" || ko "explicit_conv.py hash" "differs"
[ "$(sha256sum hw/flow/count_iters.py  | cut -c1-8)" = 2e5767b7 ] && ok "count_iters.py sha256 2e5767b7" || ko "count_iters.py hash" "differs"

echo "== simulation: old code (07 gather) and fusion"
cyc "old flow (fresh_n8g)" $O/fresh_n8g/sim/bambu-log 71464;   rtl "old flow" $O/fresh_n8g/sim/bambu-log "634 103"
cyc "old flow from committed code (final_off)" $O/final_off/sim/bambu-log 71464
cyc "old code IDX32 MULT=2 ADD=4" $O/fresh_n8g/var_i32_m2_a4/bambu-log 69500
cyc "old code IDX32 no limits" $O/fresh_n8g/var_i32/bambu-log 68600; rtl "old code no limits" $O/fresh_n8g/var_i32/bambu-log "634 103"
cyc "FUSE=1 (fuse_on)" $O/fuse_on/sim/bambu-log 40648;         rtl "FUSE=1" $O/fuse_on/sim/bambu-log "634 103"
iters "iterations old flow (fuse_off)" $O/fuse_off/04_nt.mlir "ops 42 TOTAL 36153"
iters "iterations FUSE=1 (fuse_on)" $O/fuse_on/04_nt.mlir "ops 19 TOTAL 17837"

echo "== simulation: explicit convolution (committed code, final_*)"
for x in "n8 634 103 12315" "n10 7486 3121 12572" "n32 1180787 692837 12573"; do set -- $x
  cyc "$1 flow" $O/final_$1/sim/bambu-log $4;      rtl "$1 flow" $O/final_$1/sim/bambu-log "$2 $3"
  cyc "$1 IDX32" $O/final_$1/var_i32/bambu-log $4; rtl "$1 IDX32" $O/final_$1/var_i32/bambu-log "$2 $3"
  iters "iterations $1" $O/final_$1/04_nt.mlir "ops 12 TOTAL 9028"
done
cyc "n8 IDX32 MULT=2" $O/conv_x/var_i32_m2/bambu-log 13085
cyc "n8 IDX32 ADD=4"  $O/conv_x/var_i32_a4/bambu-log 12574
cyc "n8 IDX32 MULT=2 ADD=4" $O/conv_x/var_i32_m2_a4/bambu-log 13087
cyc "n8 IDX32 clock 3 ns" $O/conv_x/var_i32_c3/bambu-log 18210
cyc "int32 reference 02 (mynet_int, flow)" $O/mynet_int/sim/bambu-log 31743
cyc "int32 reference 02 IDX32" $O/mynet_int/var_i32/bambu-log 31695; rtl "int32 reference 02 IDX32" $O/mynet_int/var_i32/bambu-log "1180787 692837"

echo "== board, resource builds (default top, 3 seeds)"
bd() { local tag=$1 lt=$2 ff=$3 ram=$4; shift 4; local s=1
  util "$tag" ${B}_${tag}_s1/nextpnr.log CPE_LT $lt; util "$tag" ${B}_${tag}_s1/nextpnr.log CPE_FF $ff
  util "$tag" ${B}_${tag}_s1/nextpnr.log RAM_HALF $ram
  for f in "$@"; do fmax "$tag s$s" ${B}_${tag}_s$s/nextpnr.log $f; s=$((s+1)); done; }
bd conv_x_i32        12166 2327  9 21.64 21.62 21.25
bd conv_x_i32_m2_a4  10373 2567  9 10.84 11.98 12.08
bd conv_n10g_i32     22097 3049 15 16.40 18.58 17.51
bd conv_n32g_i32     25966 3459 15 17.55 18.26 18.98
bd old_n8_i32        23404 5032 46 18.03 18.45 19.01
bd old_n8_m2a4       21658 5712 46 11.21 10.74 10.84
for s in 1 2 3; do fmax "n8 i32 target 25 MHz s$s" ${B}_conv_x_i32_f25_s$s/nextpnr.log $(echo 21.64 21.62 21.25 | cut -d' ' -f$s)
  has "n8 i32 target 25 MHz s$s FREQ recorded" ${B}_conv_x_i32_f25_s$s/versions.txt "FREQ=25"; done

echo "== critical paths"
for s in 1 2 3; do
  cpfu "n8 i32 s$s" ${B}_conv_x_i32_s$s/nextpnr.log none
  cpfu "n8 MULT=2 ADD=4 s$s" ${B}_conv_x_i32_m2_a4_s$s/nextpnr.log ui_mult_expr_FU_16_16_16
  cpfu "old i32 s$s" ${B}_old_n8_i32_s$s/nextpnr.log none
  cpfu "old MULT=2 ADD=4 s$s" ${B}_old_n8_m2a4_s$s/nextpnr.log ui_plus_expr_FU_32_32_32
done

echo "== board version (07 recipe) and board test"
fmax "n8 board version (top_n8)" ${B}_conv_x_i32_n8/nextpnr.log 22.21
util "n8 board version" ${B}_conv_x_i32_n8/nextpnr.log CPE_LT 12079
util "n8 board version" ${B}_conv_x_i32_n8/nextpnr.log RAM_HALF 9
fmax "07 board version (first version)" hw/archive/first_version/07_mynet_int8/5_board/board_n8g_board_fb/nextpnr_s1.log 11.52
util "07 board version" hw/archive/first_version/07_mynet_int8/5_board/board_n8g_board_fb/nextpnr_s1.log CPE_LT 21147
util "07 board version" hw/archive/first_version/07_mynet_int8/5_board/board_n8g_board_fb/nextpnr_s1.log RAM_HALF 46

echo "== first-version numbers and accuracies quoted from projects/ (Python evaluation, 10,000 images)"
has "08 (first version) cycles 86,231" hw/archive/first_version/08_mynet_int32_gather/README.md "86,231"
has "07 accuracy 94.53%" hw/archive/first_version/07_mynet_int8/README.md "94.53%"
has "08 accuracy 95.27%" hw/archive/first_version/08_mynet_int32_gather/README.md "95.27%"
has "09 accuracy 95.23%" hw/archive/first_version/09_mynet_int10/README.md "95.23%"
T=${B}_conv_x_i32_n8/test20.txt
[ "$(grep -c 'integer reference: YES' $T 2>/dev/null)" = 20 ] && ok "board test 20/20 bit-exact" || ko "board test bit-exact" "not 20/20"
[ "$(grep -c 'Kernel cycles: 12315 ' $T 2>/dev/null)" = 20 ] && ok "board test 20/20 cycles=12315" || ko "board test cycles" "not 20/20"
[ "$(grep -c '(correct)' $T 2>/dev/null)" = 19 ] && ok "board test 19/20 correct class" || ko "board test class" "not 19/20"

echo "== summary: $P passed, $F failed"
[ $F = 0 ]
