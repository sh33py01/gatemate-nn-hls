# 08 — MyNet, int32, explicit convolution (control for 07)

The 32-bit arithmetic of mynet_int32_gather with the same structure, flow and Bambu settings as 07, so 07 and 08 differ only in the data width. Fits now (15 of 64 RAM_HALF).

| | |
|---|---|
| Data types | int32 (values <16,6>) |
| Convolution / layers | explicit convolution (one loop) + fused layers |
| Bambu settings | IDX32=1 FUSE=1 CONV=explicit (no MULT/ADD limits) |
| Accuracy (Python evaluation of the test set) | 95.27% |
| Board | resource builds only (not flashed); simulated output = first-version 08 |

## Results read from the logs

| Cycles (Bambu simulation) | Simulated output | Multiplier instances (s = signed, u = unsigned) |
|---|---|---|
| 12,573 | 1180787 692837 | 15x 16x16 u, 23x 32x32 u |

| Board build | nextpnr log | LUT (CPE_LT) | FF | RAM_HALF | Max frequency (after routing) |
|---|---|---|---|---|---|
| board_conv_n32g_i32_s1 | nextpnr.log | 25966 (63%) | 3459 (8%) | 15 (23%) | 17.55 MHz (PASS at 12) |
| board_conv_n32g_i32_s2 | nextpnr.log | 25966 (63%) | 3459 (8%) | 15 (23%) | 18.26 MHz (PASS at 12) |
| board_conv_n32g_i32_s3 | nextpnr.log | 25966 (63%) | 3459 (8%) | 15 (23%) | 18.98 MHz (PASS at 12) |

## How it was built

```bash
python3 hw/flow/mynet_narrow.py export 32 output/trained/mynet_trained.pth output/conv_n32g/01_tosa.mlir   # container
FUSE=1 CONV=explicit OUTFMT=int bash hw/flow/flow_container.sh conv_n32g && IDX32=1 bash hw/flow/bambu_variant.sh conv_n32g i32
SEED=$s KDIR=output/conv_n32g/var_i32 TAG=conv_n32g_i32_s$s bash hw/flow/build_board.sh noflash      # WSL, s = 1 2 3
```

Source folders on the build machine: `output/conv_n32g/var_i32` (Bambu), `output/conv_n32g` (MLIR), `output/board_conv_n32g_i32_s1`, `output/board_conv_n32g_i32_s2`, `output/board_conv_n32g_i32_s3` (board).
Shared flow scripts: `../../flow/` `explicit_conv.py`.
