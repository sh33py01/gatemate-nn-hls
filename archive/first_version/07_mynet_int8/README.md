# 07 — MyNet, 8 bit (int8 data, int16 products, gather convolution)

Weights <8,1>, activations <8,5>, stored as int8. The convolution is a gather (two index_select) followed by one multiply-sum, so it is a single loop again. board_n8g_board_fb = board version (top_n8, 1024-byte input, nextpnr seed 1); board_n8g_m2a4 = resource build with the default top (4096-byte input). Dec 2026: board_old_n8_m2a4_s1..s3 are resource builds of this design with nextpnr seeds 1-3 (from output/fresh_n8g/var_i32_m2_a4, Verilog identical apart from the generation header: date and paths). Corrected version: projects/07.

| | |
|---|---|
| Data types | int8, int16 products |
| Convolution / layers | gather (2 index_select) + multiply-sum |
| Bambu settings | IDX32=1 MULT=2 ADD=4 |
| Accuracy (Python evaluation of the test set) | 94.53% |
| Board | 20/20 images bit-exact on the board (69,500 cycles = 6.95 ms at 10 MHz) |

## Results read from the logs

| Cycles (Bambu simulation) | Simulated output | Multiplier instances (s = signed, u = unsigned) |
|---|---|---|
| 69,500 | 634 103 | 2x 16x16 u, 1x 32x32 u, 2x 8x8 u, 2x 8x8 s |

| Board build | nextpnr log | LUT (CPE_LT) | FF | RAM_HALF | Max frequency (after routing) |
|---|---|---|---|---|---|
| board_n8g_board_fb | nextpnr_s1.log | 21147 (51%) | 5706 (13%) | 46 (71%) | 11.52 MHz (PASS at 10) |
| board_n8g_m2a4 | nextpnr.log | 21658 (52%) | 5712 (13%) | 46 (71%) | 11.20 MHz (FAIL at 12) |
| board_old_n8_m2a4_s1 | nextpnr.log | 21658 (52%) | 5712 (13%) | 46 (71%) | 11.21 MHz (FAIL at 12) |
| board_old_n8_m2a4_s2 | nextpnr.log | 21658 (52%) | 5712 (13%) | 46 (71%) | 10.74 MHz (FAIL at 12) |
| board_old_n8_m2a4_s3 | nextpnr.log | 21658 (52%) | 5712 (13%) | 46 (71%) | 10.84 MHz (FAIL at 12) |

## How it was built

```bash
python3 hw/flow/mynet_narrow.py export 8 output/trained/mynet_trained.pth output/mynet_n8g/01_tosa.mlir  # container
OUTFMT=int NOUT=2 bash hw/flow/flow_container.sh mynet_n8g                                          # container
IDX32=1 MULT=2 ADD=4 bash hw/flow/bambu_variant.sh mynet_n8g i32_m2_a4                              # container
FORCE_BRAM=1 FREQ=10 TOP=top_n8 EXTRA_V=$(pwd)/hw/flow/top_n8.v KDIR=output/mynet_n8g/var_i32_m2_a4 TAG=n8g_board_fb bash hw/flow/build_board.sh
nextpnr-himbaechel ... --seed 1   (see 5_board/board_n8g_board_fb/nextpnr_s1.log)
python3 hw/flow/one_digit.py --port $PORT --bits 8 --index 0
```

Source folders on the build machine: `output/mynet_n8g/var_i32_m2_a4` (Bambu), `output/mynet_n8g` (MLIR), `output/board_n8g_board_fb`, `output/board_n8g_m2a4`, `output/board_old_n8_m2a4_s1`, `output/board_old_n8_m2a4_s2`, `output/board_old_n8_m2a4_s3` (board).
Shared flow scripts: `../../../flow/` `top_n8.v`.
