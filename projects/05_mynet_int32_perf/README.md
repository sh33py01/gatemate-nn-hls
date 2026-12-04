# 05 — MyNet int32, Bambu PERFORMANCE preset (does not fit)

Bambu PERFORMANCE preset: fewest cycles, but 81% of the LUTs and no legal placement.

| | |
|---|---|
| Data types | int32 (values <16,6>) |
| Convolution / layers | torch conv2d / matmul |
| Bambu settings | IDX32=1 MULT=1 SETUP=BAMBU-PERFORMANCE-MP |
| Accuracy (Python evaluation of the test set) | 95.27% |
| Board | does not fit (placement failed) |

## Results read from the logs

| Cycles (Bambu simulation) | Simulated output | Multiplier instances (s = signed, u = unsigned) |
|---|---|---|
| 20,878 | 1180787 692837 | 26x 32x32 u, 1x 32x32 s |

| Board build | nextpnr log | LUT (CPE_LT) | FF | RAM_HALF | Max frequency (after routing) |
|---|---|---|---|---|---|
| board_mynet_int_perf | nextpnr.log | 33393 (81%) | 9284 (22%) | 30 (46%) | does not fit |

## How it was built

```bash
IDX32=1 MULT=1 SETUP=BAMBU-PERFORMANCE-MP bash hw/flow/bambu_variant.sh mynet_int i32_m1_perf  # container
KDIR=output/mynet_int/var_i32_m1_perf TAG=mynet_int_perf bash hw/flow/build_board.sh noflash      # WSL
```

Source folders on the build machine: `output/mynet_int/var_i32_m1_perf` (Bambu), `output/mynet_int` (MLIR), `output/board_mynet_int_perf` (board).
Shared flow scripts: `../../flow/` .
