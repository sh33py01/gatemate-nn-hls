# MyNet 8-bit — correction of the first version (10 Dec 2026)

Supervisor's question (7 Dec 2026): why does the 8-bit MyNet (project 07) need so many clock cycles, and why is its
maximum frequency not higher?

Every number in this file is checked against its log by `hw/results/verify_results.sh` (102 checks; run it after
any change — it must report 0 failed). Logs are on the build machine under `tutorials/pytorch/output/`.

## Answers

1. **Cycles — code structure.** The 8-bit convolution was written as a gather (two index_select) followed by a multiply and
   a sum. Each PyTorch operation became its own loop with its own buffer: 42 loop nests, 36,153 iterations. Writing the
   convolution as one loop (input read by index, zero outside the image) leaves 12 loop nests and 9,028 iterations:
   **71,464 → 12,315 cycles** (flow settings); 69,500 → 12,315 against 07's Bambu settings. On the board (10 MHz):
   **6.95 ms → 1.23 ms**, 20/20 images bit-exact.
2. **Frequency — resource sharing.** 07 used `MULT=2 ADD=4` (at most 2 multipliers and 4 adders of each kind), a setting
   introduced for the 25-slice version (06) and carried over without testing. With it, the critical path runs through a
   shared unit in every routing run; without it, no Bambu unit is on the critical path. Same code, same 3 seeds:
   **old code 10.84 → 18.45 MHz, new code 11.98 → 21.62 MHz** (medians). The board runs at its 10 MHz oscillator (no PLL),
   so the frequency gain is headroom, not latency.

## Flow changes (branch conv-explicit)

| Commit | Change |
|---|---|
| cded494 | `flow_container.sh`: `FUSE=1` runs `linalg-fuse-elementwise-ops` on the tensor-level MLIR and re-bufferizes with the passes of `tosa_to_linalg.sh` (guard: the same passes on the unfused file must reproduce `02_linalg.mlir` byte for byte). `CONV=explicit` (needs FUSE=1) runs `explicit_conv.py`. New `count_iters.py` (iterations per linalg op; reproduces 36,153 on the old flow). |
| ad8e346 | `build_board.sh`: `SEED` option (nextpnr `--seed`), recorded in `versions.txt`. |
| 8e05e18 | `explicit_conv.py`: variants for mynet_narrow 8, 10 and 32 bits, chosen by the `@forward` signature; each aborts unless the input has exactly the expected structure. Each tap keeps the original operations (8 bit: i8→i16, 16-bit multiply, 32-bit sum; 10 bit: i16→i32, 32-bit; 32 bit: 32-bit). |

Defaults are unchanged: without `FUSE`/`CONV` the flow reproduces the old `05_nt.ll` byte for byte (output/final_off).

## 1. Cycles (Bambu simulation, nangate45, 5 ns, one input; RTL_OUT 634 103 in every 8-bit run)

| Design | Loop nests | Iterations | Cycles | Log |
|---|---|---|---|---|
| old code, flow settings | 42 | 36,153 | 71,464 | output/fresh_n8g/sim/bambu-log |
| old code + elementwise fusion (FUSE=1) | 19 | 17,837 | 40,648 | output/fuse_on/sim/bambu-log |
| new code (FUSE=1 CONV=explicit) | 12 | 9,028 | **12,315** | output/final_n8/sim/bambu-log |

Fusion alone stops at 17,837 iterations: the padding, the row gather and the second sum are read through
`tensor.extract` or are not linalg operations, so the pass cannot merge them. Hence the explicit convolution.

## 2. Structure × sharing (IDX32=1; board: resource builds, default top, nextpnr target 12 MHz, seeds 1/2/3)

| | Cycles | Fmax after routing (s1 / s2 / s3) | Median | LUT (CPE_LT) | FF | RAM_HALF | Critical path |
|---|---|---|---|---|---|---|---|
| old code, MULT=2 ADD=4 (= 07) | 69,500 | 11.21 / 10.74 / 10.84 | **10.84** | 21,658 (52%) | 5,712 | 46 | through shared 32-bit adder |
| old code, no limits | 68,600 | 18.03 / 18.45 / 19.01 | **18.45** | 23,404 (57%) | 5,032 | 46 | no Bambu unit |
| new code, MULT=2 ADD=4 | 13,087 | 10.84 / 11.98 / 12.08 | **11.98** | 10,373 (25%) | 2,567 | 9 | through shared 16×16 multiplier |
| **new code, no limits** | **12,315** | 21.64 / 21.62 / 21.25 | **21.62** | 12,166 (29%) | 2,327 | 9 | no Bambu unit |

Board directories: output/board_{old_n8_m2a4, old_n8_i32, conv_x_i32_m2_a4, conv_x_i32}_s{1,2,3}; Bambu logs:
output/fresh_n8g/var_i32{_m2_a4,}, output/conv_x/var_i32{_m2_a4,}.
- Structure decides cycles (−82%); sharing changes cycles by 1–6%.
- Sharing decides frequency (+70% / +80% without it); the new structure adds a further 17% (18.45 → 21.62).
- Without sharing the critical path of the new code (all 3 seeds) runs from the Bambu controller through the wrapper's
  channel-1 address offset and byte mask (`nn_core.v` lines 82, 84) and a multiplexer created by Yosys `share` into a
  Bambu block RAM; 36–37 ns of 46–47 ns is routing.
