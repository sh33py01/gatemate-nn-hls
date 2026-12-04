#!/bin/bash
# bambu_variant.sh -- rerun only the Bambu step of a design already processed by flow_container.sh,
# with different options, into output/NAME/var_TAG (container, in tutorials/pytorch).
#
#   bash hw/flow/bambu_variant.sh NAME TAG [extra bambu options ...]
#
# Environment options:
#   IDX32=1        lower MLIR -> LLVM with 32-bit index arithmetic (default MLIR uses 64-bit)
#   MULT=n         at most n multipliers of each kind (mult_expr_FU and ui_mult_expr_FU), constraints file
#   ADD=n          at most n adders of each kind (plus_expr_FU and ui_plus_expr_FU)
#   CLK=ns         Bambu --clock-period (default 5, as in the flow)
#   DEVICE=name    Bambu --device (default nangate45)    |  TARGET=file  -> --target-file=file
#   SETUP=preset   Bambu --experimental-setup (default BAMBU-BALANCED-MP)
#
# Examples:
#   bash hw/flow/bambu_variant.sh mynet_int base                       # must reproduce the flow result
#   IDX32=1 bash hw/flow/bambu_variant.sh mynet_int i32
#   IDX32=1 MULT=1 bash hw/flow/bambu_variant.sh mynet_int i32_m1
#   IDX32=1 MULT=1 CLK=10 bash hw/flow/bambu_variant.sh mynet_int i32_m1_c10
# Board (WSL): KDIR=output/NAME/var_TAG TAG=NAME_TAG bash hw/flow/build_board.sh
set -e
NAME=$1; TAG=$2
[ -n "$NAME" ] && [ -n "$TAG" ] || { sed -n 2,20p "$0"; exit 1; }
shift 2
P=$(pwd); D=$P/output/$NAME; V=$D/var_$TAG
[ -f $D/04_nt.mlir ] || { echo "$D/04_nt.mlir missing: run flow_container.sh for $NAME first"; exit 1; }
rm -rf $V; mkdir -p $V

# testbench (with the RTL_OUT print added by flow_container.sh)
TB=$D/forward_kernel_testbench.c
if [ ! -f $TB ]; then
  grep -q RTL_OUT $P/forward_kernel_testbench.c || { echo "no testbench with RTL_OUT: rerun flow_container.sh $NAME"; exit 1; }
  cp $P/forward_kernel_testbench.c $TB
fi

LL=$D/05_nt.ll
if [ "${IDX32:-0}" = 1 ]; then
  echo "== lowering with 32-bit index arithmetic"
  mlir-opt \
    --promote-buffers-to-stack='max-alloc-size-in-bytes=65536 max-rank-of-allocated-memref=4' \
    -expand-strided-metadata -memref-expand -convert-linalg-to-loops -lower-affine -arith-expand \
    -convert-math-to-llvm -convert-scf-to-cf -finalize-memref-to-llvm='index-bitwidth=32' \
    --convert-func-to-llvm='use-bare-ptr-memref-call-conv=1 index-bitwidth=32' \
    --convert-arith-to-llvm='index-bitwidth=32' --convert-cf-to-llvm='index-bitwidth=32' \
    --reconcile-unrealized-casts $D/04_nt.mlir -o $V/04_llvm.mlir
  mlir-translate --mlir-to-llvmir $V/04_llvm.mlir -o $V/05.ll
  grep -q "define void @forward_kernel(ptr %0, ptr %1)" $V/05.ll || { echo "unexpected kernel signature"; exit 1; }
  echo "   i64 operations left in LLVM: $(grep -c ' i64 ' $V/05.ll || true)  (base: $(grep -c ' i64 ' $LL || true))"
  LL=$V/05.ll
fi

EXTRA=()
if [ -n "$MULT$ADD" ]; then
  {
    echo '<?xml version="1.0"?>'
    echo '<constraints><HLS_constraints>'
    for fu in ${MULT:+mult_expr_FU ui_mult_expr_FU}; do
      echo "  <tech_constraints fu_name=\"$fu\" fu_library=\"STD_FU\" n=\"$MULT\"/>"
    done
    for fu in ${ADD:+plus_expr_FU ui_plus_expr_FU}; do
      echo "  <tech_constraints fu_name=\"$fu\" fu_library=\"STD_FU\" n=\"$ADD\"/>"
    done
    echo '</HLS_constraints></constraints>'
  } > $V/constraints.xml
  EXTRA+=($V/constraints.xml)
fi
if [ -n "$TARGET" ]; then DEV="--target-file=$TARGET"; else DEV="--device=${DEVICE:-nangate45}"; fi

echo "== Bambu ($DEV, clock-period ${CLK:-5}${MULT:+, max $MULT multipliers}${ADD:+, max $ADD adders}${IDX32:+, 32-bit index})"
cd $V
bambu -v3 -lm --soft-float --compiler=I386_CLANG16 $DEV --clock-period=${CLK:-5} \
  --experimental-setup=${SETUP:-BAMBU-BALANCED-MP} --channels-number=2 --memory-allocation-policy=ALL_BRAM \
  --generate-tb=$TB --simulate --simulator=VERILATOR --top-fname=forward_kernel \
  "$@" $LL "${EXTRA[@]}" > bambu-log 2>&1 || { tail -30 bambu-log; exit 1; }
OUT=$(ls -t *.v | grep -vi testbench | head -1)
cp "$OUT" 06_verilog.v
echo "== result ($V)"
grep -E "RTL_OUT|Average execution" bambu-log | sort -u
echo "arithmetic units (instances per type and width):"
grep -oE '(ui_)?(mult|plus|minus)_expr_FU_[0-9_]+_i[0-9]+' 06_verilog.v | sort -u \
  | sed -E 's/_[0-9]+_i[0-9]+$//' | sort | uniq -c | sed 's/^/   /'
echo "float units: $(grep -v '^//' 06_verilog.v | grep -ci float || true)   dividers: $(grep -ciE 'div_expr|divide' 06_verilog.v || true)"
