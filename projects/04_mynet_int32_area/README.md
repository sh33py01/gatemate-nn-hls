# 04 — MyNet int32, Bambu AREA preset (+ PLL clock tests)

Bambu AREA preset: maximum resource sharing. Three board builds: board clock 10 MHz, PLL 18 MHz (fails timing) and PLL 14 MHz (passes; top_pll.v).

| | |
|---|---|
| Data types | int32 (values <16,6>) |
| Convolution / layers | torch conv2d / matmul |
| Bambu settings | IDX32=1 MULT=1 SETUP=BAMBU-AREA-MP |
| Accuracy (Python evaluation of the test set) | 95.27% |
| Board | bit-exact on the board (10 MHz and PLL 14 MHz) |

## Results read from the logs

| Cycles (Bambu simulation) | Simulated output | Multiplier instances (s = signed, u = unsigned) |
|---|---|---|
| 56,542 | 1180787 692837 | 1x 32x32 s |

| Board build | nextpnr log | LUT (CPE_LT) | FF | RAM_HALF | Max frequency (after routing) |
|---|---|---|---|---|---|
| board_mynet_int_area | nextpnr.log | 10577 (25%) | 3561 (8%) | 17 (26%) | 19.79 MHz (PASS at 12) |
| board_mynet_int_area_pll | nextpnr.log | 10515 (25%) | 3577 (8%) | 17 (26%) | 15.03 MHz (FAIL at 18) |
| board_mynet_int_area_pll14 | nextpnr.log | 10498 (25%) | 3577 (8%) | 17 (26%) | 16.77 MHz (PASS at 14) |

## How it was built

```bash
IDX32=1 MULT=1 SETUP=BAMBU-AREA-MP bash hw/flow/bambu_variant.sh mynet_int i32_m1_area         # container
KDIR=output/mynet_int/var_i32_m1_area TAG=mynet_int_area bash hw/flow/build_board.sh            # WSL
```

Source folders on the build machine: `output/mynet_int/var_i32_m1_area` (Bambu), `output/mynet_int` (MLIR), `output/board_mynet_int_area`, `output/board_mynet_int_area_pll`, `output/board_mynet_int_area_pll14` (board).
Shared flow scripts: `../../flow/` `top_pll.v`.
