# 09 — MyNet, 10 bit, explicit convolution

The 10-bit MyNet with the same structure, flow and Bambu settings as 07 and 08. Fits now (15 of 64 RAM_HALF).

| | |
|---|---|
| Data types | int16 data, int32 weights/products |
| Convolution / layers | explicit convolution (one loop) + fused layers |
| Bambu settings | IDX32=1 FUSE=1 CONV=explicit (no MULT/ADD limits) |
| Accuracy (Python evaluation of the test set) | 95.23% |
| Board | resource builds only (not flashed); simulated output = first-version 09 |

## Results read from the logs

| Cycles (Bambu simulation) | Simulated output | Multiplier instances (s = signed, u = unsigned) |
|---|---|---|
| 12,572 | 7486 3121 | 12x 16x16 u, 23x 32x32 u |

| Board build | nextpnr log | LUT (CPE_LT) | FF | RAM_HALF | Max frequency (after routing) |
|---|---|---|---|---|---|
| board_conv_n10g_i32_s1 | nextpnr.log | 22097 (53%) | 3049 (7%) | 15 (23%) | 16.40 MHz (PASS at 12) |
| board_conv_n10g_i32_s2 | nextpnr.log | 22097 (53%) | 3049 (7%) | 15 (23%) | 18.58 MHz (PASS at 12) |
| board_conv_n10g_i32_s3 | nextpnr.log | 22097 (53%) | 3049 (7%) | 15 (23%) | 17.51 MHz (PASS at 12) |

## How it was built

```bash
python3 hw/flow/mynet_narrow.py export 10 output/trained/mynet_trained.pth output/conv_n10g/01_tosa.mlir   # container
FUSE=1 CONV=explicit OUTFMT=int bash hw/flow/flow_container.sh conv_n10g && IDX32=1 bash hw/flow/bambu_variant.sh conv_n10g i32
SEED=$s KDIR=output/conv_n10g/var_i32 TAG=conv_n10g_i32_s$s bash hw/flow/build_board.sh noflash      # WSL, s = 1 2 3
```

Source folders on the build machine: `output/conv_n10g/var_i32` (Bambu), `output/conv_n10g` (MLIR), `output/board_conv_n10g_i32_s1`, `output/board_conv_n10g_i32_s2`, `output/board_conv_n10g_i32_s3` (board).
Shared flow scripts: `../../flow/` `explicit_conv.py`.
