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

**Version 0.0.1** ▀▄▀▄ *First Draw Edition*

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

```text
 🩸 TRANSFUSION  v0.0.1                                                                      ↓ 8.70 MiB/s  ↑ 1.04 MiB/s 
╭ Filters ─────────────╮╭ Transfers · All (7) ─────────────────────────────────────────────────────────────────────────╮
│ Status               ││Name ▲                     Size       Progress           Status      Down         Up          │
│ ≡ All            (7) ││archlinux-2026.12.01-x86_6   1.30 GiB ━━━━━━━━━━━ 100.0% Donating                 320.69 KiB/s│
│ ↓ Transfusing    (3) ││big-buck-bunny-1080p       276.00 MiB ━━━━━━━━━━━  30.1% Clotted                              │
│ ↑ Donating       (1) ││debian-13.2-amd64-netinst. 754.00 MiB ━━━━━━━━━━━  82.3% Transfusing   3.35 MiB/s 285.99 KiB/s│
│ ✓ Full bag       (1) ││fedora-workstation-43.iso    2.10 GiB ━━━━━━━━━━━   0.7% Transfusing   5.35 MiB/s 456.75 KiB/s│
│ ⇅ Active         (3) ││sintel-4k                    4.00 GiB ━━━━━━━━━━━  29.5% On ice                               │
│ · Inactive       (4) ││tears-of-steel-4k            6.54 GiB ━━━━━━━━━━━   1.8% Hemorrhage                           │
│ ⧗ Clotted        (1) ││ubuntu-26.04-desktop-amd64   5.88 GiB ━━━━━━━━━━━  49.0% Blood test                           │
│ ⟳ Blood test     (1) ││                                                                                              │
│ … Triage         (0) ││                                                                                              │
│ ■ On ice         (1) ││                                                                                              │
│ ✗ Hemorrhage     (1) ││                                                                                              │
│ Categories           ││                                                                                              │
│ ≡ All            (7) ││                                                                                              │
│ - Uncategorized  (0) │╰──────────────────────────────────────────────────────────────────────────────────────────────╯
│ • linux          (4) │╭ General │ Trackers │ Peers │ Content │ Pieces │ Vitals ──────────────────────────────────────╮
│ • movies         (3) ││━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━  82.3%│
│ Tags                 ││                                                                                              │
│ ≡ All            (7) ││Status      Transfusing (Downloading)       Name        debian-13.2-amd64-netinst.iso         │
│ - Untagged       (4) ││Transfused  620.17 MiB of 754.00 MiB        Save path   ~/Downloads                           │
│ # 4k             (2) ││Donated     96.76 MiB   ratio 0.16          Info hash   aad967c7f345053ebd2b5e8045923f9730c767│
│ # iso            (1) ││Speed       ↓ 3.35 MiB/s   ↑ 285.99 KiB/s   Category    linux                                 │
│ # open-movie     (1) ││ETA         39s                             Tags        -                                     │
│ Trackers             ││Peers       14 donors, 36 connected                                                           │
│ ≡ All            (7) ││                                                                                              │
│ - Trackerless    (0) ││                                                                                              │
╰──────────────────────╯╰──────────────────────────────────────────────────────────────────────────────────────────────╯
 F1 Help  ^P Commands  F2 Add  F4 Pause             DHT: 315 nodes │ ↓ 8.70 MiB/s (23.96 MiB) │ ↑ 1.04 MiB/s (3.12 MiB) 
```

<div align="center"><sub><b>The ward</b><br>Filters on the left, the transfer list, and the details of the torrent under the cursor. Seven demo torrents, one in every state.</sub></div>

---

## 🔮 The Vibe

A torrent client is a blood bank: you take what the swarm gives and give back
what you can. Transfusion is a terminal client in the spirit of qBittorrent -
sidebar filters, a transfer list, details tabs, F-keys - lit in synthwave neon.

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

### 🖱️ Everywhere
- F-keys, vim keys and the mouse, with the wheel
- Resizes down to tiny terminals without falling over

---

## 🛣️ The road ahead

1. **Plasma** - bencode, .torrent parsing, the info-hash, rechecking data on disk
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

`transfusion --version` prints the version.

Linux is tested. macOS (Apple Silicon) and Windows are targets from the start,
but have not been run yet.

### 📁 Layout

| Path | What |
|------|------|
| `src/model/` | The contract between interface and engine: snapshots in, commands out |
| `src/demo/` | The demo engine the interface runs on for now |
| `src/ui/` | The interface: state, keys, drawing, themes |
| `spikes/` | Phase 0 experiments: network, disk, hashing, HTTP |
| `vendor/batatui/` | Batatui, vendored with a Windows console fix ([VENDORED.md](vendor/batatui/VENDORED.md)) |

---

## 🙏 Credits

- **[Batatui](https://github.com/orhun/batatui)**, the Ratatui port to Blood, under the MIT license
- The themes come from **[fm84](https://github.com/coltwillcox/fm84)**

---

## 📜 License

MIT - see [LICENSE](LICENSE).
