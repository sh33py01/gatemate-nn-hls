# 09 — MyNet, 10 bit (does not fit)

Weights <10,1>, activations <10,6>. Input/activations int16; weights int32 because torch-mlir cannot import int16 constant tensors; 10x10-bit products need 32-bit multipliers.

| | |
|---|---|
| Data types | int16 data, int32 weights/products |
| Convolution / layers | gather (2 index_select) + multiply-sum |
| Bambu settings | IDX32=1 MULT=2 ADD=4 |
| Accuracy (Python evaluation of the test set) | 95.23% |
| Board | does not fit (68 of 64 RAM_HALF) |

## Results read from the logs

| Cycles (Bambu simulation) | Simulated output | Multiplier instances (s = signed, u = unsigned) |
|---|---|---|
| 87,286 | 7486 3121 | 2x 16x16 s, 2x 32x32 u |

| Board build | nextpnr log | LUT (CPE_LT) | FF | RAM_HALF | Max frequency (after routing) |
|---|---|---|---|---|---|
| board_n10g | nextpnr.log | 24532 (59%) | 6217 (15%) | 68 (106%) | does not fit |

## How it was built

```bash
python3 hw/flow/mynet_narrow.py export 10 output/trained/mynet_trained.pth output/mynet_n10g/01_tosa.mlir  # container
OUTFMT=int NOUT=2 bash hw/flow/flow_container.sh mynet_n10g && IDX32=1 MULT=2 ADD=4 bash hw/flow/bambu_variant.sh mynet_n10g i32_m2_a4
FREQ=10 KDIR=output/mynet_n10g/var_i32_m2_a4 TAG=n10g bash hw/flow/build_board.sh noflash          # WSL
```

Source folders on the build machine: `output/mynet_n10g/var_i32_m2_a4` (Bambu), `output/mynet_n10g` (MLIR), `output/board_n10g` (board).
Shared flow scripts: `../../../flow/` .
