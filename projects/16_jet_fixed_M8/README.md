# 16 — Jet tagger, fixed point ap_fixed<16,6>, 8 multipliers (hls4ml -> C -> Bambu)

Third path: the hls4ml-quantized model translated to integer C (bit-exact with hls4ml emulation); the C file is the Bambu input. 8 multiplier(s) via a Bambu tech_constraints file (hls4ml reuse factor 1024/8).

| | |
|---|---|
| Data types | ap_fixed<16,6> |
| Convolution / layers | integer C, 8 multiply per loop iteration |
| Bambu settings | tech_constraints 8 multipliers |
| Accuracy (Python evaluation of the test set) | 77.04% (20,000 jets, hls4ml emulation) |
| Board | bitstream built; board test not recorded |

## Results read from the logs

| Cycles (Bambu simulation) | Simulated output | Multiplier instances (s = signed, u = unsigned) |
|---|---|---|
| 2,949 | - | 8x 16x16 s |

| Board build | nextpnr log | LUT (CPE_LT) | FF | RAM_HALF | Max frequency (after routing) |
|---|---|---|---|---|---|
| board_jet_rf_M8 | nextpnr.log | 11331 (27%) | 3596 (8%) | 20 (31%) | 16.49 MHz (PASS at 12) |

## How it was built

```bash
python3 hw/flow/hls4ml_jet.py --no-softmax
python3 hw/flow/prep_hls4ml_for_bambu.py output/jet/hls4ml_prj output/jet/bambu_src --emu output/jet/hls4ml_prj_emulation.npz --n-tb 50
python3 hw/flow/gen_int_c.py output/jet/hls4ml_prj output/jet/rf_M8 --mult 8 --tb-from output/jet/bambu_src
bash hw/flow/run_bambu_int.sh output/jet/rf_M8                                   # container
PREFIX=rf bash hw/flow/flow_board_jet.sh 8                                          # WSL
```

Source folders on the build machine: `output/jet/rf_M8/bambu` (Bambu), `output/jet/rf_M8` (MLIR), `output/board_jet_rf_M8` (board).
Shared flow scripts: `../../flow/` `run_bambu_int.sh`, `flow_board_jet.sh`, `jet_shim.v`, `top_jet.v`.
