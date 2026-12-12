# 11 — MyNet 8 bit, Bambu GateMate device file (phase A) at 11 ns

Phase A: Bambu device file for the GateMate made as in PandA examples/add_device_simple (Zynq-7020 Yosys characterization, only model/package changed). 10 ns is impossible with these data (BRAM 10.18 ns).

| | |
|---|---|
| Data types | int8, int16 products |
| Convolution / layers | gather (2 index_select) + multiply-sum |
| Bambu settings | IDX32=1 MULT=2 ADD=4 CLK=11, --target-file gatemate_CCGM1A1.xml |
| Accuracy (Python evaluation of the test set) | 94.53% |
| Board | 9.46 MHz: below the 10 MHz board clock |

## Results read from the logs

| Cycles (Bambu simulation) | Simulated output | Multiplier instances (s = signed, u = unsigned) |
|---|---|---|
| 113,167 | 634 103 | 2x 16x16 u, 2x 8x8 u, 1x 8x8 s |

| Board build | nextpnr log | LUT (CPE_LT) | FF | RAM_HALF | Max frequency (after routing) |
|---|---|---|---|---|---|
| board_n8g_gm11 | nextpnr.log | 21950 (53%) | 6386 (15%) | 46 (71%) | 9.46 MHz (FAIL at 10) |

## How it was built

```bash
IDX32=1 MULT=2 ADD=4 CLK=11 TARGET=$(pwd)/hw/flow/gatemate_CCGM1A1.xml bash hw/flow/bambu_variant.sh mynet_n8g gatemate_c11
FREQ=10 TOP=top_n8 EXTRA_V=$(pwd)/hw/flow/top_n8.v KDIR=output/mynet_n8g/var_gatemate_c11 TAG=n8g_gm11 bash hw/flow/build_board.sh noflash
```

Source folders on the build machine: `output/mynet_n8g/var_gatemate_c11` (Bambu), `output/mynet_n8g` (MLIR), `output/board_n8g_gm11` (board).
Shared flow scripts: `../../../flow/` `top_n8.v`, `gatemate_CCGM1A1.xml`, `phaseA_device.sh`.
