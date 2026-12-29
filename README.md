# 🩸 Transfusion

<div align="center">
<pre>
████████╗██████╗  █████╗ ███╗   ██╗███████╗███████╗██╗   ██╗███████╗██╗ ██████╗ ███╗   ██╗
╚══██╔══╝██╔══██╗██╔══██╗████╗  ██║██╔════╝██╔════╝██║   ██║██╔════╝██║██╔═══██╗████╗  ██║
   ██║   ██████╔╝███████║██╔██╗ ██║███████╗█████╗  ██║   ██║███████╗██║██║   ██║██╔██╗ ██║
   ██║   ██╔══██╗██╔══██║██║╚██╗██║╚════██║██╔══╝  ██║   ██║╚════██║██║██║   ██║██║╚██╗██║
   ██║   ██║  ██║██║  ██║██║ ╚████║███████║██║     ╚██████╔╝███████║██║╚██████╔╝██║ ╚████║
   ╚═╝   ╚═╝  ╚═╝╚═╝  ╚═╝╚═╝  ╚═══╝╚══════╝╚═╝      ╚═════╝ ╚══════╝╚═╝ ╚═════╝ ╚═╝  ╚═══╝
</pre>
</div>

<div align="center">

💜 *A qBittorrent-style BitTorrent client for the terminal, drawn in Blood* 💜

**Version 0.1.4** ▀▄▀▄ *First Draw Edition*

</div>

---

> ⚠️ **WARNING: PRE-ALPHA SOFTWARE** ⚠️
>
> *Nothing downloads yet!*
>
> The interface is real; the torrents in it are not. Transfusion runs on a demo
> engine with seven pretend torrents while the real one is being built.
> Trust no one. Not even this README.
>
> *The needle is still being sterilised, choom.*

---

<table align="center">
<tr>
<td colspan="2" align="center" valign="top"><img src="images/screen-main.png" width="776"><br><sub><b>The ward</b><br>Filters on the left, the transfer list, and the details of the torrent under the cursor: Debian downloading, its General tab below. Seven demo torrents, one in every state.</sub></td>
</tr>
<tr>
<td align="center" valign="top" width="50%"><img src="images/screen-palette.png" width="380"><br><sub><b>Ctrl+P - Commands</b><br>Every action, filter, tab, sort and theme, found by typing. The matched letters light up.</sub></td>
<td align="center" valign="top" width="50%"><img src="images/screen-options.png" width="380"><br><sub><b>F11 - Options</b><br>Theme, background, key hints and removal, each changed in place with <code>&larr;</code>/<code>&rarr;</code>.</sub></td>
</tr>
<tr>
<td align="center" valign="top" width="50%"><img src="images/screen-content.png" width="380"><br><sub><b>Content</b><br>Big Buck Bunny's files, the poster skipped with Space, so its size leaves the torrent's.</sub></td>
<td align="center" valign="top" width="50%"><img src="images/screen-pieces.png" width="380"><br><sub><b>Pieces</b><br>Debian's piece map: what it has, what is on the way, what is missing, and what nobody has.</sub></td>
</tr>
<tr>
<td align="center" valign="top" width="50%"><img src="images/screen-vitals.png" width="380"><br><sub><b>Vitals</b><br>A minute and a half of Debian: the download, then the drop to seeding once it is done.</sub></td>
<td align="center" valign="top" width="50%"><img src="images/screen-add.png" width="380"><br><sub><b>Paste a magnet</b><br>Anywhere: the Add dialog opens with it, the save path and a start-paused box below.</sub></td>
</tr>
</table>

<table align="center">
<tr>
<td align="center" valign="top" width="50%"><img src="images/screen-transfusion.png" width="380"><br><sub><b>Transfusion</b><br>Its own theme: crimson and arterial red on clotted black, plasma straw for headers.</sub></td>
<td align="center" valign="top" width="50%"><img src="images/screen-outrun.png" width="380"><br><sub><b>Outrun</b><br>Hot pink and amber on near-black.</sub></td>
</tr>
<tr>
<td align="center" valign="top" width="50%"><img src="images/screen-nord.png" width="380"><br><sub><b>Nord</b><br>The muted blue-grey end of the range.</sub></td>
<td align="center" valign="top" width="50%"><img src="images/screen-latte.png" width="380"><br><sub><b>Catppuccin Latte</b><br>Light themes too: 19 in all, changed in F11 or Ctrl+P.</sub></td>
</tr>
</table>

---

## 🔮 The Vibe

A torrent client is a blood bank: you take what the swarm gives and give back
what you can. Transfusion is a terminal client in the spirit of qBittorrent -
sidebar filters, a transfer list, details tabs, F-keys - lit in synthwave neon by default, or its own blood red, or 17 more themes.

Every themed word has a plain meaning beside it, so you never have to guess:

| Transfusion | Means |
|-------------|-------|
| Transfusing | Downloading |
| Donating | Seeding |
| Clotted | Stalled |
| Blood test | Checking |
| Triage | Queued |
| On ice | Paused |
| Metadata | Fetching metadata |
| Hemorrhage | Error |

Built with 💜 in **Blood**, using **Batatui**.

---

## ⚡ What works today

*The interface, complete enough to use, on the demo engine.*

### 🗂️ The ward
- **Sidebar filters** by status, category, tag and tracker, combined as in qBittorrent, with counts
- **Transfer list** sorted by any column, by key or header click; columns drop as the window narrows, the name never
- **Columns** shown, hidden and reordered with `C` or a right-click on the header
- **Marks** with Space or Insert, so pause, resume, recheck and remove act on many at once; Ctrl+A marks all
- **Find by name** with Ctrl+S or `/`

