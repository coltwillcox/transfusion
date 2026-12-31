#!/bin/sh
# Build Transfusion.app around a transfusion binary: the Swift launcher
# (macos/main.swift), macos/Info.plist with the version from package.blood,
# the icon, and an ad-hoc signature, as Apple Silicon runs nothing unsigned.
# On macOS, with Xcode or its command line tools.
#
#   tools/macos_app.sh BINARY OUT_DIR [ARCH]    ARCH: arm64 (default) or x86_64
set -eu
root=$(cd "$(dirname "$0")/.." && pwd)
bin=$1
out=$2
arch=${3:-arm64}
version=$(sed -n 's/^ *version: *"\(.*\)".*/\1/p' "$root/package.blood" | head -1)
app="$out/Transfusion.app"
rm -rf "$app"
mkdir -p "$app/Contents/MacOS" "$app/Contents/Resources"
sed "s/@VERSION@/$version/g" "$root/macos/Info.plist" > "$app/Contents/Info.plist"
plutil -lint "$app/Contents/Info.plist"
printf 'APPL????' > "$app/Contents/PkgInfo"
xcrun --sdk macosx swiftc -O -target "$arch-apple-macos12" "$root/macos/main.swift" -o "$app/Contents/MacOS/launcher"
cp "$bin" "$app/Contents/MacOS/transfusion"
cp "$root/images/transfusion.icns" "$app/Contents/Resources/"
# The program inside first, then the app around it.
codesign --force --sign - "$app/Contents/MacOS/transfusion"
codesign --force --sign - "$app"
codesign --verify --strict --verbose=2 "$app"
echo "$app: $version, $arch"
