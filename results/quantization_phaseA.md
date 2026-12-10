# MyNet quantization + Bambu device (phase A) — measured results (28 Nov – 2 Dec 2026)

> **Superseded in part (10 Dec 2026): see `mynet8_correction_dec2026.md`.** The 8-bit, control and 10-bit rows of section 1
> and all of section 2 use the first version's code structure (gather) and `MULT=2 ADD=4`. "Quantization alone … cycles −19%"
> holds only for that structure; with the explicit convolution and no limits, 8 vs 32 bit is −2.1% cycles. "identical
> arithmetic" (int32 02 vs control) means identical outputs: 02 accumulates in 64 bits, the control in 32.

MyNet 2-class (conv 5x5 stride 2 -> 256-8-4-2), MNIST "0-4 vs 5-9", 10,000 test images.
Board: GateMate CCGM1A1 eval board, 10 MHz oscillator. Flow: torch-mlir (SODA container) -> SODA-OPT -> Bambu 2024.10
-> Yosys 0.68 (synth_gatemate -luttree -nomx8) -> nextpnr-himbaechel (--freq 10). Logic = CPE_LT of 40,960; BRAM = RAM_HALF of 64.
Max frequency = nextpnr value AFTER routing (the earlier "Max frequency" line is a pre-routing estimate). Single routing run each;
seed variation seen: 11.20 vs 11.52 MHz (~3%).

## 1. Quantization (all Bambu nangate45, 5 ns)

