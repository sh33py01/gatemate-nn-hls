#!/bin/bash
# phaseA_device.sh -- CONTAINER, in tutorials/pytorch.
# Phase A of "GateMate in Bambu" (PandA new_device_support, examples/add_device_simple):
# copy the characterization of an already-characterized FPGA and change the device identity to the
# GateMate CCGM1A1. Borrowed device: Xilinx xc7z020-1clg484-YOSYS-VVD (Zynq-7020 characterized with the
# open-source Yosys synthesis, no vendor-specific components). A Lattice ECP5 base was tried first:
# its components are Lattice PMI primitives, Bambu needs Lattice Diamond to simulate them, and they
# would not synthesize for the GateMate anyway.
# BORROWED (not GateMate data): all delays/areas, 6-input LUTs (GateMate CPE ~4-input), 18x25 DSPs
# (GateMate has none). vendor/family stay Xilinx/Zynq-YOSYS-VVD; only model/package/speed grade change.
# Phase B would re-characterize with Yosys+nextpnr for the GateMate (Eucalyptus).
#
#   bash hw/flow/phaseA_device.sh            # 1) checks hw/flow/gatemate_CCGM1A1.xml  2) quick Bambu test on a probe
set -e
P=$(pwd); OUT=$P/hw/flow/gatemate_CCGM1A1.xml
echo "== 1. device file"
# Bambu 2024.10 has its device files compiled into the program (not on disk), so the GateMate file
# is made from the PandA 2024.10 source (tag 2024.10, etc/devices/Xilinx_devices/xc7z020-1clg484-YOSYS-VVD.xml)
# with only model/package/speed grade changed, and shipped as hw/flow/gatemate_CCGM1A1.xml.
[ -f $OUT ] || { echo "$OUT missing: copy gatemate_CCGM1A1.xml into hw/flow/"; exit 1; }
echo "   $OUT ($(grep -c '<cell>' $OUT) characterized cells); device section:"
sed -n '/<device>/,/<\/device>/p' $OUT | sed 's/^/     /'

echo "== 2. quick test on the small int16 matmul probe (narrow_probe3/M16), no simulation"
L=$P/narrow_probe3/M16/05.ll
[ -f $L ] || { echo "$L missing (it came from narrow_probe3.py)"; exit 1; }
for cfg in "nangate45_c5|--device=nangate45 --clock-period=5" \
           "xilinx_c10|--device=xc7z020-1clg484-YOSYS-VVD --clock-period=10" \
           "gatemate_c10|--target-file=$OUT --clock-period=10"; do
  tag=${cfg%%|*}; opts=${cfg#*|}
  W=$P/output/phaseA_probe/$tag; rm -rf $W; mkdir -p $W; cd $W
  if bambu -v2 --compiler=I386_CLANG16 $opts --experimental-setup=BAMBU-BALANCED-MP --channels-number=2 \
       --memory-allocation-policy=ALL_BRAM --top-fname=forward $L > bambu-log 2>&1; then
    V=$(ls -t *.v | grep -vi testbench | head -1)
    units=$(grep -oE '(ui_)?mult_expr_FU_[0-9_]+_i[0-9]+' $V | sort -u | sed -E 's/_[0-9]+_i[0-9]+$//' | sort | uniq -c | tr -s ' ' | tr '\n' ';')
    echo "   $tag: OK   multipliers:${units:- none found}"
  else
    echo "   $tag: FAILED"; grep -iE "error|abort" bambu-log | head -5 | sed 's/^/      /'
  fi
  cd $P
done
echo "send me this output"
