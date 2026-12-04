# Jet tagger, float32 (SODA flow)

hls4ml jet-tagging network (16-64-32-32-5) trained in PyTorch, through the same SODA flow as MyNet.

## How it was built

```bash
MODEL=jet NOUT=5 bash hw/flow_container.sh jetf output/jet/jet_model.pth     # container
KDIR=output/jetf/sim TOP=top_jetf TAG=jetf bash hw/build_board.sh             # WSL
```

## Bambu runs (read from the logs)

| Run | Source folder | Cycles (simulation) | Simulated output | Multipliers (Bambu unit name: in x in -> out) |
|---|---|---|---|---|
| flow | `output/jetf/sim` | 38493 | 1.29616654 0.784758985 -1.35411787 -2.73965645 -1.63527608 | 1 x 32x32->32 unsigned |

## Board builds (GateMate CCGM1A1, Yosys + nextpnr-himbaechel)

Max frequency is the last value nextpnr reports (after routing); "[pre-routing only]" marks a run that stopped earlier.

| Build | Bambu run | nextpnr log | LUT (CPE_LT) | FF | RAM_HALF | Max frequency |
|---|---|---|---|---|---|---|
| `board_jetf` | flow | nextpnr.log | 16094 (39%) | 5344 (13%) | 25 (39%) | 22.20 MHz (PASS at 12.00) |
| `board_jetf` | flow | nextpnr_100.log | 16094 (39%) | 5344 (13%) | 25 (39%) | 22.20 MHz (FAIL at 100.00) |

## Folders

01_model = Python and weights, 02_mlir = MLIR/LLVM stages, 03_hls = Bambu input and logs, 04_verilog = generated Verilog + .mem, 05_board = board builds, variants/<tag> = Bambu re-runs, scripts = shell/Verilog helpers used for this design.
