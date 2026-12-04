# 02 — MyNet, integer <16,6> in int32 (no float)

Same trained weights quantized after training to ap_fixed<16,6> (x 2^10, truncated); only int32 tensor operations, so no float reaches Bambu. Exported to linalg (torch-mlir TOSA rejects integer conv/ReLU/div).

| | |
|---|---|
| Data types | int32 (values <16,6>) |
| Convolution / layers | torch conv2d / matmul |
| Bambu settings | flow default (nangate45, 5 ns) |
| Accuracy (Python evaluation of the test set) | 95.27% |
| Board | bit-exact on the board |

## Results read from the logs

| Cycles (Bambu simulation) | Simulated output | Multiplier instances (s = signed, u = unsigned) |
|---|---|---|
| 31,743 | 1180787 692837 | 23x 32x32 u, 3x 32x32 s |

| Board build | nextpnr log | LUT (CPE_LT) | FF | RAM_HALF | Max frequency (after routing) |
|---|---|---|---|---|---|
| board_mynet_int | nextpnr.log | 26725 (65%) | 4249 (10%) | 28 (43%) | 16.64 MHz (PASS at 12) |

## How it was built

```bash
python3 hw/flow/mynet_int.py export output/trained/mynet_trained.pth output/mynet_int/01_tosa.mlir  # container
OUTFMT=int NOUT=2 bash hw/flow/flow_container.sh mynet_int                                       # container
KDIR=output/mynet_int/sim TAG=mynet_int bash hw/flow/build_board.sh                              # WSL
```

Source folders on the build machine: `output/mynet_int/sim` (Bambu), `output/mynet_int` (MLIR), `output/board_mynet_int` (board).
Shared flow scripts: `../../flow/` .
