# MyNet, 8 bit (int8 data, int16 products, gather convolution)

Weights <8,1>, activations <8,5>, stored as int8; products int16, sums int32. The convolution is written as two index_select (gather) + one multiply-sum so that the narrow types survive torch-mlir. Variants include phase A of the Bambu GateMate device (gatemate_c11 = device file with borrowed Zynq data, nangate_c10/c11 = same clock on nangate45).

## How it was built

```bash
python3 hw/mynet_narrow.py export 8 output/trained/mynet_trained.pth output/mynet_n8g/01_tosa.mlir  # container
OUTFMT=int NOUT=2 bash hw/flow_container.sh mynet_n8g                                              # container
IDX32=1 MULT=2 ADD=4 bash hw/bambu_variant.sh mynet_n8g i32_m2_a4                                  # container
IDX32=1 MULT=2 ADD=4 CLK=11 TARGET=$(pwd)/hw/gatemate_CCGM1A1.xml bash hw/bambu_variant.sh mynet_n8g gatemate_c11
FREQ=10 TOP=top_n8 EXTRA_V=$(pwd)/hw/top_n8.v KDIR=output/mynet_n8g/var_i32_m2_a4 TAG=n8g_board_fb bash hw/build_board.sh  # WSL
```

## Bambu runs (read from the logs)

| Run | Source folder | Cycles (simulation) | Simulated output | Multipliers (Bambu unit name: in x in -> out) |
|---|---|---|---|---|
| flow | `output/mynet_n8g/sim` | 71464 | 634 103 | 27 x 16x16->16 unsigned, 1 x 32x32->32 unsigned, 10 x 8x8->8 unsigned, 5 x 8x8->8 signed |
| gatemate_c10 | `output/mynet_n8g/var_gatemate_c10` | - | - | no Verilog |
| gatemate_c11 | `output/mynet_n8g/var_gatemate_c11` | 113167 | 634 103 | 2 x 16x16->16 unsigned, 2 x 8x8->8 unsigned, 1 x 8x8->8 signed |
| i32_m2_a4 | `output/mynet_n8g/var_i32_m2_a4` | 69500 | 634 103 | 2 x 16x16->16 unsigned, 1 x 32x32->32 unsigned, 2 x 8x8->8 signed, 2 x 8x8->8 unsigned |
| nangate_c10 | `output/mynet_n8g/var_nangate_c10` | 57707 | 634 103 | 2 x 16x16->16 unsigned, 1 x 32x32->32 unsigned, 4 x 8x8->8 signed, 2 x 8x8->8 unsigned |
| nangate_c11 | `output/mynet_n8g/var_nangate_c11` | 57706 | 634 103 | 2 x 16x16->16 unsigned, 1 x 32x32->32 unsigned, 4 x 8x8->8 signed, 2 x 8x8->8 unsigned |
| xilinx_c10 | `output/mynet_n8g/var_xilinx_c10` | - | - | no Verilog |

## Board builds (GateMate CCGM1A1, Yosys + nextpnr-himbaechel)

Max frequency is the last value nextpnr reports (after routing); "[pre-routing only]" marks a run that stopped earlier.

| Build | Bambu run | nextpnr log | LUT (CPE_LT) | FF | RAM_HALF | Max frequency |
|---|---|---|---|---|---|---|
| `board_n8g_gm11` | gatemate_c11 | nextpnr.log | 21950 (53%) | 6386 (15%) | 46 (71%) | 9.46 MHz (FAIL at 10.00) |
| `board_n8g_gm11` | gatemate_c11 | nextpnr_s1.log | - | - | - | no timing result (run stopped before routing) |
| `board_n8g_board` | i32_m2_a4 | nextpnr.log | 21147 (51%) | 5706 (13%) | 46 (71%) | 23.41 MHz (PASS at 10.00) [pre-routing only] |
| `board_n8g_board_fb` | i32_m2_a4 | nextpnr.log | 21147 (51%) | 5706 (13%) | 46 (71%) | 23.41 MHz (PASS at 10.00) [pre-routing only] |
| `board_n8g_board_fb` | i32_m2_a4 | nextpnr_s1.log | 21147 (51%) | 5706 (13%) | 46 (71%) | 11.52 MHz (PASS at 10.00) |
| `board_n8g_board_fb` | i32_m2_a4 | nextpnr_s2.log | 21147 (51%) | 5706 (13%) | 46 (71%) | 20.29 MHz (PASS at 10.00) [pre-routing only] |
| `board_n8g_board_fb` | i32_m2_a4 | nextpnr_s3.log | 21147 (51%) | 5706 (13%) | 46 (71%) | 23.27 MHz (PASS at 10.00) [pre-routing only] |
| `board_n8g_m2a4` | i32_m2_a4 | nextpnr.log | 21658 (52%) | 5712 (13%) | 46 (71%) | 11.20 MHz (FAIL at 12.00) |
| `board_n8g_nc11` | nangate_c11 | nextpnr.log | 21020 (51%) | 5430 (13%) | 46 (71%) | 5.56 MHz (FAIL at 10.00) |

## Folders

01_model = Python and weights, 02_mlir = MLIR/LLVM stages, 03_hls = Bambu input and logs, 04_verilog = generated Verilog + .mem, 05_board = board builds, variants/<tag> = Bambu re-runs, scripts = shell/Verilog helpers used for this design.
