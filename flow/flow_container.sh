#!/bin/bash
# [MODEL=jet NOUT=5] [OUTFMT=int] flow_container.sh NAME [weights.pth]
#   OUTFMT=int: integer model from mynet_int.py (export it first into output/NAME/01_tosa.mlir)
#   MODEL: mynet (default) | jet ; NOUT: outputs printed by the simulation (default 2)
# Run in the DEVCONTAINER from tutorials/pytorch. Full SODA/Bambu flow for MyNet:
#   export (if output/NAME/01_tosa.mlir is missing) -> linalg -> soda.launch/copy edits ->
#   soda-opt -> transpose fold -> mlir-opt -> LLVM IR -> Bambu (shared units, ALL_BRAM) + simulation
# Regression test of this script on the known-good model:
#   mkdir -p output/regress && cp output/01_tosa.mlir output/regress/ && bash hw/flow/flow_container.sh regress
set -euo pipefail
NAME=$1; PTH=${2:-}; MODEL=${MODEL:-mynet}; NOUT=${NOUT:-2}
D=output/$NAME; H=hw/flow; S=../../scripts
mkdir -p $D
if [ ! -f $D/01_tosa.mlir ]; then
  [ -n "$PTH" ] || { echo "no $D/01_tosa.mlir and no weights given"; exit 1; }
  python3 $H/export_tosa.py "$PTH" $D/01_tosa.mlir --model $MODEL | tee $D/export.log
fi
echo "== tosa -> linalg"
$S/tosa_to_linalg.sh $D/01_tosa.mlir $D/02_linalg.mlir
[ -s $D/02_linalg.mlir ] || { echo "tosa_to_linalg.sh did not write $D/02_linalg.mlir - show me: head -40 $S/tosa_to_linalg.sh"; exit 1; }
# FUSE=1: fuse elementwise linalg ops on tensors, then bufferize with the same passes as tosa_to_linalg.sh.
# Guard: those passes on the unfused file must reproduce 02_linalg.mlir byte for byte, else stop.
case "${CONV:-gather}" in gather) ;; explicit) [ "${FUSE:-0}" = "1" ] || { echo "CONV=explicit needs FUSE=1"; exit 1; } ;; *) echo "CONV must be gather or explicit"; exit 1 ;; esac
if [ "${FUSE:-0}" = "1" ]; then
  echo "== fuse elementwise ops (FUSE=1)"
  T=$D/02_linalg_on_tensors.mlir
  [ -s $T ] || { echo "missing $T"; exit 1; }
  BUF=(--tosa-to-arith="include-apply-rescale=true" --canonicalize -convert-tensor-to-linalg
    -empty-tensor-to-alloc-tensor -eliminate-empty-tensors
    "-one-shot-bufferize=function-boundary-type-conversion=identity-layout-map bufferize-function-boundaries allow-return-allocs-from-loops unknown-type-conversion=identity-layout-map"
    -func-bufferize -buffer-deallocation-simplification -bufferization-lower-deallocations
    --buffer-results-to-out-params --canonicalize -cse)
  mlir-opt "${BUF[@]}" $T -o $D/02_linalg_control.mlir
  cmp -s $D/02_linalg.mlir $D/02_linalg_control.mlir || { echo "FUSE guard failed: passes differ from $S/tosa_to_linalg.sh"; exit 1; }
  mlir-opt --linalg-fuse-elementwise-ops $T -o $D/02_fused_on_tensors.mlir
  F=$D/02_fused_on_tensors.mlir
  if [ "${CONV:-gather}" = "explicit" ]; then
    python3 $H/explicit_conv.py $F $D/02_conv_on_tensors.mlir; F=$D/02_conv_on_tensors.mlir
  fi
  mlir-opt "${BUF[@]}" $F -o $D/02_linalg.mlir
  echo "fused: linalg.generic $(grep -c 'linalg.generic' $T) -> $(grep -c 'linalg.generic' $D/02_fused_on_tensors.mlir)"
fi
echo "== soda.launch + copy rewrite"
python3 $H/prepare_soda.py $D/02_linalg.mlir $D/03_searched-edited.mlir
echo "== soda-opt"
soda-opt -soda-outline-bambu-code -soda-extract-arguments-to-c-testbench=using-bare-ptr \
  -soda-generate-bambu-accelcode=no-aa $D/03_searched-edited.mlir -o $D/04_pre_expand.mlir
# print the kernel outputs in the (regenerated) testbench
python3 - "$NOUT" <<'PY'
import sys
n = int(sys.argv[1]); p = 'forward_kernel_testbench.c'
s = ''.join(l for l in open(p) if 'RTL_OUT' not in l)
call = 'forward_kernel((void*) P0, (void*) P1);'
assert call in s, "kernel call not found in forward_kernel_testbench.c"
import os
if os.environ.get('OUTFMT') == 'int':        # integer model (mynet_int.py): outputs are int32
    fmt = ' '.join(['%d'] * n); args = ', '.join(f'((int*)P1)[{i}]' for i in range(n))
else:
    fmt = ' '.join(['%.9g'] * n); args = ', '.join(f'((float*)P1)[{i}]' for i in range(n))
s = s.replace(call, call + '\n      printf("RTL_OUT ' + fmt + '\\n", ' + args + ');', 1)
open(p, 'w').write(s)
print("testbench prints", n, "outputs")
PY
echo "== fold weight transposes"
if grep -q "linalg.transpose" $D/04_pre_expand.mlir; then
  python3 $H/fold_weight_transpose.py $D/04_pre_expand.mlir $D/04_nt.mlir
else
  echo "no weight transposes (e.g. integer model) - nothing to fold"; cp $D/04_pre_expand.mlir $D/04_nt.mlir
fi
echo "== lower to LLVM"
mlir-opt \
  --promote-buffers-to-stack='max-alloc-size-in-bytes=65536 max-rank-of-allocated-memref=4' \
  -expand-strided-metadata -memref-expand -convert-linalg-to-loops -lower-affine -arith-expand \
  -convert-math-to-llvm -convert-scf-to-cf -finalize-memref-to-llvm \
  --convert-func-to-llvm='use-bare-ptr-memref-call-conv=1' --convert-arith-to-llvm \
  --convert-cf-to-llvm --reconcile-unrealized-casts $D/04_nt.mlir -o $D/04_nt_llvm.mlir
mlir-translate --mlir-to-llvmir $D/04_nt_llvm.mlir -o $D/05_nt.ll
grep -q "define void @forward_kernel(ptr %0, ptr %1)" $D/05_nt.ll || { echo "unexpected kernel signature"; grep "define.*forward_kernel" $D/05_nt.ll; exit 1; }
[ "$(grep -c 'malloc\|stacksave' $D/05_nt.ll || true)" = "0" ] || { echo "malloc/stacksave left in $D/05_nt.ll"; exit 1; }
echo "== Bambu + simulation"
BAMBU_DEVICE=nangate45 BAMBU_MEMPOLICY=ALL_BRAM BAMBU_RUN_SIMULATION=true \
  $S/ll_to_verilog_share.sh $D/05_nt.ll $D/sim/06_verilog.v > $D/bambu_run.log 2>&1 \
  || { tail -30 $D/bambu_run.log; exit 1; }
echo "== result"
grep -E "RTL_OUT|Average execution" $D/sim/bambu-log | sort -u
[ -f $D/export.log ] && grep "expected RTL_OUT" $D/export.log || true
echo "Next (WSL): bash hw/flow/flow_board.sh $NAME ${PTH:-output/tosa_weights.pth}"
