# 12 — Jet tagger, float32 (SODA flow)

Second network: the hls4ml jet-tagging model (16-64-32-32-5) trained in PyTorch, through the same SODA flow.

| | |
|---|---|
| Data types | float32 |
| Convolution / layers | torch linear |
| Bambu settings | flow default (nangate45, 5 ns) |
| Accuracy (Python evaluation of the test set) | 77.01% (20,000 jets) |
| Board | board: 77.7% on 1,000 jets = PyTorch, 1000/1000 same class (board.csv) |

## Results read from the logs

| Cycles (Bambu simulation) | Simulated output | Multiplier instances (s = signed, u = unsigned) |
|---|---|---|
| 38,493 | 1.29616654 0.784758985 -1.35411787 -2.73965645 -1.63527608 | 1x 32x32 u |

| Board build | nextpnr log | LUT (CPE_LT) | FF | RAM_HALF | Max frequency (after routing) |
|---|---|---|---|---|---|
| board_jetf | nextpnr.log | 16094 (39%) | 5344 (13%) | 25 (39%) | 22.20 MHz (PASS at 12) |
| board_jetf | nextpnr_100.log | 16094 (39%) | 5344 (13%) | 25 (39%) | 22.20 MHz (FAIL at 100) |

## How it was built

```bash
python3 hw/flow/hls4ml_jet.py --no-softmax
MODEL=jet NOUT=5 bash hw/flow/flow_container.sh jetf output/jet/jet_model.pth                   # container
KDIR=output/jetf/sim TOP=top_jetf TAG=jetf bash hw/flow/build_board.sh                           # WSL
```

Source folders on the build machine: `output/jetf/sim` (Bambu), `output/jetf` (MLIR), `output/board_jetf` (board).
Shared flow scripts: `../../flow/` .
