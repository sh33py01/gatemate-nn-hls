# 11 — MyNet, 8 bit, first-version gather code without MULT/ADD limits

The first-version code (archive/first_version/07_mynet_int8) without MULT=2 ADD=4: 68,600 cycles (the structure is unchanged) but median 18.45 MHz instead of 10.84, with no Bambu unit on the critical path. output/fresh_n8g is the fresh-clone export of 10 Dec 2026, identical to output/mynet_n8g.

| | |
|---|---|
| Data types | int8, int16 products |
| Convolution / layers | gather (2 index_select) + multiply-sum (first-version code) |
| Bambu settings | IDX32=1 (no MULT/ADD limits) |
| Accuracy (Python evaluation of the test set) | 94.53% |
| Board | resource builds only (not flashed) |

## Results read from the logs

| Cycles (Bambu simulation) | Simulated output | Multiplier instances (s = signed, u = unsigned) |
|---|---|---|
| 68,600 | 634 103 | 27x 16x16 u, 1x 32x32 u, 10x 8x8 u, 5x 8x8 s |

| Board build | nextpnr log | LUT (CPE_LT) | FF | RAM_HALF | Max frequency (after routing) |
|---|---|---|---|---|---|
| board_old_n8_i32_s1 | nextpnr.log | 23404 (57%) | 5032 (12%) | 46 (71%) | 18.03 MHz (PASS at 12) |
| board_old_n8_i32_s2 | nextpnr.log | 23404 (57%) | 5032 (12%) | 46 (71%) | 18.45 MHz (PASS at 12) |
| board_old_n8_i32_s3 | nextpnr.log | 23404 (57%) | 5032 (12%) | 46 (71%) | 19.01 MHz (PASS at 12) |

## How it was built

```bash
IDX32=1 bash hw/flow/bambu_variant.sh fresh_n8g i32                                                   # container
SEED=$s KDIR=output/fresh_n8g/var_i32 TAG=old_n8_i32_s$s bash hw/flow/build_board.sh noflash          # WSL, s = 1 2 3
```

Source folders on the build machine: `output/fresh_n8g/var_i32` (Bambu), `output/fresh_n8g` (MLIR), `output/board_old_n8_i32_s1`, `output/board_old_n8_i32_s2`, `output/board_old_n8_i32_s3` (board).
Shared flow scripts: `../../flow/` .
