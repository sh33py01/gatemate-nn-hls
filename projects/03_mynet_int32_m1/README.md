# 03 — MyNet int32, 32-bit index arithmetic, 1 signed multiplier

Same MLIR as mynet_int32; LLVM lowered with 32-bit index arithmetic and Bambu limited to one signed multiplier (mult_expr_FU). The unsigned multipliers (ui_mult_expr_FU) were not limited in this run.

| | |
|---|---|
| Data types | int32 (values <16,6>) |
| Convolution / layers | torch conv2d / matmul |
| Bambu settings | IDX32=1 MULT=1 (BALANCED, 5 ns) |
| Accuracy (Python evaluation of the test set) | 95.27% |
| Board | bitstream built; board test not recorded |

## Results read from the logs

| Cycles (Bambu simulation) | Simulated output | Multiplier instances (s = signed, u = unsigned) |
|---|---|---|
| 33,743 | 1180787 692837 | 24x 32x32 u, 1x 32x32 s |

| Board build | nextpnr log | LUT (CPE_LT) | FF | RAM_HALF | Max frequency (after routing) |
|---|---|---|---|---|---|
| board_mynet_int_i32_m1 | nextpnr.log | 27331 (66%) | 5737 (14%) | 28 (43%) | 15.61 MHz (PASS at 12) |

## How it was built

```bash
IDX32=1 MULT=1 bash hw/flow/bambu_variant.sh mynet_int i32_m1                                   # container
KDIR=output/mynet_int/var_i32_m1 TAG=mynet_int_i32_m1 bash hw/flow/build_board.sh                # WSL
```

Source folders on the build machine: `output/mynet_int/var_i32_m1` (Bambu), `output/mynet_int` (MLIR), `output/board_mynet_int_i32_m1` (board).
Shared flow scripts: `../../flow/` .
