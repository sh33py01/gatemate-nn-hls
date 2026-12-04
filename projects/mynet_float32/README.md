# MyNet, float32 (SODA flow, soft-float)

2-class MyNet (conv 5x5/2 -> 256-8-4-2), MNIST 0-4 vs 5-9, trained in PyTorch and exported to TOSA; float32 arithmetic implemented by Bambu soft-float units.

## How it was built

```bash
python3 hw/train_mynet.py --epochs 10
bash hw/flow_container.sh trained output/trained/mynet_trained.pth          # container
bash hw/flow_board.sh trained output/trained/mynet_trained.pth              # WSL
```

## Bambu runs (read from the logs)

| Run | Source folder | Cycles (simulation) | Simulated output | Multipliers (Bambu unit name: in x in -> out) |
|---|---|---|---|---|
| flow | `output/trained/sim` | 62976 | 0.52893281 0.471067131 | 2 x 16x16->16 unsigned, 2 x 32x32->32 unsigned, 1 x 64x64->64 unsigned |

## Board builds (GateMate CCGM1A1, Yosys + nextpnr-himbaechel)

Max frequency is the last value nextpnr reports (after routing); "[pre-routing only]" marks a run that stopped earlier.

| Build | Bambu run | nextpnr log | LUT (CPE_LT) | FF | RAM_HALF | Max frequency |
|---|---|---|---|---|---|---|
| `board_trained` | flow | nextpnr.log | 26573 (64%) | 9979 (24%) | 20 (31%) | 16.19 MHz (PASS at 12.00) |
| `board_trained` | flow | nextpnr_100.log | 26573 (64%) | 9979 (24%) | 20 (31%) | 16.19 MHz (FAIL at 100.00) |

## Folders

01_model = Python and weights, 02_mlir = MLIR/LLVM stages, 03_hls = Bambu input and logs, 04_verilog = generated Verilog + .mem, 05_board = board builds, variants/<tag> = Bambu re-runs, scripts = shell/Verilog helpers used for this design.
