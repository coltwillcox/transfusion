# 📦 Installing Transfusion

## Download

Each release on the [releases page](https://github.com/coltwillcox/transfusion/releases)
has an archive for every platform, holding the binary, the README, the
license, this file, the feature list, the keys, the changelog and the man page:

| Platform | Archive |
|----------|---------|
| Linux x86_64 | `transfusion-vX.Y.Z-x86_64-unknown-linux-gnu.tar.gz` |
| Linux ARM64 | `transfusion-vX.Y.Z-aarch64-unknown-linux-gnu.tar.gz` |
| macOS Apple Silicon | `transfusion-vX.Y.Z-aarch64-apple-darwin.tar.gz` |
| macOS Intel | `transfusion-vX.Y.Z-x86_64-apple-darwin.tar.gz` |
| Windows x86_64 | `transfusion-vX.Y.Z-x86_64-pc-windows-msvc.zip` |

The Linux builds need glibc 2.39 or newer (Ubuntu 24.04, Debian 13, Fedora 40
and their kin). The macOS Intel build, and its Transfusion.app, are
cross-compiled and not tested on an Intel Mac. Both macOS downloads need
macOS 12 or newer for Transfusion.app.

## Linux and macOS

```sh
tar -xzf transfusion-vX.Y.Z-*.tar.gz
install -m 755 transfusion ~/.local/bin/          # or anywhere on PATH
install -m 644 doc/transfusion.1 ~/.local/share/man/man1/
```

Then `transfusion` opens the interface, and `man transfusion` reads the
manual.

### macOS: Transfusion.app, for magnet links and .torrent files

macOS hands a clicked magnet link or an opened .torrent file only to an app,
so the macOS download has `Transfusion.app` beside the plain `transfusion`.
It holds the same program, and a small launcher that runs it in a Terminal
window with the link, or hands the link to the Transfusion already running
(whose Add dialog opens). Opened by itself, it starts Transfusion in
Terminal.

```sh
mv Transfusion.app /Applications/
xattr -dr com.apple.quarantine /Applications/Transfusion.app
# The same program on PATH, if wanted:
ln -s /Applications/Transfusion.app/Contents/MacOS/transfusion ~/.local/bin/transfusion
# Make it what opens magnet links and .torrent files (macOS may ask to confirm):
/Applications/Transfusion.app/Contents/MacOS/transfusion register
```

### macOS: "cannot be opened because the developer cannot be verified"

The binary and the app are not signed with a developer certificate or
notarized, so Gatekeeper stops them the first time. Take away the quarantine
mark the download put on them:

```sh
xattr -d com.apple.quarantine transfusion
xattr -dr com.apple.quarantine Transfusion.app
```

or open **System Settings → Privacy & Security**, find the line about
`transfusion` near the bottom, and choose **Open Anyway**.

## Windows

Unzip the archive and run `transfusion.exe` in Windows Terminal (the old
console host works too, with fewer colors).

### "Windows protected your PC"

The program is not signed, so SmartScreen warns the first time it runs.
Choose **More info**, then **Run anyway**. To clear the mark before
unzipping, right-click the zip, **Properties**, tick **Unblock**, **OK**.

## The port

Transfusion listens on port 6881 and asks the router to forward it by NAT-PMP
or UPnP; the status bar says whether that worked. If it says *not mapped*,
forward 6881, TCP and UDP, to your machine in the router's settings, and allow
it through your firewall, so that peers can reach you. Downloads still work
without it, from the peers you can reach yourself.

## Building from source

Transfusion is written in **Blood**; `workspace.blood`
pins the toolchain version (0.0.25).

```sh
git clone https://github.com/coltwillcox/transfusion
cd transfusion
blood pkg fetch                                       # the packages package.lock pins
blood build transfusion.main --release -o transfusion
blood test                                            # if you like
```

After changing a translation in `lang/`, run `python3 tools/lang.py` to build
it in. After changing the icon's SVGs in `images/`, run `tools/icon.sh`
(it needs `rsvg-convert`) to rebuild the `.ico` the Windows build embeds.
