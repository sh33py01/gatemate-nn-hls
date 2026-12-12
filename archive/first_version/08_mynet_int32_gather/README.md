# 08 — MyNet, int32 with the gather convolution (control experiment, does not fit)

Exactly the arithmetic of mynet_int32 (identical outputs on all 10,000 images) written with the gather code of mynet_int8 and the same Bambu settings: comparing it with mynet_int8 isolates the effect of the data width.

| | |
|---|---|
| Data types | int32 (values <16,6>) |
| Convolution / layers | gather (2 index_select) + multiply-sum |
| Bambu settings | IDX32=1 MULT=2 ADD=4 |
| Accuracy (Python evaluation of the test set) | 95.27% |
| Board | does not fit (65 of 64 RAM_HALF) |

## Results read from the logs

| Cycles (Bambu simulation) | Simulated output | Multiplier instances (s = signed, u = unsigned) |
|---|---|---|
| 86,231 | 1180787 692837 | 2x 16x16 s, 2x 32x32 u |

| Board build | nextpnr log | LUT (CPE_LT) | FF | RAM_HALF | Max frequency (after routing) |
|---|---|---|---|---|---|
| board_n32g | nextpnr.log | 24547 (59%) | 6165 (15%) | 65 (101%) | does not fit |

## How it was built

```bash
python3 hw/flow/mynet_narrow.py export 32 output/trained/mynet_trained.pth output/mynet_n32g/01_tosa.mlir  # container
OUTFMT=int NOUT=2 bash hw/flow/flow_container.sh mynet_n32g && IDX32=1 MULT=2 ADD=4 bash hw/flow/bambu_variant.sh mynet_n32g i32_m2_a4
FREQ=10 KDIR=output/mynet_n32g/var_i32_m2_a4 TAG=n32g bash hw/flow/build_board.sh noflash          # WSL
```

Source folders on the build machine: `output/mynet_n32g/var_i32_m2_a4` (Bambu), `output/mynet_n32g` (MLIR), `output/board_n32g` (board).
Shared flow scripts: `../../../flow/` .
