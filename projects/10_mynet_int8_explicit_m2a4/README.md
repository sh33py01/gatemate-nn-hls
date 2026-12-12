# 10 — MyNet, 8 bit, explicit convolution with MULT=2 ADD=4 (cost of resource sharing)

07 with the MULT=2 ADD=4 limits of the first version: isolates the cost of resource sharing. The critical path runs through the shared 16x16 multiplier in all 3 seeds (median 11.98 MHz against 21.62 MHz for 07).

| | |
|---|---|
| Data types | int8, int16 products |
| Convolution / layers | explicit convolution (one loop) + fused layers |
| Bambu settings | IDX32=1 MULT=2 ADD=4 FUSE=1 CONV=explicit |
| Accuracy (Python evaluation of the test set) | 94.53% |
| Board | resource builds only; seeds 1 and 2 miss the 12 MHz target (10.84, 11.98 MHz), seed 3 passes (12.08) |

## Results read from the logs

| Cycles (Bambu simulation) | Simulated output | Multiplier instances (s = signed, u = unsigned) |
|---|---|---|
| 13,087 | 634 103 | 2x 16x16 u, 2x 32x32 u, 2x 8x8 s, 2x 8x8 u |

| Board build | nextpnr log | LUT (CPE_LT) | FF | RAM_HALF | Max frequency (after routing) |
|---|---|---|---|---|---|
| board_conv_x_i32_m2_a4_s1 | nextpnr.log | 10373 (25%) | 2567 (6%) | 9 (14%) | 10.84 MHz (FAIL at 12) |
| board_conv_x_i32_m2_a4_s2 | nextpnr.log | 10373 (25%) | 2567 (6%) | 9 (14%) | 11.98 MHz (FAIL at 12) |
| board_conv_x_i32_m2_a4_s3 | nextpnr.log | 10373 (25%) | 2567 (6%) | 9 (14%) | 12.08 MHz (PASS at 12) |

## How it was built

```bash
IDX32=1 MULT=2 ADD=4 bash hw/flow/bambu_variant.sh conv_x i32_m2_a4                                   # container
SEED=$s KDIR=output/conv_x/var_i32_m2_a4 TAG=conv_x_i32_m2_a4_s$s bash hw/flow/build_board.sh noflash # WSL, s = 1 2 3
```

Source folders on the build machine: `output/conv_x/var_i32_m2_a4` (Bambu), `output/conv_x` (MLIR), `output/board_conv_x_i32_m2_a4_s1`, `output/board_conv_x_i32_m2_a4_s2`, `output/board_conv_x_i32_m2_a4_s3` (board).
Shared flow scripts: `../../flow/` `explicit_conv.py`.
