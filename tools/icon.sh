#!/bin/sh
# Rebuild images/transfusion.ico, the Windows icon package.blood names, from
# images/icon-small.svg (16 to 32 pixels) and images/icon.svg (48 to 256).
# Each size is stored as a PNG. Needs rsvg-convert and python3.
set -eu
root=$(cd "$(dirname "$0")/.." && pwd)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
for n in 16 24 32; do rsvg-convert -w $n -h $n "$root/images/icon-small.svg" -o "$tmp/$n.png"; done
for n in 48 64 128 256; do rsvg-convert -w $n -h $n "$root/images/icon.svg" -o "$tmp/$n.png"; done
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
