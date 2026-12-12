#!/usr/bin/env python3
"""
one_digit.py -- send ONE handwritten digit to MyNet on the board and show the answer.

MyNet was trained on MNIST as a two-class task: digit 0-4 ("low") against 5-9 ("high").
It does NOT tell which digit it is, only which group.

Choose the input:
  --index N          MNIST test image number N (true digit known)
  --image file.png   your own picture of ONE digit (photo, scan or drawn in Paint)

Examples:
  python3 hw/flow/one_digit.py --port $PORT --index 0
  python3 hw/flow/one_digit.py --port $PORT --image my_seven.png

The board must be programmed with the trained MyNet bitstream.
Wire format: 1x1x32x32 float32 in (4096 bytes, ~0.7 s over the UART),
reply AA 55 | p(0-4) f32 | p(5-9) f32 | cycles u32 | flags u8.

--int : the integer MyNet (mynet_int.py, no floating point, bitstream board_mynet_int):
        works for the 2-class and the 10-class MyNet (read from --weights; for 10 classes use
        --weights output/trained10/mynet_trained.pth and the bitstream with OUT_WORDS=5).
        input 1x1x32x32 int32 = floor(x * 2^10), reply 2 x int32 scores (20 fraction bits,
        no softmax), compared bit for bit with the integer reference.
--image needs Pillow:  pip install pillow
"""
import argparse, os, struct, sys, time
import numpy as np
import serial

MEAN, STD = 0.1307, 0.3081
GROUPS = ['0-4', '5-9']

ap = argparse.ArgumentParser()
ap.add_argument('--port', required=True)
ap.add_argument('--baud', type=int, default=57600)
ap.add_argument('--weights', default='output/trained/mynet_trained.pth')
ap.add_argument('--data', default='output/trained/test_set.npz')
g = ap.add_mutually_exclusive_group(required=True)
g.add_argument('--index', type=int)
g.add_argument('--image')
ap.add_argument('--int', action='store_true', help='integer MyNet (mynet_int.py)')
ap.add_argument('--bits', type=int, choices=(8, 10), help='narrow MyNet (mynet_narrow.py): 8 -> int8 input, 10 -> int16')
ap.add_argument('--mhz', type=float, default=10.0, help='FPGA clock (10 = board oscillator; PLL designs e.g. 18)')
args = ap.parse_args()
if args.bits:
    args.int = True                       # same int32 reply as the integer MyNet


def image_to_mnist(path):
    """Make a picture look like an MNIST digit: white digit on black, fitted into a 20x20
    box, centred in 28x28 (the way MNIST was made), values 0..1."""
    from PIL import Image
    img = np.asarray(Image.open(path).convert('L'), dtype=np.float32) / 255.0
    if img.mean() > 0.5:                       # dark ink on light paper -> invert
        img = 1.0 - img
    img = np.clip((img - 0.2) / 0.8, 0, 1)     # drop paper texture / shadows
    ys, xs = np.nonzero(img > 0.1)
    if len(ys) == 0:
        raise SystemExit("no digit found in the image")
    img = img[ys.min():ys.max() + 1, xs.min():xs.max() + 1]
    h, w = img.shape
    s = 20.0 / max(h, w)
    nh, nw = max(1, round(h * s)), max(1, round(w * s))
    img = np.asarray(Image.fromarray((img * 255).astype(np.uint8)).resize((nw, nh), Image.LANCZOS),
                     dtype=np.float32) / 255.0
    out = np.zeros((28, 28), np.float32)
    top, left = (28 - nh) // 2, (28 - nw) // 2
    out[top:top + nh, left:left + nw] = img
    # shift so the centre of mass is in the middle, as in MNIST
    yy, xx = np.indices(out.shape)
    m = out.sum()
    dy, dx = int(round(13.5 - (yy * out).sum() / m)), int(round(13.5 - (xx * out).sum() / m))
    return np.roll(np.roll(out, dy, 0), dx, 1)


# ---- input ----
digit = None
if args.index is not None:
    d = np.load(args.data)
    x = d['x'][args.index, 0].astype(np.float32)           # already 32x32 and normalised
    digit = int(d['digit'][args.index]) if 'digit' in d else None
else:
    img28 = image_to_mnist(args.image)
    x = ((np.pad(img28, 2) - MEAN) / STD).astype(np.float32)  # 28x28 -> 32x32, normalise

pix = x * STD + MEAN                                        # back to 0..1 for display
print("What the FPGA receives (32x32, shown as text):")
for r in range(32):
    print("  " + "".join(" .:-=+*#%@"[min(9, int(v * 10))] for v in np.clip(pix[r], 0, 0.999)))

# ---- PyTorch reference ----
ref = ref_int = None
NOUT = 2
try:
    import torch
    sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
    sd = {k: v.float() for k, v in torch.load(args.weights, map_location='cpu').items()}
    NOUT = sd[sorted(k for k in sd if k.startswith('fc') and k.endswith('.weight'))[-1]].shape[0]
    if args.bits:                                   # integer reference of the narrow MyNet
        from mynet_narrow import numpy_reference as nref
        ref_int = nref(sd, x[None].astype(np.float64), args.bits)[0]
    elif args.int:
        from mynet_int import numpy_reference
        ref_int = numpy_reference(sd, x[None])[0]
