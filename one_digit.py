#!/usr/bin/env python3
"""
one_digit.py -- send ONE handwritten digit to MyNet on the board and show the answer.

MyNet was trained on MNIST as a two-class task: digit 0-4 ("low") against 5-9 ("high").
It does NOT tell which digit it is, only which group.

Choose the input:
  --index N          MNIST test image number N (true digit known)
  --image file.png   your own picture of ONE digit (photo, scan or drawn in Paint)

Examples:
  python3 hw/one_digit.py --port $PORT --index 0
  python3 hw/one_digit.py --port $PORT --image my_seven.png

The board must be programmed with the trained MyNet bitstream.
Wire format: 1x1x32x32 float32 in (4096 bytes, ~0.7 s over the UART),
reply AA 55 | p(0-4) f32 | p(5-9) f32 | cycles u32 | flags u8.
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
args = ap.parse_args()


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
ref = None
try:
    import torch
    sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
    from train_mynet import MyNet
    m = MyNet(); m.load_state_dict(torch.load(args.weights, map_location='cpu')); m.eval()
    with torch.no_grad():
        ref = m(torch.from_numpy(x[None, None]))[0].numpy()
except Exception as e:
    print(f"(no PyTorch reference: {e})")

# ---- board ----
payload = x.astype('<f4').tobytes()                         # 4096 bytes, row by row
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
        if i >= 0 and len(buf) >= i + 15:
            break
    else:
        raise SystemExit(f"No reply from the board ({len(buf)} bytes). MyNet bitstream loaded? Right port?")
    rtt = time.time() - t0

frame = buf[i:i + 15]
p0, p1, cycles, flags = struct.unpack('<ffIB', frame[2:15])
out = np.array([p0, p1], np.float32)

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
print(f"Kernel cycles: {cycles} = {cycles / 1e4:.2f} ms at 10 MHz   (flags {flags})")
print(f"Round trip incl. UART: {rtt:.2f} s  (mostly the 4096-byte transfer)")
