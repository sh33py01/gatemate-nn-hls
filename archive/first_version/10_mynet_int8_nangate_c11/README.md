# 10 — MyNet 8 bit, Bambu nangate45 at 11 ns (phase A reference)

Same design as mynet_int8, Bambu clock period 11 ns instead of 5 ns: the reference for the GateMate device file (same clock, only the device model differs).

| | |
|---|---|
| Data types | int8, int16 products |
| Convolution / layers | gather (2 index_select) + multiply-sum |
| Bambu settings | IDX32=1 MULT=2 ADD=4 CLK=11 (nangate45) |
| Accuracy (Python evaluation of the test set) | 94.53% |
| Board | 5.56 MHz: below the 10 MHz board clock |

## Results read from the logs

| Cycles (Bambu simulation) | Simulated output | Multiplier instances (s = signed, u = unsigned) |
|---|---|---|
| 57,706 | 634 103 | 2x 16x16 u, 1x 32x32 u, 2x 8x8 u, 4x 8x8 s |

| Board build | nextpnr log | LUT (CPE_LT) | FF | RAM_HALF | Max frequency (after routing) |
|---|---|---|---|---|---|
| board_n8g_nc11 | nextpnr.log | 21020 (51%) | 5430 (13%) | 46 (71%) | 5.56 MHz (FAIL at 10) |

## How it was built

```bash
IDX32=1 MULT=2 ADD=4 CLK=11 bash hw/flow/bambu_variant.sh mynet_n8g nangate_c11                     # container
FREQ=10 TOP=top_n8 EXTRA_V=$(pwd)/hw/flow/top_n8.v KDIR=output/mynet_n8g/var_nangate_c11 TAG=n8g_nc11 bash hw/flow/build_board.sh noflash
```

Source folders on the build machine: `output/mynet_n8g/var_nangate_c11` (Bambu), `output/mynet_n8g` (MLIR), `output/board_n8g_nc11` (board).
Shared flow scripts: `../../../flow/` `top_n8.v`.
