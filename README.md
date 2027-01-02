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

**Version 0.22.0** ▀▄▀▄ *First Draw Edition*

</div>

---

> ⚠️ **WARNING: PRE-ALPHA SOFTWARE** ⚠️
>
> *It takes and it gives now!*
>
> Add a .torrent file or its URL, a magnet link or a bare info-hash and Transfusion
> fetches it from the swarm, then seeds it. It asks the router to forward
> its port (6881 unless set in F11, TCP and UDP) by UPnP or NAT-PMP; without either, forward
> it by hand so peers can reach you.
> The screenshots show the demo engine: `TRANSFUSION_DEMO=1` runs it.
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
<td align="center" valign="top" width="50%"><img src="images/screen-options.png" width="380"><br><sub><b>F11 - Options</b><br>In sections, each row changed in place with <code>&larr;</code>/<code>&rarr;</code>, and a line saying what it is for.</sub></td>
</tr>
<tr>
<td align="center" valign="top" width="50%"><img src="images/screen-content.png" width="380"><br><sub><b>Content</b><br>Big Buck Bunny's files, the poster skipped with Space, so its size leaves the torrent's.</sub></td>
<td align="center" valign="top" width="50%"><img src="images/screen-pieces.png" width="380"><br><sub><b>Pieces</b><br>Debian's piece map: what it has, what is on the way, what is missing, and what nobody has.</sub></td>
</tr>
<tr>
<td align="center" valign="top" width="50%"><img src="images/screen-vitals.png" width="380"><br><sub><b>Vitals</b><br>Debian on the heart monitor: each beat as tall as its speed was then, 160 BPM while it seeds.</sub></td>
<td align="center" valign="top" width="50%"><img src="images/screen-add.png" width="380"><br><sub><b>Paste a magnet</b><br>Anywhere: the Add dialog opens with it, the save path and a start-paused box below.</sub></td>
</tr>
<tr>
<td colspan="2" align="center" valign="top"><img src="images/screen-stacked.png" width="300"><br><sub><b>Upright</b><br>On a screen taller than wide: the filters in a band over the list, two lines to a torrent, the details below.</sub></td>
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

*The interface, on the real engine: add a .torrent and it downloads.*

- **Adds** .torrent files, their URLs, magnet links and bare info-hashes, then downloads and seeds them
- **The swarm**: HTTP and UDP trackers with scrape, the DHT, peer exchange, local peers, uTP, encryption, the Fast Extension, web seeds, BitTorrent v2 and hybrid torrents, IPv4 and IPv6
- **qBittorrent's tools**: categories and tags, queueing and force start, set location, renaming, editing trackers, speed limits (alternative ones on a schedule, and per torrent), seeding limits, sequential download, super seeding, file priorities (chosen when adding, too), an IP filter, RSS feeds with download rules, moving when done, a watched folder, a command when done, creating torrents
- **The network**: port mapping (NAT-PMP or UPnP), a listening port of your choice, and binding to one network interface (a VPN's) as a kill switch
- **The disk**: preallocation, and a hard disk spared: a read cache with piece suggestions, seeding and writing in disk order, torrents taking turns at a disk, files kept open, upload slots
- **The interface**: sidebar filters, sortable columns, details tabs (General, Trackers, Peers, Content, Pieces, Vitals), a command palette, context menus, the mouse everywhere, a stacked layout for upright screens, Options (F11) in sections, settings kept in `config.toml`
- **Theatrics**: blood bag progress, a heart monitor, a donor card, a POST screen, a phone link by QR code; 19 themes and 23 languages
- **The command line**: `info`, `create`, `check`, `get`, `announce`, `peers`, `interfaces`, and `register` to open magnet links and .torrent files

The whole list: **[doc/FEATURES.md](doc/FEATURES.md)**.

---

## 🎹 Keys

| Key | Action |
|-----|--------|
| `F1` / `?` | Help: every key |
| `Ctrl+P` | Command palette |
| `F2` / `a` / paste | Add a torrent |
| `F4` / `F5` | Pause / resume |
| `F8` / `Del` | Remove |
| `F9` / `t` | Speed limits / alternative limits on or off |
| `F11` | Options |
| `q` / `F10` | Quit |

All of them: [doc/KEYBINDINGS.md](doc/KEYBINDINGS.md).

---

## 🔧 Building

Transfusion needs the **Blood** toolchain (0.0.25, pinned in `workspace.blood`).

```sh
blood run                                   # start it
TRANSFUSION_DEMO=1 blood run                # start it on the demo engine
blood build transfusion.main -o transfusion # build a binary
```

`transfusion --version` prints the version, `transfusion --help` the commands.

### 📚 Documentation
- [doc/FEATURES.md](doc/FEATURES.md) - everything it does, in detail
- [doc/KEYBINDINGS.md](doc/KEYBINDINGS.md) - every key
- [doc/INSTALL.md](doc/INSTALL.md) - the archives, where to put them, macOS's and Windows's warnings about an unsigned program, the port, building
- [doc/transfusion.1](doc/transfusion.1) - the man page: `man ./doc/transfusion.1`; in a release archive it is `doc/transfusion.1`
- [doc/DEVELOPMENT.md](doc/DEVELOPMENT.md) - building, testing, the road ahead and the source layout
- [CHANGELOG.md](CHANGELOG.md) - what each release brought

---

## 🙏 Credits

- **[Batatui](https://github.com/orhun/batatui)**, the Ratatui port to Blood, under the MIT license
- The themes come from **[fm84](https://github.com/coltwillcox/fm84)**

---

## 📜 License

MIT - see [LICENSE](LICENSE).
