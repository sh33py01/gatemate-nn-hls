# Jet tagger, fixed point ap_fixed<16,6> with M multipliers (hls4ml model -> integer C -> Bambu)

The hls4ml-quantized model is translated to integer C (bit-exact with hls4ml emulation); the C file is the HLS input of Bambu. M = number of multipliers (hls4ml reuse factor of fc1 = 1024/M).

## How it was built

```bash
python3 hw/hls4ml_jet.py --no-softmax
python3 hw/prep_hls4ml_for_bambu.py output/jet/hls4ml_prj output/jet/bambu_src --emu output/jet/hls4ml_prj_emulation.npz --n-tb 50
python3 hw/gen_int_c.py output/jet/hls4ml_prj output/jet/rf_M$M --mult $M --tb-from output/jet/bambu_src
bash hw/run_bambu_int.sh output/jet/rf_M$M                     # container
PREFIX=rf bash hw/flow_board_jet.sh $M noflash                 # WSL
```

## Bambu runs (read from the logs)

| Run | Source folder | Cycles (simulation) | Simulated output | Multipliers (Bambu unit name: in x in -> out) |
|---|---|---|---|---|
| M = 1 | `output/jet/rf_M1/bambu` | 13045 | - | 1 x 16x16->16 signed |
| M = 2 | `output/jet/rf_M2/bambu` | 6789 | - | 2 x 16x16->16 signed |
| M = 4 | `output/jet/rf_M4/bambu` | 4597 | - | 4 x 16x16->16 signed |
| M = 8 | `output/jet/rf_M8/bambu` | 2949 | - | 8 x 16x16->16 signed |
| M = 16 | `output/jet/rf_M16/bambu` | 1676 | - | 16 x 16x16->16 signed |

## Board builds (GateMate CCGM1A1, Yosys + nextpnr-himbaechel)

Max frequency is the last value nextpnr reports (after routing); "[pre-routing only]" marks a run that stopped earlier.

| Build | Bambu run | nextpnr log | LUT (CPE_LT) | FF | RAM_HALF | Max frequency |
|---|---|---|---|---|---|---|
| `board_jet_rf_M1` | M = 1 | nextpnr.log | 4691 (11%) | 1400 (3%) | 12 (18%) | 31.80 MHz (PASS at 12.00) |
| `board_jet_rf_M1` | M = 1 | nextpnr_100.log | 4691 (11%) | 1400 (3%) | 12 (18%) | 31.80 MHz (FAIL at 100.00) |
| `board_jet_rf_M2` | M = 2 | nextpnr.log | 5715 (13%) | 1640 (4%) | 12 (18%) | 30.35 MHz (PASS at 12.00) |
| `board_jet_rf_M4` | M = 4 | nextpnr.log | 7144 (17%) | 1847 (4%) | 16 (25%) | 23.75 MHz (PASS at 12.00) |
| `board_jet_rf_M8` | M = 8 | nextpnr.log | 11331 (27%) | 3596 (8%) | 20 (31%) | 16.49 MHz (PASS at 12.00) |
| `board_jet_rf_M16` | M = 16 | nextpnr.log | 20581 (50%) | 6605 (16%) | 12 (18%) | 15.85 MHz (PASS at 12.00) |
| `board_jet_rf_M16` | M = 16 | nextpnr_100.log | 20581 (50%) | 6605 (16%) | 12 (18%) | 15.85 MHz (FAIL at 100.00) |

## Folders

01_model = Python and weights, 02_mlir = MLIR/LLVM stages, 03_hls = Bambu input and logs, 04_verilog = generated Verilog + .mem, 05_board = board builds, variants/<tag> = Bambu re-runs, scripts = shell/Verilog helpers used for this design.
