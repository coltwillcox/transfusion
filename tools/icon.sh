#!/bin/sh
# Rebuild images/transfusion.ico, the Windows icon package.blood names, and
# images/transfusion.icns, the macOS app's, from images/icon-small.svg (16 to
# 32 pixels) and images/icon.svg (48 and up). Each size is stored as a PNG.
# images/icon.svg is also in src/register.blood (ICON_SVG), for Linux
# desktops; a test fails until it is the same there.
# Needs rsvg-convert and python3.
set -eu
root=$(cd "$(dirname "$0")/.." && pwd)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
for n in 16 24 32; do rsvg-convert -w $n -h $n "$root/images/icon-small.svg" -o "$tmp/$n.png"; done
for n in 48 64 128 256 512 1024; do rsvg-convert -w $n -h $n "$root/images/icon.svg" -o "$tmp/$n.png"; done
python3 -I - "$tmp" "$root/images/transfusion.ico" <<'PY'
import struct, sys
tmp, out = sys.argv[1], sys.argv[2]
sizes = [16, 24, 32, 48, 64, 128, 256]
data = [open(f"{tmp}/{n}.png", "rb").read() for n in sizes]
head = struct.pack("<HHH", 0, 1, len(sizes))
at = 6 + 16 * len(sizes)
for n, d in zip(sizes, data):
    # 256 is written as 0 in the one-byte width and height.
    head += struct.pack("<BBBBHHII", n % 256, n % 256, 0, 0, 1, 32, len(d), at)
    at += len(d)
open(out, "wb").write(head + b"".join(data))
PY
echo "images/transfusion.ico: $(wc -c < "$root/images/transfusion.ico") bytes"
# The .icns: each PNG under the type macOS reads it as (the @2x types are the
# same pictures at twice the size).
python3 -I - "$tmp" "$root/images/transfusion.icns" <<'PY'
import struct, sys
tmp, out = sys.argv[1], sys.argv[2]
types = [("icp4", 16), ("icp5", 32), ("icp6", 64), ("ic07", 128), ("ic08", 256), ("ic09", 512),
         ("ic10", 1024), ("ic11", 32), ("ic12", 64), ("ic13", 256), ("ic14", 512)]
body = b""
for t, n in types:
    d = open(f"{tmp}/{n}.png", "rb").read()
    body += t.encode() + struct.pack(">I", len(d) + 8) + d
open(out, "wb").write(b"icns" + struct.pack(">I", len(body) + 8) + body)
PY
echo "images/transfusion.icns: $(wc -c < "$root/images/transfusion.icns") bytes"