| Design | Conv/fc code | Data types | Bambu options | Multipliers | Cycles | Logic | FF | RAM_HALF | Fmax | Accuracy | Board |
|---|---|---|---|---|---|---|---|---|---|---|---|
| float32 MyNet (earlier) | torch conv2d/linear | f32 (soft-float) | flow default | float units | 62,976 | 64% | 24% | 20 | 16.2 MHz | 95.31% | yes |
| int32 MyNet (mynet_int.py, earlier) | torch conv2d/matmul | int32 (values <16,6>) | flow default (variants 31,695–33,743 cycles) | 8 x 32x32 | 31,743 | 65–66% | 10–14% | 28 | 15.6–16.6 MHz | 95.27% | bit-exact |
| CONTROL n32g | gather + mul/sum | int32 (values <16,6>) | IDX32=1 MULT=2 ADD=4 | 2 x 32x32, 2 x 16x16 | 86,231 | 59% | 15% | 65/64 | does not fit | 95.27% | — |
| 10-bit n10g | gather + mul/sum | in/act int16, weights int32* | IDX32=1 MULT=2 ADD=4 | 2 x 32x32, 2 x 16x16 | 87,286 | 59% | 15% | 68/64 | does not fit | 95.23% | — |
| **8-bit n8g** | gather + mul/sum | in/act/weights int8, products int16 | IDX32=1 MULT=2 ADD=4 | 2 x 16x16, 4 x 8x8, 1 x 32x32 | **69,500** | **51–52%** | **13%** | **46** | **11.2–11.5 MHz** | **94.53%** | **20/20 bit-exact** (19/20 correct = model's own error) |

*torch-mlir cannot import int16 constant tensors ("Unsupported import tensor type ... CPUShortType"); int8 constants are accepted.
Formats (searched on 10,000 images): 8 bit = weights <8,1>, activations <8,5>; 10 bit = <10,1>/<10,6>. Truncation + saturation.
Board timing 8-bit: 69,500 cycles = 6.95 ms at 10 MHz (matches Bambu simulation exactly).

Effects:
- Quantization alone (control vs 8-bit, identical code): RAM_HALF -29% (65 -> 46, "does not fit" -> fits), logic -12% (59 -> 52%), cycles -19%, accuracy -0.74 pt.
- Code structure alone (int32 torch conv vs control, identical arithmetic): cycles x2.7 (31,743 -> 86,231), RAM_HALF 28 -> 65.
- Net 8-bit vs original int32: logic -20%, but RAM +64% and cycles x2.2, fmax lower -> the "strange" result.
- 10 bits: no gain over int32 (20-bit products need 32-bit multipliers; weights int32). Uses even more RAM (68) — cause not verified
  (hypothesis: extra int16<->int32 conversion buffers).

Why narrow types need the different code structure (all measured in the container):
- torch-mlir lowers integer conv2d/matmul with a 64-bit accumulator (sext to i64, mul/add i64, trunc) -> Bambu 32x32 multiplier + 64-bit adders.
- Python scalars become i64 constants; >> is not exportable; TOSA export does not support integer conv/ReLU/div.
- Bambu does not narrow sign-extended operands: int8 data multiplied in int32 still gives 32x32; only explicit int16 products give 16x16.
- Bambu builds separate units for separate loops: a conv written as 25 slices gave ~420 multipliers / ~2,800 adders (Yosys did not finish).
- The int8 pad crashed torch-mlir in one variant (segfault, cause not isolated); padding in int16 works.

## 2. Bambu device for the GateMate — phase A (8-bit design, same code, IDX32=1 MULT=2 ADD=4, board top 1024-byte input)

Method = PandA examples/add_device_simple: copy an already-characterized device, change model/package/speed grade only
(hw/flow/gatemate_CCGM1A1.xml: model CCGM1A1, package FBGA324). Base: Xilinx xc7z020-1clg484-YOSYS-VVD (PandA 2024.10, Yosys-characterized,
no vendor primitives). Borrowed: all delays/areas, 6-input LUTs, DSPs (GateMate: ~4-input CPEs, no DSP).
- Lattice ECP5 base rejected: its components are Lattice PMI primitives; Bambu needs Lattice Diamond to simulate them (error OPT_lattice_inc_dirs)
  and they cannot be synthesized for the GateMate.
- --clock-period 10 impossible with the Zynq data: BRAM delay 10.18 ns > 10 ns ("clock constraint too tight"); 11 ns used.

| Bambu device / clock | Cycles | Logic | FF | RAM_HALF | Fmax (after routing) | Time/image |
|---|---|---|---|---|---|---|
| nangate45, 5 ns (board version) | 69,500 | 51–52% | 13% | 46 | 11.2–11.5 MHz | ~6.0 ms |
| nangate45, 10 ns | 57,707 | — | — | — | — | — |
| nangate45, 11 ns | 57,706 | 51% | 13% | 46 | 5.56 MHz | ~10.4 ms |
| GateMate file (Zynq data), 11 ns | 113,167 | 53% | 15% | 46 | 9.46 MHz | ~12.0 ms |

All Bambu runs: RTL_OUT 634 103 (correct). Effects: same 11 ns -> FPGA delay model gives 1.7x fmax but 2x cycles (net slightly worse);
nangate45 at 11 ns over-chains (5.56 MHz). Neither borrowed model represents the GateMate; best result came from a trial setting (5 ns).
-> motivation for phase B (characterize GateMate with Yosys+nextpnr/Eucalyptus) — decision left to the supervisor.

## 3. Unexplained / caveats
- ADD=4 did not limit signed plus_expr_FU (~130–150 remain); unexplained.
- The single 32x32 multiplier in the 8-bit design is probably address arithmetic (index_select) — not verified.
- int32 MyNet row comes from earlier runs with default flow settings, not IDX32/MULT/ADD; the control row is the like-for-like comparison.
- Fmax values are single routing runs.

Scripts: hw/flow/mynet_narrow.py (bits 8/10/32, conv gather|slices), narrow_probe*.py, narrow_bisect.py, prepare_soda.py (i16 copy fix),
bambu_variant.sh (MULT/ADD/CLK/TARGET/SETUP/IDX32), build_board.sh (FREQ), top_n8.v, one_digit.py --bits, phaseA_device.sh, gatemate_CCGM1A1.xml.
