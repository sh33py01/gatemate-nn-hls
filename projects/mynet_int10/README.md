# MyNet, 10 bit (int16 data, int32 weights and products, gather convolution)

Weights <10,1>, activations <10,6>. Input/activations int16; weights kept in int32 because torch-mlir cannot import int16 constant tensors; 10x10-bit products need 32-bit multipliers.

## How it was built

```bash
python3 hw/mynet_narrow.py export 10 output/trained/mynet_trained.pth output/mynet_n10g/01_tosa.mlir  # container
OUTFMT=int NOUT=2 bash hw/flow_container.sh mynet_n10g && IDX32=1 MULT=2 ADD=4 bash hw/bambu_variant.sh mynet_n10g i32_m2_a4
FREQ=10 KDIR=output/mynet_n10g/var_i32_m2_a4 TAG=n10g bash hw/build_board.sh noflash          # WSL
```

## Bambu runs (read from the logs)

| Run | Source folder | Cycles (simulation) | Simulated output | Multipliers (Bambu unit name: in x in -> out) |
|---|---|---|---|---|
| flow | `output/mynet_n10g/sim` | 87963 | 7486 3121 | 29 x 16x16->16 signed, 8 x 32x32->32 unsigned |
| i32_m2_a4 | `output/mynet_n10g/var_i32_m2_a4` | 87286 | 7486 3121 | 2 x 16x16->16 signed, 2 x 32x32->32 unsigned |

## Board builds (GateMate CCGM1A1, Yosys + nextpnr-himbaechel)

Max frequency is the last value nextpnr reports (after routing); "[pre-routing only]" marks a run that stopped earlier.

| Build | Bambu run | nextpnr log | LUT (CPE_LT) | FF | RAM_HALF | Max frequency |
|---|---|---|---|---|---|---|
| `board_n10g` | i32_m2_a4 | nextpnr.log | 24532 (59%) | 6217 (15%) | 68 (106%) | does not fit (placement failed) |

## Folders

01_model = Python and weights, 02_mlir = MLIR/LLVM stages, 03_hls = Bambu input and logs, 04_verilog = generated Verilog + .mem, 05_board = board builds, variants/<tag> = Bambu re-runs, scripts = shell/Verilog helpers used for this design.
