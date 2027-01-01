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

**Version 0.17.0** ▀▄▀▄ *First Draw Edition*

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
<td align="center" valign="top" width="50%"><img src="images/screen-options.png" width="380"><br><sub><b>F11 - Options</b><br>Theme, background, progress, key hints and removal, each changed in place with <code>&larr;</code>/<code>&rarr;</code>.</sub></td>
</tr>
<tr>
<td align="center" valign="top" width="50%"><img src="images/screen-content.png" width="380"><br><sub><b>Content</b><br>Big Buck Bunny's files, the poster skipped with Space, so its size leaves the torrent's.</sub></td>
<td align="center" valign="top" width="50%"><img src="images/screen-pieces.png" width="380"><br><sub><b>Pieces</b><br>Debian's piece map: what it has, what is on the way, what is missing, and what nobody has.</sub></td>
</tr>
<tr>
<td align="center" valign="top" width="50%"><img src="images/screen-vitals.png" width="380"><br><sub><b>Vitals</b><br>Debian on the heart monitor: each beat as tall as its speed was then, 160 BPM while it seeds.</sub></td>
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

*The interface, on the real engine: add a .torrent and it downloads.*

### 🗂️ The ward
- **Sidebar filters** by status, category, tag and tracker, combined as in qBittorrent, with counts
- **Categories and tags** (`e`): a category has a folder of its own, which the Add dialog fills in when one is chosen (↑↓, Ctrl+O for a list of them, or typed new), and which a torrent's files can move to when it changes category; tags are free words, any number each, given and taken away across marked torrents. In both the Add dialog and `e`, Ctrl+O on Category lists the categories to choose from. A category in the sidebar is renamed, given a folder or removed with `e` or its right-click menu, and a new, empty one is made with **New category** in any category's right-click menu, the Categories heading's, or the palette; categories are kept in `config.toml`, a torrent's own in `session.txt`
- **Transfer list** sorted by any column, by key or header click; columns drop as the window narrows, the name never
- **Blood bag progress**: each torrent fills an IV bag in eighths of a cell; while it downloads, the blood runs dark to arterial red in Transfusion, magenta to cyan in the neon themes. Plain bars by default; F11's Progress row turns the bags on
- **Donor card** (`b`): everything given and taken since the first run, kept between runs; awards at 1, 10, 50, 100, 500 and 1024 GiB donated, as for blood donors, with a bag filling toward the next; the best speeds as arcade high scores
- **Triage POST screen** (off until F11's Startup screen row turns it on): Transfusion starts like an old PC, its BIOS named, the plasma (every torrent's data) counted up in 64 MiB steps, then the donors typed one by one with their status; any key or click skips it, and Del opens F11, as SETUP
- **RSS feeds** (R): RSS 2.0, RSS 1.0 and Atom feeds, each read when added and every half hour after (or as F11 or `every` under `[rss]` says, 15 minutes to 12 hours; five minutes after a failure); the dialog lists the feeds on the left and the chosen one's items on the right, with size and date, and Enter on an item opens the Add dialog with its magnet or .torrent link. F5 reads them all again; the addresses are kept as `[rss]` in `config.toml`. The line under the pointer is lit, apart from the chosen one
- **RSS download rules** (e in the RSS dialog): a feed item whose title a rule takes is added by itself, once (remembered across runs in `rss-taken.txt`), with the rule's category, folder and start-paused box. Must contain and Must not contain are words in any case: spaces mean all of them, `|` means either side, and an empty Must contain takes everything. Ctrl+O on a rule's Category lists the categories, and on its Save path browses for a folder. The dialog shows what each rule takes from the feeds now; at most ten items a read are added, and rules are kept as `[[rss.rules]]`
- **Phone link** (Alt+Shift+Q): a QR code of a one-time address on the local network, where a phone's browser sends a magnet link or a .torrent file (up to 10 MiB) to the Add dialog, to be confirmed with Enter at the computer; nothing listens until asked, and it stops after one, after five minutes, or when the dialog closes
- **Columns** shown, hidden and reordered with `v` or a right-click on the header; the line under the pointer lights up
- **Toolbar** in the title row, after the version: Add, Resume, Pause, Remove, Recheck, Limits, Alt (lit while the alternative limits are on) and RSS, each a click for its key; buttons that act on torrents dim when none is selected. A short window shows icons only, then fewer. F11's Toolbar row shows icons only or hides it (`[ui] toolbar`). The key hints in the status bar, the details tabs and the keys at the foot of each dialog are clickable too (as is each dialog's input field, which a click on it or its label focuses, and each checkbox and ◂ choice ▸, which a click ticks or steps as Space does), and the one under the pointer lights up, as does a sidebar filter (lit only: a click chooses it)
- **Context menus**: a right-click on a transfer (or the Menu key, or Shift+F10) opens its menu: resume, pause, recheck, remove, category and tags, limits, sequential, first and last pieces and super seeding (ticked when on), its queue place, and copying its name, magnet link or info hash (OSC 52, so it works over SSH where the terminal allows it); each entry does what its key does, and the one under the pointer lights up. A marked row keeps the marks, so the menu acts on all of them. A right-click on a sidebar filter chooses it and offers to pause or resume everything it shows; a category's menu edits or removes it, a tag's takes it off its torrents. In the details, a file's menu sets its priority, a tracker's announces to it now or copies its URL, and a peer's blocks it until Transfusion quits (every port of its IP, in every torrent, IP filter or not) or copies its address. **Reannounce now** (row menu, palette, or one tracker's menu) asks the trackers again without waiting out their interval
- **Marks** with Space or Insert, so pause, resume, recheck and remove act on many at once; Ctrl+A marks all
- **Find by name** with Ctrl+S or `/`

