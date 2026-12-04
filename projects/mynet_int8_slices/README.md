# MyNet, 8 bit with the convolution as 25 shifted slices (too large)

Earlier 8-bit formulation (MYNET_CONV=slices): 25 separate loops, which Bambu does not share (~420 multipliers, ~2,800 adders); Yosys did not finish. Kept to document why the gather form is used.

## How it was built

```bash
MYNET_CONV=slices python3 hw/mynet_narrow.py export 8 output/trained/mynet_trained.pth output/mynet_n8/01_tosa.mlir
OUTFMT=int NOUT=2 bash hw/flow_container.sh mynet_n8
```

## Bambu runs (read from the logs)

| Run | Source folder | Cycles (simulation) | Simulated output | Multipliers (Bambu unit name: in x in -> out) |
|---|---|---|---|---|
| flow | `output/mynet_n8/sim` | 29271 | 634 103 | 422 x 16x16->16 unsigned, 10 x 8x8->8 unsigned, 5 x 8x8->8 signed |
| i32_m2_a4 | `output/mynet_n8/var_i32_m2_a4` | 32138 | 634 103 | 2 x 16x16->16 unsigned, 2 x 8x8->8 signed, 2 x 8x8->8 unsigned |

## Folders

01_model = Python and weights, 02_mlir = MLIR/LLVM stages, 03_hls = Bambu input and logs, 04_verilog = generated Verilog + .mem, 05_board = board builds, variants/<tag> = Bambu re-runs, scripts = shell/Verilog helpers used for this design.
