# 07 — MyNet, 8 bit, explicit convolution (corrected version, Dec 2026)

Corrected version of archive/first_version/07_mynet_int8. FUSE=1 fuses the elementwise operations and CONV=explicit (explicit_conv.py) writes the convolution as one loop: 36,153 -> 9,028 iterations. The MULT=2 ADD=4 limits are dropped: they put shared units on the critical path. board_conv_x_i32_n8 = board version (top_n8, FREQ=10, FORCE_BRAM=1, seed 1) with the 20-image test; board_conv_x_i32_s1..s3 = resource builds (default top, seeds 1-3). Details: results/mynet8_correction_dec2026.md.

| | |
|---|---|
| Data types | int8, int16 products |
| Convolution / layers | explicit convolution (one loop) + fused layers |
| Bambu settings | IDX32=1 FUSE=1 CONV=explicit (no MULT/ADD limits) |
| Accuracy (Python evaluation of the test set) | 94.53% |
| Board | 20/20 images bit-exact on the board (12,315 cycles = 1.23 ms at 10 MHz; test20.txt) |

## Results read from the logs

| Cycles (Bambu simulation) | Simulated output | Multiplier instances (s = signed, u = unsigned) |
|---|---|---|
| 12,315 | 634 103 | 17x 16x16 u, 3x 32x32 u, 7x 8x8 u, 5x 8x8 s |

| Board build | nextpnr log | LUT (CPE_LT) | FF | RAM_HALF | Max frequency (after routing) |
|---|---|---|---|---|---|
| board_conv_x_i32_n8 | nextpnr.log | 12079 (29%) | 2327 (5%) | 9 (14%) | 22.21 MHz (PASS at 10) |
| board_conv_x_i32_s1 | nextpnr.log | 12166 (29%) | 2327 (5%) | 9 (14%) | 21.64 MHz (PASS at 12) |
| board_conv_x_i32_s2 | nextpnr.log | 12166 (29%) | 2327 (5%) | 9 (14%) | 21.62 MHz (PASS at 12) |
| board_conv_x_i32_s3 | nextpnr.log | 12166 (29%) | 2327 (5%) | 9 (14%) | 21.25 MHz (PASS at 12) |

## How it was built

```bash
python3 hw/flow/mynet_narrow.py export 8 output/trained/mynet_trained.pth output/conv_x/01_tosa.mlir   # container
FUSE=1 CONV=explicit OUTFMT=int bash hw/flow/flow_container.sh conv_x                                  # container
IDX32=1 bash hw/flow/bambu_variant.sh conv_x i32                                                       # container
SEED=1 FORCE_BRAM=1 FREQ=10 TOP=top_n8 EXTRA_V=$(pwd)/hw/flow/top_n8.v KDIR=output/conv_x/var_i32 TAG=conv_x_i32_n8 bash hw/flow/build_board.sh   # WSL
SEED=$s KDIR=output/conv_x/var_i32 TAG=conv_x_i32_s$s bash hw/flow/build_board.sh noflash             # WSL, s = 1 2 3
~/thesis-venv/bin/python3 hw/flow/one_digit.py --port $PORT --bits 8 --index $i                       # i = 0..19
```

Source folders on the build machine: `output/conv_x/var_i32` (Bambu), `output/conv_x` (MLIR), `output/board_conv_x_i32_n8`, `output/board_conv_x_i32_s1`, `output/board_conv_x_i32_s2`, `output/board_conv_x_i32_s3` (board).
Shared flow scripts: `../../flow/` `explicit_conv.py`, `count_iters.py`, `top_n8.v`.