### 🔬 Details
- **General**, **Trackers**, **Peers**, **Content**, **Pieces** (a map, with pieces nobody has in red) and **Vitals** (a speed graph)
- **File priorities** from the Content tab: skip, low, normal, high

### 💉 Dialogs
- **Add** a magnet, URL, info hash or .torrent file - or just paste a magnet anywhere
- **Remove**, with or without the files
- **Speed limits** (F9), normal and alternative, switched with `t`
- **Command palette** (Ctrl+P): every action, filter, tab, sort and theme, found by typing
- **Options** (F11): 19 themes, the terminal's own background, key hints, confirmation
- **Settings kept** in `config.toml` - options, columns, sort and the details panel - in `~/.config/transfusion/` on Linux, `~/Library/Application Support/transfusion/` on macOS, `%APPDATA%\transfusion\` on Windows

### 🖱️ Everywhere
- F-keys, vim keys and the mouse, with the wheel
- Resizes down to tiny terminals without falling over

### 🧪 The first of the engine
- **`transfusion info FILE.torrent`** - name, info-hash, size and pieces, privacy, trackers by tier, web seeds and files
- **`transfusion check FILE.torrent DIR`** - the Blood test: which pieces are already in `DIR`, file by file, hashed on every core; exits 0 if all are there, 3 if some are missing
- Reads what real torrents get wrong (unsorted keys, odd numbers, old non-UTF-8 names) and says so
- The info-hash is taken of the `info` bytes exactly as written, never of a tidied copy
- File names from strangers are made safe: `..` is refused, `/` and, on Windows, `<>:"\|?*`, `CON`, `NUL.txt` and friends are rewritten, and files that would land on each other are kept apart

---

## 🛣️ The road ahead

1. ~~**Plasma** - bencode, .torrent parsing, the info-hash, rechecking data on disk, network groundwork~~ done
2. **First donation** - trackers, the peer wire, downloading and seeding a real torrent
3. **The ward on the real engine** - this interface, with resume data
4. **Magnets and the swarm** - magnet links, UDP trackers, DHT, peer exchange
5. **qBittorrent parity** - queueing, scheduler, sequential download, creating torrents, port mapping
6. **Synthwave theatrics** - an EKG for vitals, a blood bag for progress, a donor card
7. **Release** - languages, binaries for Linux, macOS and Windows

---

## 🎹 Keybindings

F1 lists them all inside Transfusion.

| Key | Action |
|-----|--------|
| `F1` / `?` | Help |
| `Ctrl+P` | Command palette |
| `F2` / `a` / paste | Add a torrent |
| `F4` / `p` | Pause (on ice) |
| `F5` / `s` | Resume |
| `F6` / `c` | Recheck (blood test) |
| `F8` / `Del` / `d` | Remove (`D` or `Shift+Del`: with files) |
| `F9` / `t` | Speed limits / alternative limits on or off |
| `F11` | Options |
| `C` | Columns |
| `Ctrl+S` / `/` | Find by name |
| `Space` / `Insert` | Mark rows; `Esc` clears |
| `Tab` / `Shift+Tab` | Filters, transfers, details |
| `↑` `↓` / `j` `k` | Move |
| `←` `→` / `[` `]` | Details tabs |
| `<` `>` / `r` | Sort by another column / reverse |
| `i` / `Enter` | Show or hide details |
| `q` / `F10` | Quit |

---

## 🔧 Building

Transfusion needs the **Blood** toolchain; `workspace.blood` pins the version
(0.0.25).

```sh
blood run                                   # start it
blood build transfusion.main -o transfusion # build a binary
blood test                                  # run the tests
blood lint                                  # check the style
```

`transfusion --version` prints the version, `transfusion --help` the commands.

Linux is tested. macOS (Apple Silicon) and Windows are targets from the start,
but have not been run yet.

Pushing a tag like `v0.1.4` (matching `version` in `package.blood`) runs the
release workflow: it tests on Linux (x86_64 and ARM64), macOS and Windows,
builds binaries for those and Intel macOS, and puts them on a GitHub release.
Tags with `alpha`, `beta` or `rc` in them are marked pre-release.

### 📁 Layout

| Path | What |
|------|------|
| `src/model/` | The contract between interface and engine: snapshots in, commands out |
| `src/demo/` | The demo engine the interface runs on for now |
| `src/ui/` | The interface: state, keys, drawing, themes |
| `src/config/` | Settings in `config.toml`, in each platform's folder |
| `src/bencode/` | Bencode: a lenient reader that keeps every value's bytes, a canonical writer |
| `src/meta/` | .torrent files: pieces, files, trackers, safe names, the info-hash |
| `src/storage/` | Data on disk: recheck so far |
| `src/net/` | Network groundwork: message framing, socket calls with deadlines, addresses, tracker URLs, DNS |
| `src/cli.blood` | The command line: `info`, `check`, `--help`, `--version` |
| `spikes/` | Phase 0 experiments: network, disk, hashing, HTTP |
| `vendor/batatui/` | Batatui, vendored with a Windows console fix ([VENDORED.md](vendor/batatui/VENDORED.md)) |

---

## 🙏 Credits

- **[Batatui](https://github.com/orhun/batatui)**, the Ratatui port to Blood, under the MIT license
- The themes come from **[fm84](https://github.com/coltwillcox/fm84)**

---

## 📜 License

MIT - see [LICENSE](LICENSE).
