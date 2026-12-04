# MyNet, int32 with the gather convolution (control experiment)

Exactly the arithmetic of mynet_int32 (identical outputs on all 10,000 test images) but written with the same gather convolution as mynet_int8: int32 vs int8 isolates the data width from the code structure.

## How it was built

```bash
python3 hw/mynet_narrow.py export 32 output/trained/mynet_trained.pth output/mynet_n32g/01_tosa.mlir  # container
OUTFMT=int NOUT=2 bash hw/flow_container.sh mynet_n32g && IDX32=1 MULT=2 ADD=4 bash hw/bambu_variant.sh mynet_n32g i32_m2_a4
FREQ=10 KDIR=output/mynet_n32g/var_i32_m2_a4 TAG=n32g bash hw/build_board.sh noflash          # WSL
```

## Bambu runs (read from the logs)

| Run | Source folder | Cycles (simulation) | Simulated output | Multipliers (Bambu unit name: in x in -> out) |
|---|---|---|---|---|
| flow | `output/mynet_n32g/sim` | 86908 | 1180787 692837 | 32 x 16x16->16 signed, 8 x 32x32->32 unsigned |
| i32_m2_a4 | `output/mynet_n32g/var_i32_m2_a4` | 86231 | 1180787 692837 | 2 x 16x16->16 signed, 2 x 32x32->32 unsigned |

## Board builds (GateMate CCGM1A1, Yosys + nextpnr-himbaechel)

Max frequency is the last value nextpnr reports (after routing); "[pre-routing only]" marks a run that stopped earlier.

| Build | Bambu run | nextpnr log | LUT (CPE_LT) | FF | RAM_HALF | Max frequency |
|---|---|---|---|---|---|---|
| `board_n32g` | i32_m2_a4 | nextpnr.log | 24547 (59%) | 6165 (15%) | 65 (101%) | does not fit (placement failed) |

## Folders

01_model = Python and weights, 02_mlir = MLIR/LLVM stages, 03_hls = Bambu input and logs, 04_verilog = generated Verilog + .mem, 05_board = board builds, variants/<tag> = Bambu re-runs, scripts = shell/Verilog helpers used for this design.