### 🔬 Details
- **General**, **Trackers**, **Peers**, **Content**, **Pieces** (a map, with pieces nobody has in red) and **Vitals** (a heart monitor: the beats grow with the speed, the BPM climbs from 60 at rest to 180, and the line flatlines in red when no peer is connected)
- **File priorities** from the Content tab: skip, low, normal, high

### 💉 Dialogs
- **Add** a magnet, info hash, .torrent file or a .torrent's http(s) URL (fetched on the worker tasks, up to 10 MiB; one that fails is an error row saying why) - or just paste a magnet or URL anywhere; Ctrl+O on its Category field lists the categories to choose from, and on its Save to field browses for the folder
- **Remove**, with or without the files
- **Speed limits** (F9), normal and alternative, switched with `t`, and per torrent (`L`)
- **Command palette** (Ctrl+P): every action, filter, tab, sort and theme, found by typing; the line under the pointer lights up
- **Options** (F11), in sections listed down the left (Appearance, Behavior, Downloads, Queue, Speed, Connection, Privacy; Tab or PgDn/PgUp moves between them, a click on one opens it, ↑↓ go on from one to the next, and a dot marks those with a row changed): 19 themes, the terminal's own background, blood bags or plain bars, square or rounded corners, key hints, the toolbar (with labels, icons only, or off), what the status bar shows (port, DHT, each direction's speed and total, in a checklist of its own), confirmation before removing and before quitting, the IP filter on or off, preallocating files, uTP on or off, the listening port (automatic, or typed in; ←→ step it), the network interface connections go by (any, or each listed, by name and address), encryption, port forwarding, the DHT, local peers and peers per torrent (10 to 200, 40 by default), the folder torrents are saved in when none is given (browsed for; Downloads by default), the details panel, and rows that open the columns, the speed limits (F9), the alternative limits' schedule and Automation (F7), coming back to F11 when they close; whether added torrents start paused (F2's switch starts that way, and so do the watched folder's), how often RSS feeds are read, peer exchange, and a row that makes Transfusion open magnet links (as `transfusion register` does); the row under the pointer lights up, and a click changes it. A dot marks each row changed from its default, which shows under the list; `r` puts the row back, `R` twice puts them all back
- **Settings kept** in `config.toml` - options, automation, columns, sort and the details panel - in `~/.config/transfusion/` on Linux, `~/Library/Application Support/transfusion/` on macOS, `%APPDATA%\transfusion\` on Windows; written as soon as a change is done (a dialog closed, a sort or column changed), so a crash keeps them

### 🖱️ Everywhere
- F-keys, vim keys and the mouse, with the wheel
- Resizes down to tiny terminals without falling over
- **Languages**: fm84's 23: English, Serbian (Latin and Cyrillic), Turkish, Norwegian Bokmål, German, Italian, Greek, French, Slovenian, Croatian, Macedonian, Hungarian, Slovak, Czech, Polish, Swedish, Spanish, Brazilian Portuguese, Dutch, Danish, Irish, Romanian and Bulgarian, picked from `LANGUAGE`, `LC_ALL`, `LC_MESSAGES` and `LANG` or chosen in F11; translations live in `lang/*.lang` (fm84's format), and `tools/lang.py` builds them in

### 🧪 The first of the engine
- **Create Torrent** (Ctrl+N): a .torrent of a file or folder (typed, or picked with Ctrl+O in a browser that shows every file; Space there shares a whole folder), with trackers, web seeds, a comment, the piece size, the format (BitTorrent v1, v2 or a hybrid of both; `create --v2` and `--hybrid` on the command line) and the private flag; it hashes on a worker with a progress bar (Esc hides the dialog, hashing goes on), is written beside the data unless told otherwise, and seeds at once from where the data is
- **Open Torrent** (F3 or Ctrl+O): a browser for .torrent files, folders first, with a preview of the one under the cursor (name, size, files, trackers, private or not) and why a broken one will not load; type to filter, Space to mark several, the mouse to click and double-click (the line under the pointer is lit; the cursor and preview stay until a click); it opens where it was left
- **In the interface**, `a` adds a .torrent file: it is checked against what is already in the save path, then downloaded, with live speeds, peers, pieces, files and trackers in the details; pause, resume, recheck and remove (with or without its files) work on it
- Torrents are kept next to `config.toml`, in `torrents/`, and come back on the next start, checked again, paused or not as they were
- **One at a time**: a second Transfusion started for the same settings folder, from any terminal, hands the link or .torrent file it was given to the one running, which opens it in the Add dialog (and rings the terminal's bell), and exits; without one it says one is already running and exits, as two would share its torrents, their files and `config.toml`. It holds a lock on `transfusion.lock` there, which the system lets go of however Transfusion ends, so a crash leaves nothing to clean up (locks on network-mounted home folders may not hold)
- Announces run on worker tasks, so a dead tracker never freezes the interface, and quitting never waits for one
- **Donating**: finished torrents keep seeding; peers that come to us (port 6881, or the next free one, or the one set in F11, over IPv4 and IPv6) are routed to their torrent by its info-hash; every ten seconds the interested peers that give us most (or, seeding, take most) are unchoked, plus one at random every thirty
- **Speed limits** (F9), normal and alternative, hold both ways, shared between the running torrents; the alternative ones can switch on by themselves on a schedule (hours and days, local time), and a switch by hand holds until the next change. A torrent can have limits of its own (`L`, for the marked torrents or the one under the cursor), kept between runs and shown in the General tab; the global limits still apply on top
- **BitTorrent v2** (BEP 52): v2-only .torrent files are read (the file tree, each file on pieces of its own, piece layers checked against each file's root) and their pieces verified by SHA-256 Merkle roots, on arrival and in a recheck; peers, trackers and the DHT know them by the first 20 bytes of the v2 info-hash, and the General tab shows the whole of it. Hybrid torrents join both their swarms: announced to trackers, the DHT and the local network under the v1 info-hash and the v2 one, greeting each peer by the name it was found by, and answering v2 peers' hash requests; their pieces are checked by SHA-1. v2-only magnet links (`xt=urn:btmh:`) work too: the info dictionary is checked by its SHA-256, and each file's piece layer is fetched with BEP 52's hash requests and proven against the file's root before anything downloads; we answer other peers' hash requests the same way
- **Magnet links** with trackers: the info dictionary is fetched from peers (BEP 9 and 10), checked against the info-hash, and kept as a .torrent; Transfusion gives its own to peers that ask
- **DHT** (BEP 5): peers without trackers, so magnets without them and bare info-hashes work too; on the same port as TCP, its nodes kept between runs, the count in the status bar; not for private torrents. Peers that run a DHT too are told our node's port, and the nodes they name are asked to join the table. F11 (Privacy) or `dht` under `[peers]` turns it off, and uTP with it
- **uTP** (BEP 29): peers are dialled over uTP first, on the DHT's UDP port, and over TCP if that gets no answer in eight seconds; peers that come to us over uTP are taken in like those over TCP, encrypted or not. Its congestion control is LEDBAT: it backs off as soon as the delay rises, so it gives way to the rest of the household's traffic. IPv4 peers only, while the DHT runs. F11's uTP row (or `utp` under `[peers]` in config.toml) turns it off, leaving TCP alone; the Peers tab marks uTP peers with P, as qBittorrent does
- **A network interface of its own** (a VPN's, say; F11's Network interface row, or `interface` under `[peers]` in config.toml, by name or IPv4 address): every socket is bound to it, peers, trackers, the DHT, local peers, RSS feeds and web seeds alike. On Linux by name (SO_BINDTODEVICE), on macOS by its number (IP_BOUND_IF), on Windows by its address. It is a kill switch too: while the interface is down or gone nothing is sent at all, every connection and listening socket is closed and the status bar says so in red, and all of it opens again, on the same port, once the interface is back, a VPN reconnecting included. The port is mapped by that interface's own gateway (Proton VPN's port forwarding, at 10.2.0.1, speaks NAT-PMP): a VPN picks the outside port itself, so Transfusion moves to it and tells the trackers, and asks again at half the lease it is given
- **Local peers** (BEP 14, Local Service Discovery): running torrents are announced on the local network every five minutes, and peers there that announce the same ones are dialed, no tracker needed; it shares port 6771 with other clients on the machine (not on Windows, where it needs the port to itself); never for private torrents. F11 (Privacy) or `local_peers` under `[peers]` turns it off
- **Encryption** (MSE/PE): connections are encrypted first (RC4 after a Diffie-Hellman handshake), falling back to plain text for peers that hang up on it; peers that come to us may use either; the Peers tab marks encrypted ones with E. F11 (Privacy) or `encryption` under `[peers]` chooses: prefer encrypted (the default), require it (plain peers are turned away), or plain first
- **Fast Extension** (BEP 6), with peers that have it too: what we have is said in one message (Have All or Have None) when a bitfield is not needed, a request that will not be served is refused out loud rather than left hanging, and each peer is allowed ten pieces it may ask for while we choke it (BEP 6's set for its address, so coming back from the next address over gets it no more), so a new peer gets going before it is unchoked; the same from its side, as long as it lets us
- **IP filter**: a block list in eMule `.dat` or PeerGuardian `.p2p` form (not compressed): Enter on F11's IP filter row types or browses for it (Ctrl+O) and turns it on or off, ← → switch it, and the row shows its ranges and how many peers it kept away; kept as `[ip_filter]` in `config.toml`. Peers from trackers, the DHT, peer exchange and the local network are left out before they are dialed, peers already connected are let go when it is turned on, and peers that dial in are hung up on before their handshake. IPv4 and IPv6 ranges both work, and an IPv4 address written as IPv6 (`::ffff:1.2.3.4`) is checked against the IPv4 ranges
- **Tracker scrape** (BEP 48 over HTTP, BEP 15 over UDP): each tracker that takes scrapes is asked for its counts ten seconds after a torrent comes and every half hour after, paused and queued torrents too, so the Trackers tab shows seeds, peers and how many have downloaded it (the new Downloaded column) without announcing; run on the worker tasks, a tracker that does not answer changes nothing shown
- **Peer exchange** (BEP 11): peers tell each other of more peers once a minute, so a swarm keeps growing between announces; not for private torrents. F11 (Privacy) or `pex` under `[peers]` turns it off
- **Port mapping**: the router is asked to forward the port, by NAT-PMP or else UPnP, at start and every twenty minutes; the status bar says whether it is open. F11 (Connection) or `port_forwarding` under `[peers]` turns it off, for a port forwarded by hand; a mapping made already lapses within the hour
- **Queueing**: only so many torrents download, seed, and run at once (3, 3 and 5, set in F11); the rest wait as Triage, in the order of the `#` column; Ctrl+Up/Down (or K/J) and Ctrl+Home/End move them
- **Sequential download** and **first and last pieces first**, per torrent, from the command palette (Ctrl+P)
- **Super seeding** (BEP 16), per torrent, from the command palette: once a torrent is whole, a peer that connects is shown one piece at a time, the rarest, and the next only once it has that one, so a first seed sends each piece out about once and the swarm spreads it; turned off, those peers are told of the rest. Never for a torrent still downloading; kept between runs
- **Web seeds** (BEP 19): a torrent's `url-list` servers send whole pieces over HTTP or HTTPS alongside peers, by byte ranges of its files (up to four seeds, three pieces at once); checked like any piece, counted in the speed and held to the limits, a seed that fails left longer each time; listed in the Trackers tab as Web, with what each sent or why not
- **Preallocation** (off until F11's Preallocate files row turns it on): a torrent's files get their full size once it is checked, before their pieces come, skipped files left out; on Linux the space is reserved (`posix_fallocate`), so a full disk is the torrent's error at once, not partway through; elsewhere the files are extended. Kept as `[downloads]` in `config.toml`
- **File priorities** in the Content tab: skipped files are never fetched and do not count toward size or progress, high ones come first; kept between runs
- **Automation** (F7): a finished download moves to another folder (a rename, or a copy to another drive), then a command of yours runs, with `%N` its name, `%F` its file or folder, `%D` that folder, `%I` the info-hash and `%Z` the size, passed safely to `sh -c` (or `cmd /c`); and a watched folder's .torrent files are added, then renamed `.torrent.added`. Moves and commands run on the worker tasks, so a slow copy never freezes the interface. Ctrl+O on either folder browses for it
- **`transfusion LINK`** or **`transfusion FILE.torrent`** - opens the interface with a magnet link, a .torrent file's address or a .torrent file in the Add dialog (a relative path is taken from the folder it was started in); if Transfusion is running already, the link goes to it instead
- **`transfusion register`** - makes Transfusion what opens magnet links and .torrent files, from a browser or a file manager, for this user (`unregister` undoes it): on Linux a desktop entry made the default with `xdg-mime`, run in a terminal, with the icon put in the user's `icons/hicolor` folder; on Windows keys under `HKEY_CURRENT_USER`; on macOS `Transfusion.app` from the download (macOS gives links only to an app), which opens Terminal. F11's Magnet links row (Behavior) does the same from inside, Enter to set it up and ← to undo it
- **`transfusion interfaces`** - the network interfaces Transfusion can be bound to, by name and IPv4 address (on Windows by address), marking those that are down or have no address
- **`transfusion info FILE.torrent`** - name, info-hash, size and pieces, privacy, trackers by tier, web seeds and files
- **`transfusion create PATH`** - a new `.torrent` of a file or folder: trackers (`-t`, one tier each; none makes it DHT only), web seeds (`-w`), a comment (`-c`), private (`-p`), the piece size (`-s` KiB, else about 1500 pieces); it is read back and described when written
- **`transfusion check FILE.torrent DIR`** - the Blood test: which pieces are already in `DIR`, file by file, hashed on every core; exits 0 if all are there, 3 if some are missing
- **`transfusion get FILE.torrent DIR`** - a real download: finds peers through the trackers, takes blocks from many peers at once, rarest piece first with an endgame at the end, checks every piece's hash before it is written, and picks up where it left off; exits 0 when complete, 4 if no one was left to ask
- **`transfusion announce FILE.torrent`** - asks its HTTP and UDP trackers for peers and shows what they say
- **`transfusion peers FILE.torrent`** - meets some of its peers at once: their clients, which pieces they have, and whether they would send
- Reads what real torrents get wrong (unsorted keys, odd numbers, old non-UTF-8 names) and says so
- The info-hash is taken of the `info` bytes exactly as written, never of a tidied copy
- File names from strangers are made safe: `..` is refused, `/` and, on Windows, `<>:"\|?*`, `CON`, `NUL.txt` and friends are rewritten, and files that would land on each other are kept apart

---

## 🛣️ The road ahead

1. ~~**Plasma** - bencode, .torrent parsing, the info-hash, rechecking data on disk, network groundwork~~ done
2. ~~**First donation** - trackers (HTTP and UDP), the peer wire, downloading and seeding a real torrent~~ done
3. ~~**The ward on the real engine** - this interface, with resume data~~ done
4. ~~**Magnets and the swarm** - magnet links, peer exchange, DHT, protocol encryption~~ done
5. ~~**qBittorrent parity** - queueing, sequential download, port mapping, scheduler, creating torrents, moving when done, a watch folder, a command when done, an IP filter, web seeds, RSS feeds and download rules~~ done
6. ~~**Synthwave theatrics** - an EKG for vitals, a blood bag for progress, a donor card, a POST screen, a phone link~~ done
7. **Release** - ~~languages (fm84's 23)~~, binaries for Linux, macOS and Windows
8. **The rest of the swarm** - ~~IPv6, local peers, super seeding, preallocation, the Fast Extension, DHT ports between peers, tracker scrape, uTP, BitTorrent v2~~

---

## 🎹 Keybindings

F1 lists them all inside Transfusion.

| Key | Action |
|-----|--------|
| `F1` / `?` | Help |
| `Ctrl+P` | Command palette |
| `F2` / `a` / paste | Add a torrent |
| `F3` / `Ctrl+O` | Open a .torrent file from a folder (also `Ctrl+O` in Add; on a folder field, here or in `e`, a category's dialog or an RSS rule, a folder for it) |
| `Ctrl+N` | Create a torrent from a file or folder |
| `Alt+Shift+Q` | Phone link: send a torrent from a phone |
| `R` | RSS feeds: read them and download from them |
| `F4` / `p` | Pause (on ice) |
| `F5` / `s` | Resume |
| `F6` / `c` | Recheck (blood test) |
| `F8` / `Del` / `d` | Remove (`D` or `Shift+Del`: with files) |
| `F7` | Automation: move when done, watch folder, command |
| `F9` / `t` | Speed limits / alternative limits on or off |
| `L` / `l` | Speed limits of their own for the selected torrents |
| `e` / `E` | Category and tags of the selected torrents; on a category in the sidebar (or from its right-click menu), edit or remove it |
| `F11` | Options |
| `v` / `V` | Columns |
| `Menu` / `Shift+F10` / right-click | The selected transfer's menu |
| `b` | Donor card |
| `Ctrl+S` / `/` | Find by name |
| `Space` / `Insert` | Mark rows; `Esc` clears |
| `Tab` / `Shift+Tab` | Filters, transfers, details |
| `↑` `↓` / `j` `k` | Move |
| `←` `→` / `[` `]` | Details tabs |
| `<` `>` / `r` | Sort by another column / reverse |
| `i` / `Enter` | Show or hide details |
| `q` / `Q` / `F10` | Quit (asks first, unless F11 says not to; `Ctrl+C` quits at once) |

---

## 🔧 Building

Transfusion needs the **Blood** toolchain; `workspace.blood` pins the version
(0.0.25).

```sh
blood run                                   # start it
TRANSFUSION_DEMO=1 blood run                # start it on the demo engine
blood build transfusion.main -o transfusion # build a binary
blood test                                  # run the tests
blood lint                                  # check the style
```

`transfusion --version` prints the version, `transfusion --help` the commands.

### 📚 Documentation
- [doc/INSTALL.md](doc/INSTALL.md) - the archives, where to put them, macOS's and Windows's warnings about an unsigned program, the port, building
- [doc/transfusion.1](doc/transfusion.1) - the man page: `man ./doc/transfusion.1`; in a release archive it is `doc/transfusion.1`
- [CHANGELOG.md](CHANGELOG.md) - what each release brought

### 📁 Layout

| Path | What |
|------|------|
| `src/model/` | The contract between interface and engine: snapshots in, commands out |
| `src/engine/` | The engine behind the interface: torrents, rechecks, downloads, tracker workers, kept between runs |
| `src/demo/` | The demo engine: seven pretend torrents for screenshots and a look around |
| `src/ui/` | The interface: state, keys, drawing, themes, menus, the toolbar and the status bar |
| `src/config/` | Settings in `config.toml`, in each platform's folder |
| `src/i18n/` | Languages: the lookup, plural forms, the locale; `langs.blood` is generated from `lang/` |
| `lang/` | Translations in fm84's `.lang` format; `sr-cyrl.lang` is made from `sr.lang` by `tools/lang.py` |
| `src/bencode/` | Bencode: a lenient reader that keeps every value's bytes, a canonical writer |
| `src/meta/` | .torrent files: pieces, files, trackers, safe names, the info-hash; magnets; making new ones |
| `src/storage/` | Data on disk: recheck, writing checked pieces into their files, and preallocating them |
| `src/net/` | Network groundwork: message framing, socket calls with deadlines, sockets for the event loop, addresses, DNS, port mapping, the IP filter, local peer discovery, the phone link's QR codes and page, handing links to the Transfusion already running, uTP, the network interfaces and binding to one |
| `src/platform/` | The only calls to the libc layer (`std.os`) beyond socket handles, each for what `std.sys` does not offer yet: the address of a peer that dialed in, sharing the local-peers port, and reserving disk space (`posix_fallocate`) |
| `src/tracker/` | Trackers: HTTP and UDP announces and scrapes, compact peer lists |
| `src/rss/` | RSS and Atom feeds: a lenient reader of their items and links, and the download rules |
| `src/peer/` | The peer wire: handshake, messages, bitfields, client names, meeting a peer |
| `src/dht/` | The DHT: its messages, the routing table, and the node that answers queries and looks up peers |
| `src/download/` | The swarm: the piece picker, the session that downloads from and seeds to many peers in one loop, and web seeds |
| `src/register.blood` | `register`: making Transfusion what opens magnet links and .torrent files on Linux and Windows |
| `src/cli.blood` | The command line: a link or .torrent file to open, `info`, `check`, `get`, `announce`, `peers`, `create`, `--help`, `--version` |
| `spikes/` | Phase 0 experiments: network, disk, hashing, HTTP |
| `vendor/batatui/` | Batatui, vendored with a Windows console fix, Alt keys and hover ([VENDORED.md](vendor/batatui/VENDORED.md)) |
| `macos/` | Transfusion.app: the Swift launcher that takes magnet links and .torrent files from macOS, and its `Info.plist`; built by `tools/macos_app.sh` |
| `images/` | The screenshots, and the icon: `icon.svg` and `icon-small.svg`, made into the Windows `transfusion.ico` and the macOS `transfusion.icns` by `tools/icon.sh` |

---

## 🙏 Credits

- **[Batatui](https://github.com/orhun/batatui)**, the Ratatui port to Blood, under the MIT license
- The themes come from **[fm84](https://github.com/coltwillcox/fm84)**

---

## 📜 License

MIT - see [LICENSE](LICENSE).