- The nextpnr target does not limit the result: target 25 MHz gives exactly 21.64 / 21.62 / 21.25 MHz
  (output/board_conv_x_i32_f25_s*).
- Other Bambu settings on the new code: MULT=2 only 13,085 cycles; ADD=4 only 12,574; clock period 3 ns 18,210 (same units).

## 3. Data width, like for like (mynet_narrow 8/10/32, same structure, flow and Bambu settings, IDX32=1, no limits)

| | Cycles | Iterations | RTL_OUT | LUT | FF | RAM_HALF | Fmax s1 / s2 / s3 | Median | Accuracy (Python, 10,000 images) |
|---|---|---|---|---|---|---|---|---|---|
| **8 bit** | 12,315 | 9,028 | 634 103 | 12,166 (29%) | 2,327 | 9 | 21.64 / 21.62 / 21.25 | 21.62 | 94.53% |
| 10 bit | 12,572 | 9,028 | 7486 3121 (= 09) | 22,097 (53%) | 3,049 | 15 | 16.40 / 18.58 / 17.51 | 17.51 | 95.23% |
| 32 bit | 12,573 | 9,028 | 1180787 692837 (= 08) | 25,966 (63%) | 3,459 | 15 | 17.55 / 18.26 / 18.98 | 18.26 | 95.27% |

Logs: output/final_n{8,10,32}/{sim,var_i32}, output/board_conv_{x,n10g,n32g}_i32_s{1,2,3}.
- 8 vs 32 bit: cycles −2.1%, LUT −53%, FF −33%, RAM_HALF −40%, fmax +18% (seed ranges do not overlap), accuracy −0.74 pt.
- 10 vs 32 bit: LUT −15%; the fmax difference is within the seed spread.
- 10 and 32 bit now fit (first version: 68 and 65 of 64 RAM_HALF).
- In the first version (gather, MULT=2 ADD=4) 8 vs 32 bit gave −19% cycles (69,500 vs 86,231); most of that difference
  came from the inefficient structure, not from the data width.
- Not a like-for-like control: the int32 MyNet of project 02 (mynet_int.py, torch conv) accumulates in 64 bits
  (`linalg.conv_2d_nchw_fchw` and `linalg.matmul` with i64 outputs, then `trunci`). Reference only: 31,743 cycles
  (IDX32=1: 31,695), RTL_OUT 1180787 692837.

## 4. Board (8 bit, new code, 07's board recipe: SEED=1 FORCE_BRAM=1 FREQ=10 TOP=top_n8)

| | Fmax after routing | LUT | RAM_HALF | Cycles on the board | Time at 10 MHz | Test |
|---|---|---|---|---|---|---|
| 07 (first version) | 11.52 MHz | 21,147 (51%) | 46 | 69,500 | 6.95 ms | 20/20 bit-exact |
| **new** (output/board_conv_x_i32_n8) | **22.21 MHz** | 12,079 (29%) | 9 | **12,315** | **1.23 ms** | **20/20 bit-exact**, 20/20 cycles = simulation, 19/20 correct class |

Test: `one_digit.py --bits 8`, MNIST test indices 0–19 (output/board_conv_x_i32_n8/test20.txt). The wrong class
(index 7, true digit 9) is the model's own error: the hardware result is bit-exact with the integer reference.

## Checks

- `explicit_conv.py` against the fused IR it replaces, emulated in Python with 16/32-bit wraparound: 304 inputs per variant
  (extremes, full-range random, ±1024 random), 0 mismatches for 8, 10 and 32 bit. Inputs with a wrong padding or index
  table are rejected.
- Regression from the committed code: 05_nt.ll and the IDX32 LLVM files byte-identical to the runs reported here, for the
  old flow and for 8, 10 and 32 bit (output/final_*).
- i64 operations in the LLVM IR with IDX32=1: 0 in every new design.

## Caveats (not verified)

- Unit names (`mult_expr_FU_16_16_16` …) are width classes, not exact port widths; check BITSIZE before quoting a width.
- Why 8 bit needs 9 RAM_HALF and 10/32 bit 15 (narrower weights are the likely cause, not checked against Bambu's memory report).
- In the shared designs, whether the multiplexer in front of the shared unit or the routing to it dominates the path delay.
- `ADD=4` leaves 27 (new code) to ~150 (old code) signed 32-bit adders; the constraint does not limit `plus_expr_FU`. Unexplained.
- 10 and 32 bit are verified in simulation only (one input), not on the board.
- Bambu schedules with the nangate45 ASIC model; it does not describe the GateMate (see quantization_phaseA.md, section 2).

## Reproduce

```bash
# container, tutorials/pytorch
python3 hw/flow/mynet_narrow.py export 8 output/trained/mynet_trained.pth output/final_n8/01_tosa.mlir   # 10 / 32 likewise
FUSE=1 CONV=explicit OUTFMT=int bash hw/flow/flow_container.sh final_n8
IDX32=1 bash hw/flow/bambu_variant.sh final_n8 i32                     # MULT=2 ADD=4 for the shared variant
# WSL
SEED=1 KDIR=output/final_n8/var_i32 TAG=n8_i32_s1 bash hw/flow/build_board.sh noflash
# check every number in this file (read-only)
bash hw/results/verify_results.sh
```
