# 06 — MyNet, 8 bit, convolution as 25 shifted slices (synthesis did not finish)

First 8-bit attempt (MYNET_CONV=slices). torch-mlir integer conv/matmul use a 64-bit accumulator, so the convolution was written by hand as 25 slices, i.e. 25 separate loops. Unconstrained, Bambu built ~420 multipliers (archive/bambu_only/mynet_int8_slices_unconstrained); with MULT=2 ADD=4 (this folder) the multipliers are limited but ~2,800 32-bit adders remain, and Yosys did not finish.

| | |
|---|---|
| Data types | int8, int16 products |
| Convolution / layers | 25 shifted slices + multiply |
| Bambu settings | IDX32=1 MULT=2 ADD=4 |
| Accuracy (Python evaluation of the test set) | 94.53% |
| Board | not built: Yosys did not finish (stopped after ~30 min) |

## Results read from the logs

| Cycles (Bambu simulation) | Simulated output | Multiplier instances (s = signed, u = unsigned) |
|---|---|---|
| 32,138 | 634 103 | 2x 16x16 u, 2x 8x8 u, 2x 8x8 s |

## How it was built

```bash
MYNET_CONV=slices python3 hw/flow/mynet_narrow.py export 8 output/trained/mynet_trained.pth output/mynet_n8/01_tosa.mlir
OUTFMT=int NOUT=2 bash hw/flow/flow_container.sh mynet_n8 && IDX32=1 MULT=2 ADD=4 bash hw/flow/bambu_variant.sh mynet_n8 i32_m2_a4
KDIR=output/mynet_n8/var_i32_m2_a4 TAG=n8_m2a4 bash hw/flow/build_board.sh noflash
```

Source folders on the build machine: `output/mynet_n8/var_i32_m2_a4` (Bambu), `output/mynet_n8` (MLIR), `output/board_n8_m2a4` (board).
Shared flow scripts: `../../flow/` .