except Exception as e:
    print(f"(no integer reference: {e})")
try:                                                # float32 reference (needs train_mynet.MyNet)
    from train_mynet import MyNet
    m = MyNet.from_state_dict(torch.load(args.weights, map_location='cpu')); m.eval()
    with torch.no_grad():
        ref = m(torch.from_numpy(x[None, None]))[0].numpy()
except Exception as e:
    print(f"(no float32 PyTorch reference: {e})")

# ---- board ----
FRAME = 2 + 8 * ((4 * NOUT + 7) // 8) + 5          # AA 55 | result words | cycles | flags
if NOUT != 2 and not args.int:
    raise SystemExit("the float32 board design has 2 outputs; use --int for the 10-class MyNet")
LABELS = [str(k) for k in range(NOUT)] if NOUT != 2 else ['0-4', '5-9']
OUT_FRAC = 20                                        # fraction bits of the int32 scores
if args.bits:
    from mynet_narrow import FMT, qnp
    f = FMT[args.bits]
    payload = qnp(x, f['W'], f['Ia']).astype('<i1' if args.bits <= 8 else '<i2').tobytes()  # 1024 / 2048 bytes
    OUT_FRAC = (f['W'] - f['Iw']) + (f['W'] - f['Ia'])
elif args.int:
    payload = np.floor(x.astype(np.float64) * 2 ** 10).astype('<i4').tobytes()   # 4096 bytes, int32
else:
    payload = x.astype('<f4').tobytes()                     # 4096 bytes, float32, row by row
print(f"\nSending {len(payload)} bytes ...")
with serial.Serial(args.port, args.baud, timeout=0.05) as ser:
    time.sleep(0.2)
    ser.reset_input_buffer()
    t0 = time.time()
    ser.write(payload); ser.flush()
    buf = b''
    while time.time() - t0 < 5:
        buf += ser.read(ser.in_waiting or 1)
        i = buf.find(b'\xAA\x55')
        if i >= 0 and len(buf) >= i + FRAME:
            break
    else:
        raise SystemExit(f"No reply from the board ({len(buf)} bytes). MyNet bitstream loaded? Right port?")
    rtt = time.time() - t0

frame = buf[i:i + FRAME]
if args.int:
    out_raw = np.array(struct.unpack(f'<{NOUT}i', frame[2:2 + 4 * NOUT]), np.int64)
    cycles, flags = struct.unpack('<IB', frame[FRAME - 5:FRAME])
    print(f"Reply frame: {frame.hex(' ')}\n")
    for k in range(NOUT):
        mark = '  <-- predicted' if k == int(np.argmax(out_raw)) else ''
        r = f"   integer reference: {ref_int[k]:>9d}" if ref_int is not None else ''
        name = f"digit {LABELS[k]}" if NOUT == 2 else f"class {LABELS[k]}"
        print(f"  {name:9s}: score {out_raw[k]:>9d} raw = {out_raw[k] / 2 ** OUT_FRAC:+.6f}{r}{mark}")
    pred = int(np.argmax(out_raw))
    if NOUT == 2:
        print(f"\nFPGA (integer, no float) says: the digit is in {LABELS[pred]}")
    else:
        print(f"\nFPGA (integer, no float) says: the digit is {pred}")
    if digit is not None:
        ok = (digit >= 5) == bool(pred) if NOUT == 2 else digit == pred
        print(f"True digit: {digit}  ({'correct' if ok else 'wrong'})")
    if ref_int is not None:
        print(f"Bit-exact with the integer reference: {'YES' if (out_raw == ref_int).all() else 'NO'}")
    if ref is not None:
        print(f"Same class as the float32 PyTorch model: {'YES' if np.argmax(out_raw) == np.argmax(ref) else 'NO'}")
    print(f"Kernel cycles: {cycles} = {cycles / (args.mhz * 1e3):.2f} ms at {args.mhz:g} MHz   (flags {flags})")
    raise SystemExit(0)
out = np.array(struct.unpack('<ff', frame[2:10]), np.float32)
cycles, flags = struct.unpack('<IB', frame[10:15])

print(f"Reply frame: {frame.hex(' ')}\n")
for k in range(2):
    mark = '  <-- predicted' if k == int(np.argmax(out)) else ''
    r = f"   PyTorch: {ref[k]:.6f}" if ref is not None else ''
    print(f"  digit {GROUPS[k]}: probability {out[k]:.6f}{r}{mark}")
print(f"\nFPGA says: the digit is in {GROUPS[int(np.argmax(out))]}")
if digit is not None:
    print(f"True digit: {digit}  ({'correct' if (digit >= 5) == bool(np.argmax(out)) else 'wrong'})")
if ref is not None:
    print(f"Same answer as PyTorch: {'YES' if np.argmax(out) == np.argmax(ref) else 'NO'}  "
          f"(max difference {np.abs(out - ref).max():.2e})")
print(f"Kernel cycles: {cycles} = {cycles / (args.mhz * 1e3):.2f} ms at {args.mhz:g} MHz   (flags {flags})")
print(f"Round trip incl. UART: {rtt:.2f} s  (mostly the {len(payload)}-byte transfer)")
