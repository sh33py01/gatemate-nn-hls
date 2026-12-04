#!/usr/bin/env python3
"""
one_jet.py -- send ONE jet to the jet tagger on the board and show the answer.

Works with both board designs built from the same trained PyTorch model (jet_model.pth):
  --mode fixed   hls4ml's quantised model, ap_fixed<16,6>, integer C -> Bambu
                 (bitstream output/board_jet_rf_M*/top.bit)              [default]
  --mode float   the PyTorch model in float32, SODA flow -> Bambu
                 (bitstream output/board_jetf/top.bit)

Choose the input:
  --jet N              test jet number N (shows true class and the expected output)
  --values v1 ... v16  your own 16 numbers (standardised, like the training data)
  --random             16 random standardised values

Examples:
  python3 hw/flow/one_jet.py --port $PORT --jet 7
  python3 hw/flow/one_jet.py --port $PORT --mode float --jet 7
  python3 hw/flow/one_jet.py --port $PORT --values 0.5 -1.2 0 0 0.3 1 -0.7 0.2 0 0 1.5 -0.4 0.8 0 -1 2

Reference shown next to the board output:
  fixed: hls4ml's bit-accurate emulation (test jets only) -> must be identical
  float: PyTorch float32 (test jets; for --values/--random if torch and jet_model.pth are present)
Wire formats: fixed = 16 x int16 in (10 fraction bits), 5 x int64 out (20 fraction bits);
              float = 16 x float32 in, 5 x float32 out (+4 pad bytes).
"""
import argparse, os, struct, sys, time
import numpy as np
import serial

ap = argparse.ArgumentParser()
ap.add_argument('--port', required=True)
ap.add_argument('--baud', type=int, default=57600)
ap.add_argument('--mode', choices=['fixed', 'float'], default='fixed')
ap.add_argument('--emu', default='output/jet/hls4ml_prj_emulation.npz')
ap.add_argument('--test-set', default='output/jet/test_set.npz')
ap.add_argument('--weights', default='output/jet/jet_model.pth')
g = ap.add_mutually_exclusive_group(required=True)
g.add_argument('--jet', type=int)
g.add_argument('--values', type=float, nargs=16)
g.add_argument('--random', action='store_true')
args = ap.parse_args()

IN_FRAC, OUT_FRAC, W = 10, 20, 16
classes = [f'class {i}' for i in range(5)]
mean = scale = None
try:
    ts = np.load(args.test_set, allow_pickle=True)
    classes = [str(c) for c in ts['classes']]
    mean, scale = ts['scaler_mean'], ts['scaler_scale']
except Exception:
    pass

# ---- input and reference ----
expected = true_cls = None
if args.jet is not None:
    d = np.load(args.emu)
    x = d['x'][args.jet].astype(np.float64)
    true_cls = int(d['y'][args.jet])
    expected = d['out'][args.jet] if args.mode == 'fixed' else d['ref_float'][args.jet]
elif args.values is not None:
    x = np.array(args.values, dtype=np.float64)
else:
    x = np.random.default_rng().standard_normal(16)

if expected is None and args.mode == 'float':          # PyTorch reference for user values
    try:
        import torch
        sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
        from hls4ml_jet import JetTagger
        m = JetTagger(softmax=False)
        m.load_state_dict(torch.load(args.weights, map_location='cpu')); m.eval()
        with torch.no_grad():
            expected = m(torch.from_numpy(x.astype(np.float32)[None]))[0].numpy()
    except Exception as e:
        print(f"(no PyTorch reference: {e})")

if args.mode == 'fixed':
    if np.any(np.abs(x) >= 32):
        print("WARNING: values outside -32 ... +32 wrap around in ap_fixed<16,6> (as in hls4ml)")
    raw = np.floor(x * 2 ** IN_FRAC).astype(np.int64)
    raw = ((raw + 2 ** (W - 1)) % 2 ** W) - 2 ** (W - 1)      # truncate + wrap, like ap_fixed
    x_sent = raw / 2 ** IN_FRAC
    payload, frame_len = struct.pack('<16h', *raw), 2 + 40 + 5
else:
    x_sent = x.astype(np.float32)
    payload, frame_len = x_sent.astype('<f4').tobytes(), 2 + 24 + 5

print(f"Design: {'fixed point ap_fixed<16,6> (hls4ml model)' if args.mode == 'fixed' else 'float32 (PyTorch model, SODA flow)'}")
print("Input, standardised (what the FPGA receives):")
print("  " + "  ".join(f"{v:+.3f}" for v in x_sent))
if mean is not None:
    print("Same jet in physical units (x * std + mean of the training set):")
    print("  " + "  ".join(f"{v:.4g}" for v in np.asarray(x_sent) * scale + mean))
print(f"Sending {len(payload)} bytes: {payload.hex(' ')}")

# ---- board ----
with serial.Serial(args.port, args.baud, timeout=0.05) as ser:
    time.sleep(0.2)
    ser.reset_input_buffer()
    t0 = time.time()
    ser.write(payload); ser.flush()
    buf = b''
    while time.time() - t0 < 3:
        buf += ser.read(ser.in_waiting or 1)
        i = buf.find(b'\xAA\x55')
        if i >= 0 and len(buf) >= i + frame_len:
            break
    else:
        raise SystemExit(f"No reply from the board ({len(buf)} bytes). Programmed with the "
                         f"{args.mode} design? Right port?")
    rtt = time.time() - t0

frame = buf[i:i + frame_len]
if args.mode == 'fixed':
    out_raw = np.array(struct.unpack('<5q', frame[2:42]))
    out = out_raw / 2 ** OUT_FRAC
    cycles, flags = struct.unpack('<IB', frame[42:47])
else:
    out = np.array(struct.unpack('<5f', frame[2:22]), dtype=np.float32)
    cycles, flags = struct.unpack('<IB', frame[26:31])

print(f"\nReply frame ({len(frame)} bytes): {frame.hex(' ')}")
ref_name = 'hls4ml' if args.mode == 'fixed' else 'PyTorch'
print("\nBoard output (scores before softmax):")
for k in range(5):
    mark = '  <-- predicted' if k == int(np.argmax(out)) else ''
    ref = f"   {ref_name}: {expected[k]:+10.5f}" if expected is not None else ''
    print(f"  {classes[k]:>8}: {out[k]:+10.5f}{ref}{mark}")
print(f"\nPredicted class: {classes[int(np.argmax(out))]}")
if true_cls is not None:
    print(f"True class     : {classes[true_cls]}")
if expected is not None:
    if args.mode == 'fixed':
        exp_raw = np.round(np.asarray(expected, np.float64) * 2 ** OUT_FRAC).astype(np.int64)
        print(f"Bit-exact with hls4ml emulation: {'YES' if (out_raw == exp_raw).all() else 'NO'}")
    else:
        print(f"Max difference to PyTorch: {np.abs(out - expected).max():.2e}  "
              f"(same class: {'YES' if np.argmax(out) == np.argmax(expected) else 'NO'})")
print(f"Kernel cycles  : {cycles}  = {cycles / 10:.1f} us at 10 MHz   (flags {flags})")
print(f"Round trip incl. UART: {rtt * 1000:.0f} ms")
