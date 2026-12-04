# 01 — MyNet, float32 (SODA flow, Bambu soft-float)

Starting point: the trained 2-class MyNet (conv 5x5/2 -> 256-8-4-2, MNIST 0-4 vs 5-9) in float32. nextpnr_100.log is the 100 MHz timing test (FAIL, same 16.2 MHz).

| | |
|---|---|
| Data types | float32 |
| Convolution / layers | torch conv2d / linear |
| Bambu settings | flow default (nangate45, 5 ns) |
| Accuracy (Python evaluation of the test set) | 95.31% |
| Board | board: 95.0% on 500 test images = PyTorch, 500/500 same class (board_results.csv) |

## Results read from the logs

| Cycles (Bambu simulation) | Simulated output | Multiplier instances (s = signed, u = unsigned) |
|---|---|---|
| 62,976 | 0.52893281 0.471067131 | 2x 16x16 u, 2x 32x32 u, 1x 64x64 u |

| Board build | nextpnr log | LUT (CPE_LT) | FF | RAM_HALF | Max frequency (after routing) |
|---|---|---|---|---|---|
| board_trained | nextpnr.log | 26573 (64%) | 9979 (24%) | 20 (31%) | 16.19 MHz (PASS at 12) |
| board_trained | nextpnr_100.log | 26573 (64%) | 9979 (24%) | 20 (31%) | 16.19 MHz (FAIL at 100) |

## How it was built

```bash
python3 hw/flow/train_mynet.py --epochs 10
bash hw/flow/flow_container.sh trained output/trained/mynet_trained.pth     # container
bash hw/flow/flow_board.sh trained output/trained/mynet_trained.pth         # WSL
```

Source folders on the build machine: `output/trained/sim` (Bambu), `output/trained` (MLIR), `output/board_trained` (board).
Shared flow scripts: `../../flow/` .
