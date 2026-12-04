# MyNet, integer <16,6> stored as int32 (no float)

Same trained MyNet quantized after training to ap_fixed<16,6> values (x 2^10, truncated) and rewritten with int32 tensors only; exported to linalg (torch-mlir TOSA does not support integer conv/ReLU/div). Variants: Bambu presets, 32-bit index arithmetic, multiplier limits.

## How it was built

```bash
python3 hw/mynet_int.py export output/trained/mynet_trained.pth output/mynet_int/01_tosa.mlir   # container
OUTFMT=int NOUT=2 bash hw/flow_container.sh mynet_int                                          # container
IDX32=1 MULT=1 bash hw/bambu_variant.sh mynet_int i32_m1   (and other variants)               # container
KDIR=output/mynet_int/<run> TAG=<tag> bash hw/build_board.sh                                   # WSL
```

## Bambu runs (read from the logs)

| Run | Source folder | Cycles (simulation) | Simulated output | Multipliers (Bambu unit name: in x in -> out) |
|---|---|---|---|---|
| flow | `output/mynet_int/sim` | 31743 | 1180787 692837 | 23 x 32x32->32 unsigned, 3 x 32x32->32 signed |
| base | `output/mynet_int/var_base` | 31743 | 1180787 692837 | 23 x 32x32->32 unsigned, 3 x 32x32->32 signed |
| i32 | `output/mynet_int/var_i32` | 31695 | 1180787 692837 | 24 x 32x32->32 unsigned, 2 x 32x32->32 signed |
| i32_m1 | `output/mynet_int/var_i32_m1` | 33743 | 1180787 692837 | 24 x 32x32->32 unsigned, 1 x 32x32->32 signed |
| i32_m1_area | `output/mynet_int/var_i32_m1_area` | 56542 | 1180787 692837 | 1 x 32x32->32 signed |
| i32_m1_c10 | `output/mynet_int/var_i32_m1_c10` | 30908 | 1180787 692837 | 23 x 32x32->32 unsigned, 1 x 32x32->32 signed |
| i32_m1_perf | `output/mynet_int/var_i32_m1_perf` | 20878 | 1180787 692837 | 26 x 32x32->32 unsigned, 1 x 32x32->32 signed |

## Board builds (GateMate CCGM1A1, Yosys + nextpnr-himbaechel)

Max frequency is the last value nextpnr reports (after routing); "[pre-routing only]" marks a run that stopped earlier.

| Build | Bambu run | nextpnr log | LUT (CPE_LT) | FF | RAM_HALF | Max frequency |
|---|---|---|---|---|---|---|
| `board_mynet_int` | flow | nextpnr.log | 26725 (65%) | 4249 (10%) | 28 (43%) | 16.64 MHz (PASS at 12.00) |
| `board_mynet_int_i32_m1` | i32_m1 | nextpnr.log | 27331 (66%) | 5737 (14%) | 28 (43%) | 15.61 MHz (PASS at 12.00) |
| `board_mynet_int_area` | i32_m1_area | nextpnr.log | 10577 (25%) | 3561 (8%) | 17 (26%) | 19.79 MHz (PASS at 12.00) |
| `board_mynet_int_area_pll` | i32_m1_area | nextpnr.log | 10515 (25%) | 3577 (8%) | 17 (26%) | 15.03 MHz (FAIL at 18.00) |
| `board_mynet_int_area_pll14` | i32_m1_area | nextpnr.log | 10498 (25%) | 3577 (8%) | 17 (26%) | 16.77 MHz (PASS at 14.00) |
| `board_mynet_int_perf` | i32_m1_perf | nextpnr.log | 33393 (81%) | 9284 (22%) | 30 (46%) | error: Unable to find legal placement for cell '$auto$ff.cc:337:slice$102366' of type 'CPE_FF' af |

## Folders

01_model = Python and weights, 02_mlir = MLIR/LLVM stages, 03_hls = Bambu input and logs, 04_verilog = generated Verilog + .mem, 05_board = board builds, variants/<tag> = Bambu re-runs, scripts = shell/Verilog helpers used for this design.
