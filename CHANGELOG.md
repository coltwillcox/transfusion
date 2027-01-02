# 🩸 Changelog

All notable changes to Transfusion will be documented in this file.

*The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).*

---

## [Unreleased]

## [0.22.0] - 2027-01-02

### ✨ Added
- 🔁 **Disk turns** - torrents seeding from one disk take turns reading it (a quarter of a second each at most, while they read), so a hard disk's head is not pulled between their files; the others serve what they keep in memory meanwhile. A torrent alone on its disk reads as it likes. F11's Disk turns row turns it off (`disk_turns` under `[downloads]`)
- 💬 **What each option is for** - F11 says in a line, under the rows, what the row under the cursor does

### 🐛 Fixed
- 🌐 **Web seed piece lost on pause** - a piece a web seed was fetching when its torrent was paused was never asked for again, so a torrent with only web seeds stopped short of done
- 📦 **Web seed piece written mid-move** - a piece a web seed sent while a torrent's files were being moved could be written into the folder they were leaving; it is now asked for again once they are in place
- 🎚️ **One upload slot served two** - with Upload slots at 1, a random peer was unchoked beside the best one; now only the best is
- 💾 **Read cache idle for big pieces** - when a torrent's share of the cache was smaller than one of its pieces (4 MiB pieces, or many torrents seeding at once), every block was read on its own; now stretches of half the share are read

## [0.21.0] - 2027-01-02

### ✨ Added
- 💾 **Read cache** - seeding reads each piece from disk once, in one go, and serves its blocks from memory, so a hard disk's head no longer jumps for every 16 KiB block; pieces just downloaded are kept too. F11's Read cache row sets its size (32 MiB by default, shared by the torrents uploading; `disk_cache` under `[downloads]`), and once it has served, the share of blocks sent from memory this run (kept when a torrent is rechecked or removed)
- 💡 **Piece suggestions** (BEP 6) - peers that speak the Fast Extension are told of each piece just read into memory, so they ask for it while it costs no read; F11's Piece suggestions row turns it off (`suggest` under `[peers]`)
- 🎚️ **Upload slots** - F11's Upload slots row sets how many peers each torrent uploads to at once (4 by default, 1 to 20 there, up to 50 in `config.toml` as `upload_slots` under `[peers]`); fewer spares a hard disk, with fewer pieces read at once

### 🛠️ Changed
- 📂 **Files kept open while seeding** - a torrent's files stay open while its peers are served (eight at most), rather than opened and closed for every block, so the system's read-ahead can help; they are closed when no one is served, and before a file is renamed or the torrent moved
- ✍️ **Writes in batches** - checked pieces are held in memory (4 MiB at most, a second at most) and written together, in order on disk, by files kept open, so downloading to a hard disk sweeps once instead of seeking for every piece; the last pieces of a torrent are written at once, and all of them before it is paused, moved or removed
- 🧭 **Seeding in disk order** - of the blocks a peer waits for, those in memory go first, then the one in the next piece on from the last read, so a hard disk's head sweeps one way instead of jumping back and forth

## [0.20.0] - 2027-01-01

### ✨ Added
- 📱 **Layout for upright screens** - F11's Layout row stacks the filters, the list and the details on a screen taller than wide (Automatic, the default), or always, or never (`layout` under `[ui]`). Stacked, the filters are a band over the list: a click on a status chooses it, and Tab or a click under the statuses drops all the filters down over the list (Enter or Esc puts them away). When the columns shown do not fit, each torrent takes two lines: its name and status, then its progress, speeds, ETA and the rest that fit. The details take two fifths of the height; General puts its two halves in one column, and the tabs are cut short when their names do not all fit. The status bar takes a second row for the speeds when they and the key hints do not fit in one
- 📐 **Dialogs on narrow screens** - a dialog's keys that do not fit go on a second line, F11 puts its sections in a strip over the rows, and the RSS dialogs put their two lists one over the other

### 🛠️ Changed
- 📊 **Status bar short of room** - what does not fit on its right side is left out, the DHT first, then the port and the upload, instead of all of it

## [0.19.2] - 2027-01-01

### 🐛 Fixed
- 🗂️ **A sidebar filter with nothing left** - filtering by a tag, tracker or category whose last torrent lost it or was removed left the list empty, with nothing lit in the sidebar to say why; now it goes back to All
- 🏷️ **RSS rules and a renamed category** - a rule kept adding to a category's old name after it was renamed or removed, bringing the old one back; now rules follow the rename, or add to none
- 🗑️ **Removing a torrent with its files** - its folders stayed behind, empty; now those it emptied go too (a folder holding anything else stays)
- 🧲 **Removing a magnet before its files were known** - its link stayed behind in the settings folder's `torrents/`, one more file for each
- 📋 **Pasting several lines** - trackers or web seeds pasted one to a line into Create Torrent went into the .torrent file as one address with line breaks in it; now they are a list, and a one-line field (a folder, a command, a link) takes the first line

## [0.19.1] - 2027-01-01

### 🐛 Fixed
- ✏️ **Messages about a renamed torrent** - the status bar named it by its old name (seeded to its limit, could not move, busy, and others) while the list showed the new one
- 🔁 **Adding a torrent already in the list** - it did nothing without a word, after the Add dialog had said it was added; now the status bar says it is in the list already
- 🔎 **Searching in any case** - the torrent search, the palette and a menu's letter jump ignored case only for plain English letters, so "čeština" did not find "ČEŠTINA", and a letter such as č did not jump in a translated menu
- 📰 **RSS rules in any case** - a rule's words matched titles in any case only for plain English letters: "über" did not take "ÜBER"
- ⏹️ **Seeding on past a limit** - a torrent resumed by hand past its seeding limit was paused again at the next start, or when only its speed limits were changed in `L`; now only a changed seeding limit counts again
- ☑️ **The same .torrent added again** - opened again in the Add dialog after Esc, it kept the files unticked last time instead of starting with all ticked
- 📰 **Stepping an RSS interval set in config.toml** - in F11, an interval between the choices (such as 500 minutes) stepped to the wrong one
- ↔️ **Stepping a seeding limit set in config.toml** - in F11, a ratio or time between the choices (such as 1.25) jumped to the wrong end instead of the next one up or down
- 🔢 **`seed_ratio` written as a number** - `seed_ratio = 2` or `1.5` in config.toml, without quotes, was an error, and settings were not saved until it was fixed
- 📡 **A tracker edited to another one's address** - the other one was dropped without being told the torrent had stopped
- 🔠 **Renaming a file by its case only** - on macOS and Windows, which ignore case, "Movie.mkv" to "movie.mkv" was refused as a file there already
- 📏 **The Add dialog's files on a short terminal** - with room for fewer than eight, the cursor could move past the last one shown
- ⏸️ **Waiting for a magnet's files across a restart** - quit before its files were known, a magnet asked to wait downloaded everything on the next start
- 📡 **A magnet waiting for its files** - paused once its files were known, it did not tell its trackers it had stopped, so they kept counting it in the swarm
- 📎 **A .torrent pasted into the Add dialog** - a path pasted or dropped into the open dialog did not list the file's files to choose from
- 📋 **Pasting into a one-line prompt** - a paste into Set location, Add trackers, Edit tracker or Rename did nothing; now it goes in, and a tracker list pasted one to a line goes in side by side

## [0.19.0] - 2027-01-01

### ✨ Added
- ⏹️ **Seeding limits** - stop seeding at a share ratio, after a time, or both, then pause or remove the torrent (F11's Queue section, or `seed_ratio`, `seed_minutes` and `seed_action` under `[queue]`); `L` sets a torrent's own limits, and one resumed by hand past its limit seeds on. What each torrent sent, received and seeded is now kept between runs, so the Ratio column and the General tab count every run
- 📡 **Edit trackers** - add trackers to torrents (row menu, palette or the Trackers tab), and edit or remove one from its menu; kept between runs
- ✏️ **Rename** - `n` gives a torrent another name to be shown by, or in the Content tab renames a file on disk; kept between runs
- ☑️ **Choose files when adding** - the Add dialog lists a .torrent file's files to tick or leave out before it starts; a magnet can pause once its files are known, to choose them first
- ⚡ **Force start** - `S` runs a torrent whatever the queue says, marked F in the # column; again, a resume or a pause puts it back in the queue
- 📂 **Set location** - `m`, the row menu or the palette moves the selected torrents' files to another folder, typed or browsed for

### 🐛 Fixed
- 🎯 **File priorities in hybrid torrents** - a priority set in the Content tab went to the wrong file when pad files came before it (v2 and hybrid torrents pad their files)

## [0.18.0] - 2027-01-01

### ✨ Added
- 🔐 **More options in F11** - encryption (prefer encrypted, require it, or plain first), port forwarding, the DHT and local peers on or off, and peers per torrent (10 to 200), each also under `[peers]` in config.toml
- 📁 **Save folder, details, columns, speed and automation in F11** - the folder torrents are saved in when none is given (browsed for, or `save_to` under `[downloads]`), the details panel, and rows opening the columns, the speed limits, the schedule and Automation, which come back to F11 when closed; a new Speed section holds the limits, the alternative limits and their schedule
- 🧲 **Start paused, RSS interval, peer exchange and magnet links in F11** - added torrents can start paused (F2's switch starts that way, and the watched folder's do), RSS feeds can be read every 15 minutes to 12 hours (`every` under `[rss]`), peer exchange can be turned off (`pex` under `[peers]`), and a Magnet links row does what `transfusion register` does, or undoes it

### 🛠️ Changed
- 📚 **A shorter README** - the full feature list, every key, and the road ahead with the source layout moved to `doc/FEATURES.md`, `doc/KEYBINDINGS.md` and `doc/DEVELOPMENT.md`; release archives carry the first two
- 🗂️ **Options in sections** - F11 lists its rows under Appearance, Behavior, Downloads, Queue, Speed, Connection and Privacy, named down the left; Tab or PgDn/PgUp moves between them, and it now fits a 24-line terminal

## [0.17.0] - 2027-01-01

### ✨ Added
- 🛡️ **Binding to a network interface** - one chosen in F11's Network interface row (a VPN's, say), or named by `interface` under `[peers]` in config.toml (by name or IPv4 address), has every socket bound to it: peers, trackers, the DHT, local peers, RSS feeds and web seeds. While it is down or gone nothing is sent at all, everything is closed and the status bar says so in red; it all opens again, on the same port, when it is back
- 🔀 **Port forwarding through a VPN** - bound to an interface, the port is mapped by its own gateway (NAT-PMP at 10.2.0.1 for Proton VPN); the port the VPN picks is moved to, trackers are told, and the mapping is renewed at half its lease
- 🔌 **Setting the listening port** - F11's Listening port row (typed in, or stepped with ←→) or `port` under `[peers]` in config.toml; used exactly, moved to at once with the DHT, the router and the trackers told. A port held by another program shows in red and is tried again every few seconds
- 🔎 **`transfusion interfaces`** - lists the network interfaces by name and IPv4 address (on Windows by address), marking those that are down or have no address

## [0.16.0] - 2027-01-01

### ✨ Added
- 👥 **Hybrid torrents in both swarms** - a hybrid (v1 and v2 in one) is announced to trackers, the DHT and the local network under its v2 info-hash as well as its v1 one, and peers who know it only by the v2 one (a v2 magnet, a v2-only client) are met, greeted by that name, and answered when they ask for piece layers. A hybrid fetched by its v2 magnet becomes the hybrid once its info comes, kept under its v1 name. Tried against libtorrent both ways

## [0.15.0] - 2027-01-01

### ✨ Added
- 🔌 **uTP** (BEP 29) - peers are dialled over uTP first, on the DHT's UDP port, and over TCP if that gets no answer in eight seconds; peers that come to us over uTP are taken in like those over TCP, through the same encryption handshake. Packets lost, reordered or doubled are put right (selective acks, fast resend after three, timeouts that double); congestion control is LEDBAT, starting in slow start and backing off as soon as the delay climbs past 100 ms, so uTP gives way to other traffic. A peer's bytes wait while its connection has plenty queued. IPv4 peers, while the DHT runs
- 🎛️ **F11's uTP row** - uTP on (the default) or off, kept as `utp` under `[peers]` in config.toml; off, new peers are TCP only and those that come over uTP are turned away. The Peers tab marks uTP peers with P, as qBittorrent does, and the demo's swarm has some; while off, peers dialling us over uTP are turned away with a reset, so they try TCP
- 🌳 **BitTorrent v2** (BEP 52) - v2-only .torrent files download and seed: the file tree is read, each file starts on a piece of its own, every piece layer is checked against its file's root when the torrent is added, and pieces are verified by SHA-256 Merkle roots as they come and in a recheck. Peers, trackers and the DHT know a v2 torrent by the first 20 bytes of its info-hash, as BEP 52 says; the General tab shows the whole of it (for hybrids too, which are still read as v1).
- 🧲 **BitTorrent v2 magnet links** (`xt=urn:btmh:`) - the info dictionary is fetched from peers and checked by its SHA-256 info-hash, then each file's piece layer is asked for with BEP 52's hash requests and proven against the file's root before the download starts; the kept .torrent has them. Other peers' hash requests are answered, so v2 magnet users can fetch from us
- 🛠️ **v2 and hybrid torrents from Ctrl+N** - the Create Torrent dialog's new Format row makes BitTorrent v1 (the default), v2, or a hybrid of both, whose v1 half pads each file out to a piece so either kind of client can join; `create --v2` and `--hybrid` do the same, and `info` shows a v2 torrent's SHA-256 hash and format

### 🐛 Fixed
- 📄 **Empty files** in a torrent were never made, as no piece writes them; they are made when the download is prepared

## [0.14.0] - 2026-12-31

### ✨ Added
- 🩸 **An icon for the Linux desktop entry** - `transfusion register` also puts the icon (images/icon.svg, kept in the program) in the user's `icons/hicolor/scalable/apps`, and the entry names it, so "Open with" lists and app menus show it; `unregister` takes it away. A test keeps the two copies the same

## [0.13.0] - 2026-12-31

### ✨ Added
- 📁 **New category** - an empty category, with a name and a folder, from any category's right-click menu, a right-click on the Categories heading, or the palette; it opens the category dialog empty (titled New Category, no Remove). A name in use, made or only named by torrents, is refused
- ☑️ **Clickable checkboxes, choices and labels** - a click on a dialog's checkbox (Add on ice, Private, Seed it when made, Also delete the files, Use it, the speed limits' two, a rule's Enabled and Add on ice) ticks it and a click on a ◂ choice ▸ (Create's piece size, the schedule's days) steps it, each as Space does; a click on a field's label focuses the field, as one on the field does
- 🏷️ **A category picker in Add, `e` and RSS rules** - Ctrl+O on the Category field of the Add dialog, of Category and Tags (`e`) or of an RSS download rule opens a list of None and every category, the one in the field ticked, under the field; Enter or a click chooses one (and its folder fills Save to, as ↑↓ does), Esc or a click outside goes back to the dialog unchanged. In `e`, when the marked torrents' categories differ and nothing is typed, none is ticked. The footer shows "^O Choose" there, and `e` widens to fit it in every language. Category names in menus are shown as typed, never translated
- 📂 **Browsing for every folder field** - Ctrl+O browses for a folder on the Folder field of New and Edit Category and of Category and Tags (`e`, still asking whether to move the files), and on an RSS rule's Save path, and the folder chosen goes back to that dialog with all else kept; the footer shows "^O Browse" there, and the dialogs widen to fit it
- 📂 **Browsing for Add's Save to** - Ctrl+O on the Add dialog's Save to field opens the folder browser (only folders, Space chooses one) from the folder typed there; the link and the rest of the dialog stay as they were. Elsewhere in the dialog Ctrl+O still opens a .torrent file
- 🎯 **Hover on the sidebar** - the filter under the pointer lights up as the other lists do, without being chosen or moving the cursor; a click still chooses it

### 🐛 Fixed
- 📏 **Menus without key hints** (the category picker, the Categories heading's) cut their longest entry by a letter; they are a column wider now

## [0.12.0] - 2026-12-31

### ✨ Added
- 🍎 **Transfusion.app on macOS** - the macOS download has an app beside the plain binary, as macOS hands clicked magnet links and opened .torrent files only to an app: a small Swift launcher runs Transfusion with the link in a Terminal window, or hands it to the one running (`--hand-off`, hidden). With the icon, ad-hoc signed. The release build checks it through macOS itself: Launch Services takes the app, `open` gives it a magnet link and a .torrent file, and both reach the Transfusion running. The release workflow can also be run by hand, to build and check everything without a release
- 🔗 **`transfusion register` on macOS** - finds Transfusion.app (around the program, through a link on PATH too, or in /Applications or ~/Applications), tells Launch Services about it, and has its launcher ask macOS to make it the default for magnet links and .torrent files; `unregister` has macOS forget it

## [0.11.1] - 2026-12-31

### 🐛 Fixed
- 🔗 **`transfusion register` on Windows** said it could not tell where the program is: it now asks the system for its own path, and falls back to the name it was started by (it read the first argument instead)

## [0.11.0] - 2026-12-31

### ✨ Added
- 🔗 **`transfusion register`** - makes Transfusion what opens magnet links and .torrent files, so clicking one in a browser starts it (in a terminal) or hands the link to the one running; `unregister` undoes it. On Linux a desktop entry made the default with `xdg-mime`, and its lines taken back out of `mimeapps.list` on undo; on Windows keys under `HKEY_CURRENT_USER`. macOS hands links only to an app, which Transfusion is not yet, so there it says so. The release build checks both on Linux and Windows
- 📨 **Links go to the Transfusion already running** - `transfusion LINK` while one runs hands the link (or a .torrent file, its path made whole) to it, which opens it in the Add dialog once its main screen is free and rings the terminal's bell; over 127.0.0.1 with a random token in `transfusion.port`, readable by its user alone. The demo runs on the real client's loop now, so it takes them too. The release build checks it on Linux, macOS and Windows
- 🧲 **Open a link from the command line** - `transfusion magnet:?...`, `transfusion https://.../x.torrent` or `transfusion x.torrent` opens the interface with it in the Add dialog; a relative path is made whole against the folder it was started in

## [0.10.0] - 2026-12-31

### ✨ Added
- 🔒 **One at a time** - a second Transfusion for the same settings folder, from any terminal, now says one is already running and exits with status 1, instead of sharing the first one's torrents, files and `config.toml`. It is an operating-system lock on `transfusion.lock`, let go however Transfusion ends, so a crash leaves nothing behind; the demo takes it too, as it saves `config.toml`. The release build checks it on Linux, macOS and Windows with two real processes
- 📋 **Status bar items** - F11's new Status bar row opens a checklist of what the status bar shows on its right: port, DHT, download speed, downloaded, upload speed and uploaded, all on by default; a direction with only its total shows "↓ 193 MiB". The ALT LIMITS badge always shows. Kept as `status_bar = [...]` under `[ui]` in `config.toml`. The demo listens on port 6881, forwarded by its pretend router a few seconds in, so the Port item shows there too
- ⬜ **Corners** - F11's new Corners row draws every panel, dialog and menu with square corners (the default) or rounded ones; kept as `corners = "square"` or `"rounded"` under `[ui]` in `config.toml`
- ● **Changed options marked** - in F11 a dot marks each row that differs from an untouched `config.toml`, and the cursor row's default shows under the list ("Default: Plain bars"); `r` puts that row back and `R`, pressed twice, puts them all back, both also as footer buttons shown when there is something to reset
- 📁 **Browse in Automation** - Ctrl+O (or a click on ^O Browse) on F7's move-to or watched folder opens a browser of folders only; Space chooses one, or the folder shown when it has none. The command field has no Browse, being a command line, not a path
- ✏️ **Clickable fields** - a click on a dialog's input field (Add, Create Torrent, speed limits and their schedule, a torrent's limits, categories and tags, the IP filter, Automation, an RSS rule) focuses it, as Tab would; in the rules list it starts editing that field
- 🔘 **Dialog buttons** - the keys at the foot of every dialog (Enter Add, Tab Next, Esc Cancel and the rest) are buttons: a click does what the key does, and the one under the pointer lights up. Ones that are not a single key, such as ↑↓ Move, stay text
- 🖱️ **Hover** - on the main screen, the toolbar button, status bar hint or details tab under the pointer lights up, so what can be clicked shows. In menus, the command palette, F11's options and the column picker, the line under the pointer lights up, as the keys' cursor does. In the RSS feeds, items and rules and in the Open Torrent browser it gets a light of its own and the chosen line stays chosen, since choosing a feed, a rule or a file changes what else shows. The terminal reports pointer motion only while one of them shows, so never during the startup screen
- 🎛️ **Toolbar option** - F11's new Toolbar row shows the title row's buttons with labels, icons only, or not at all; kept as `toolbar = "on"`, `"icons"` or `"off"` under `[ui]` in `config.toml`
- 👆 **Clickable key hints** - a click on a hint in the status bar (F1 Help, F4 Pause, ^P Commands and the rest) does what its key does; while a notice stands in their place there is nothing to click
- 🧰 **Toolbar** - buttons in the title row, after the version: Add, Resume, Pause, Remove, Recheck, Limits, Alt and RSS. A click runs the button's key; Alt is lit while the alternative limits are on, and the buttons that act on torrents are dimmed when none is selected. In a narrow window the labels go first, then buttons from the right
- 🚫 **Block a peer** - from a peer's menu in Peers: its IP, on any port, is let go of in every torrent and kept away (not dialed, not taken in, not pinged on the DHT) until Transfusion quits, whether the IP filter is on or not. The filter's file is not changed. A peer that came to us shows as "incoming" and cannot be named, so it cannot be blocked this way
- 📣 **Reannounce now** - from the row menu or the command palette, every tracker of the selected or marked torrents is asked again at once instead of after its interval; from a tracker's menu in Trackers, only that one (not a web seed)
- 📑 **Menus in the details** - a right-click on a file in Content (or the Menu key there) sets its priority, the one it has ticked; on a tracker in Trackers it copies the URL, on a peer in Peers its address
- 🗂️ **Sidebar menus** - a right-click on a filter (or the Menu key in the sidebar) chooses it and offers to pause or resume every torrent it shows. A category's menu also edits or removes it (a right-click used to open Edit Category at once); a tag's takes the tag off every torrent that has it
- 📋 **Copy to the clipboard** - the row menu and the command palette copy the selected torrent's name, a magnet link (its info hash and name) or its info hash. The terminal is asked by OSC 52, so it works over SSH too; a terminal that does not allow it ignores it, which Transfusion cannot see
- 🖱️ **Context menus** - a right-click on a transfer opens its menu where the click was: resume, pause, recheck, remove and remove with files, category and tags, speed limits, sequential download, first and last pieces first and super seeding (ticked when on, super seeding only for a whole torrent), and its queue place. The Menu key and Shift+F10 open it at the selected row. Each entry runs what its key does; a right-click on a marked row keeps the marks, another row clears them. In the menu, ↑↓ and Enter choose, a letter jumps to the entry it starts, the wheel moves, and Esc or a click outside closes it (a right-click outside opens that one's menu instead)

### 🛠️ Changed
- 📶 **Speeds in the status bar only** - the title row no longer repeats them, which leaves it to the toolbar (labels now fit down to about 105 columns, icons down to about 60); the ALT LIMITS badge moved to the status bar, beside the speeds it holds back
- 📐 **Square corners by default** - panels, dialogs and menus were always rounded; they are square now unless F11's Corners row asks for rounded ones
- 📊 **Plain bars by default** - progress shows as plain bars unless F11's Progress row (or `progress = "bag"` in `config.toml`) asks for blood bags. A `config.toml` saved by an earlier version already says `progress = "bag"`, so it keeps them

## [0.9.0] - 2026-12-31

### ✨ Added
- 🤖 **RSS download rules** (e in the RSS dialog) - a feed item whose title a rule takes is added by itself, once, with the rule's category, folder and start-paused box; what was added is remembered across runs (`rss-taken.txt` beside the torrents' state, the newest 5000). Must contain and Must not contain are words in any case: spaces mean all of them, `|` means either side, and an empty Must contain takes every title. The dialog lists the rules and the chosen one's fields, with what it takes from the feeds now; a new or changed rule looks at what the feeds said last at once. At most ten items are added from one read of a feed. Rules are kept as `[[rss.rules]]` in `config.toml`
- 🔗 **Torrents from URLs** - an http or https URL in the Add dialog (or pasted, or an RSS item's .torrent link) is fetched on the worker tasks, through redirects, up to 10 MiB, and added as if read from disk, its category and folder kept; the same URL twice at once is fetched once. One that cannot be fetched, or is not a torrent, is an error row saying why. Before, such a URL only said "torrent URLs come later"
- 📰 **RSS feeds** (R) - RSS 2.0, RSS 1.0 and Atom feeds, read leniently: a magnet (`torrent:magnetURI`), else a .torrent enclosure, else the item's link, with its size and date. Each feed is read on the worker tasks (through redirects) when added and every half hour after, five minutes after a failure, which keeps the items it had and says why. The dialog lists the feeds on the left and the chosen one's items on the right; Enter on an item opens the Add dialog with its link, a adds a feed, Del removes one, F5 reads them all again, and paste fills the address. The feeds are kept as `[rss] feeds` in `config.toml`; the demo shows pretend ones
- 📊 **Tracker scrape** (BEP 48 over HTTP, BEP 15 over UDP) - each tracker that takes scrapes (UDP ones, and HTTP ones whose announce URL ends in "announce") is asked for its counts ten seconds after a torrent comes and every half hour after, paused and queued torrents included, so their seeds and peers show without announcing. The Trackers tab has a new Downloaded column: how many have finished the torrent, as the tracker says (an HTTP announce that says it fills it too). Scrapes run on the worker tasks; one that fails changes nothing shown

## [0.8.4] - 2026-12-30

### 🐛 Fixed
- 🍎 **No crash on macOS when a peer goes**: macOS tells a socket ready to read and ready to write as two events, so a peer whose socket failed both ways was let go twice: the second time past the end of the list (a crash), or another peer with it. Each socket's events are now taken as one, and a peer is never let go twice in a turn. The DHT magnet test hit it on Apple Silicon, and the release build stopped there

## [0.8.3] - 2026-12-30

Tagged, but its release build stopped at the tests, so it has no binaries: 0.8.4 has the same changes and the fixes.

### 🐛 Fixed
- 🔁 **Peer exchange works in a machine's first minute**: a peer was told of others only "a minute since it was last told", counted on a clock that starts at boot, with never told as 0; so for the first minute after a boot no peer was told of anyone, the first exchange included. A freshly started release runner reached the test inside that minute, and the release build stopped there (the cause 0.8.2 guessed at was not it). Each peer now keeps when it may next be told: the first exchange 5 seconds after its extension handshake, then one a minute, whenever the machine started

## [0.8.2] - 2026-12-30

Tagged, but its release build stopped at the tests, so it has no binaries: 0.8.3 has the same changes and the fixes.

### 🐛 Fixed
- 🧪 **The peer exchange test gives the other peer long enough**: its pretend peers stopped listening after 15 seconds, while the test could take longer than that on a busy runner, so the exchange could arrive after they had gone; they now wait 40 seconds, and a failure says which step it stopped at

## [0.8.1] - 2026-12-30

Tagged, but its release build stopped at the tests, so it has no binaries: 0.8.2 has the same changes and the fixes.

### 🐛 Fixed
- 🍎 **Local peers share their port on macOS**: macOS, like the BSDs, lets two UDP sockets share a port only with `SO_REUSEPORT` as well, so port 6771 could not be shared with another client there; the test of it failed on Apple Silicon, and the release build stopped there
- 🧪 **The peer exchange test waits for the exchange**: it gave our message two seconds to reach the second peer, which a busy runner could take longer to get to; it now waits until the message has gone out

## [0.8.0] - 2026-12-30

Tagged, but its release build stopped at the tests, so it has no binaries: 0.8.1 has the same changes and the fixes.

### ✨ Added
- 🛰️ **DHT ports between peers** (BEP 5) - our handshake now says we run a DHT node, and a peer that says the same is told its port (not for private torrents). The port a peer gives back is asked to answer, and its node joins the table if it does, so the DHT grows from the swarm as well as from other nodes; nodes the IP filter blocks are left out
- ⚡ **Fast Extension** (BEP 6) - with peers that have it too. A whole seed says Have All, and a torrent with nothing says Have None, instead of a bitfield. A request that will not be served (choked, not shown while super-seeding, too many queued, or cancelled) is refused out loud, so the peer asks elsewhere at once rather than waiting for it. Each IPv4 peer is told of up to ten allowed pieces it may ask for while choked, worked out from its address as BEP 6 says, for torrents of 40 pieces or more. The other way, pieces a peer allows us are asked for while it chokes us; a choke keeps what was asked of them, and a refused piece is not asked of that peer again
- 💾 **Preallocation** - F11's new Preallocate files row (off by default; `preallocate` under `[downloads]` in `config.toml`) gives a torrent's files their full size once it is checked, before any piece comes. Files set to Skip are left out, and get theirs if they are wanted later. On Linux the disk space is reserved, so a full disk is the torrent's error at once rather than partway through; on macOS and Windows the files are extended to their size
- 🌱 **Super seeding** (BEP 16) - per torrent, from the command palette (Ctrl+P, "Super seeding on or off"), for the marked torrents or the one under the cursor. Once the torrent is whole, a peer that connects is not told what we have: it is shown one piece, the one fewest peers have or are being shown, and the next only once it has that one; it may ask only for pieces it was shown. Turned off, those peers are told of every other piece. A torrent still downloading goes on as before until it is whole. It is kept in `session.txt`
- 🏠 **Local peers** (BEP 14, Local Service Discovery) - running torrents are announced on the local network every five minutes, several to a packet, and peers there announcing the same ones are dialed, with no tracker or DHT needed. Port 6771 is shared with other clients on the machine (on Windows only if no one else holds it); our own announces coming back are known by a cookie; private torrents are never announced, and the IP filter screens these peers as it does the rest
- 🌐 **IPv6 peers dial in** - Transfusion listens on the same port over IPv6 too, where the system has it, so peers on IPv6 reach it as well as those it dials (IPv6 peers from trackers and peer exchange were dialed already)
- 🛡️ **IPv6 in the IP filter** - IPv6 ranges in `.dat` and `.p2p` lists are used, not skipped, and an IPv4 address written as IPv6 (`::ffff:1.2.3.4`) is checked against the IPv4 ranges. Peers that dial in are checked by their real address on both; on Windows, those over IPv6 are not checked yet, as the system tells only an IPv4 peer's address there

## [0.7.3] - 2026-12-30

### 🐛 Fixed
- 🧪 **The automation test expects `cmd`'s form on Windows**: there the command gets the name quoted in its line, as it always did, where `sh` reads it from `$TRANSFUSION_NAME`; the test wanted the `sh` form everywhere, and the release build stopped there

## [0.7.2] - 2026-12-30

Tagged, but its release build stopped at the tests, so it has no binaries: 0.7.3 has the same changes and the fixes.

### 🐛 Fixed
- 🪟 **Paths on Windows keep one separator**: a name joined onto a folder written with `/` (the demo's folders, or one typed that way) put a `\` after it, so the demo's Open Torrent browser found its folders empty, and a new torrent's "Save as" mixed the two; a folder written with `\` still gets `\`. Thirteen tests failed on Windows over it, and the release build stopped there
- 🧪 **The phone link's tests pass on a one-core runner**: the test turned the server without a pause, so the pretend phone never got to send

## [0.7.1] - 2026-12-30

Tagged, but its release build stopped at the tests, so it has no binaries: 0.7.3 has the same changes and the fixes.

### ✨ Added
- 🩸 **An icon, and version info on Windows** - a blood drop with an EKG pulse across it, on the interface's dark purple; `transfusion.exe` carries it, with its product name, description and copyright in the file's properties. A simpler drawing is used at 16 to 32 pixels, so the drop and the pulse still read in Explorer's lists. The sources are `images/icon.svg` and `images/icon-small.svg`; `tools/icon.sh` rebuilds the `.ico` from them

## [0.7.0] - 2026-12-30

Tagged, but its release build stopped at the tests, so it has no binaries: 0.7.3 has the same changes and the fixes.

### ✨ Added
- 📱 **Phone link** (Alt+Shift+Q, or the palette) - a QR code of a one-time address on the local network: a phone on the same network opens it and sends a magnet link, an info-hash or a .torrent file (up to 10 MiB), and the Add dialog opens with it, filled in, for Enter at the computer; nothing is added by itself. Nothing listens until asked: then the LAN address, a port the system picks and a random path, every other path a 404, on plain HTTP and never forwarded by the router. It stops after one, after five minutes, or when the dialog closes. The phone's page is one small page in Transfusion's language, with no outside scripts; .torrent files are kept in `phone/` beside `torrents/`. The QR code is Transfusion's own encoder, drawn black on white whatever the theme; the demo shows a made-up address and opens no socket
- 💾 **Triage POST screen** - off until F11's new Startup screen row turns it on (`post_screen` in `config.toml`): Transfusion starts like an old PC, its BIOS named, the plasma (every torrent's data) counted up in 64 MiB steps and then OK, and the donors typed one by one with their status, eight by name and the rest counted, the logo top right when there is room. Any key or click skips it without acting, and Del opens F11, as SETUP
- 🏷️ **Categories and tags** (`e`) - the sidebar's category and tag filters now work outside the demo. A category has a folder: choosing one in the Add dialog (↑↓, or typed new) fills in the save path, and changing a torrent's category moves its files there (on a worker, with no command after; not while it is checked). Tags are free words, set across marked torrents: the ones they share show, and one taken away goes from all. `e` or a right-click on a category in the sidebar renames it, changes its folder or removes it (F8). Categories are kept in `config.toml` under `[categories]`, each torrent's in `session.txt`
- 🌐 **Web seeds** (BEP 19) - the HTTP and HTTPS servers in a torrent's `url-list` send whole pieces alongside peers, by byte ranges of its files (a server that ignores ranges is cut to them, for files up to 32 MiB), through redirects; up to four seeds a torrent and three pieces at once, so announces always find a worker. Each piece is checked like any other and counts in the speed; under a limit, peers wait until it is paid for. A seed that fails is left 30 s, then twice as long each time, and five minutes at once when the file is gone or the data is bad. The Trackers tab lists them as Web, with what each sent or why not
- 🩸 **Blood bags are optional** - F11's new Progress row swaps them for plain bars, in the list and the General tab; kept as `progress = "bar"` (or `"bag"`) in `config.toml`
- 📂 **Open Torrent** (F3 or Ctrl+O, and Ctrl+O in the Add dialog) - a file browser for .torrent files: folders first, then .torrent files with their size and date; type to filter (fuzzy, as in the palette), ← for the parent folder, Alt+. for hidden ones, the mouse to click and double-click. A preview beside the list shows the name, size, file count, trackers and whether it is private, or why it will not load. Space marks several, in any folder, to add at once with the same save path. It opens where it was last used (`open_folder` in `config.toml`), else in Downloads; on Windows the drives are above each drive's root. F3 was an unlisted second key for Add before
- 🛡️ **IP filter** - a block list in eMule `.dat` or PeerGuardian `.p2p` form, not compressed: Enter on F11's IP filter row opens a dialog to type the list's path or browse for it (Ctrl+O) and use it or not, ← → switch it, and the row shows its ranges and how many peers it kept away. It is kept as `[ip_filter]` in `config.toml`. Blocked peers from trackers, the DHT and peer exchange are never dialed, connected ones are let go when it is turned on, and ones that dial in are hung up on before their handshake. IPv4 only for now
- 🧪 **Create Torrent** (Ctrl+N) - `transfusion create` in a dialog: a file or folder (typed, or picked with Ctrl+O in the browser, which then shows every file and takes a whole folder with Space), trackers, web seeds, a comment, the piece size and the private flag. It hashes on a worker with a progress bar (Esc hides the dialog, hashing goes on), writes the .torrent beside the data unless "Save as" says otherwise, never over a file that is there, and seeds it at once if asked (on by default)
- 🚦 **Speed limits per torrent** (`L` or `l`) - download and upload limits of their own for the marked torrents, or the one under the cursor; the global limits still apply on top. They are kept between runs and shown in the General tab
- 🚪 **Quit asks first** - q (or Q, as with Caps Lock on) or F10 asks "Quit Transfusion?" (Enter, y or q again quits; Esc stays), as quitting stops every transfer; F11's new "Before quitting" row turns it off, kept as `confirm_quit` in `config.toml`. Ctrl+C still quits at once
- 🤖 **Automation** (F7) - a finished download moves to another folder (a rename, or a copy to another drive, never overwriting), then your command runs through `sh -c` (`cmd /c` on Windows) with `%N`, `%F`, `%D`, `%I` and `%Z` for its name, file or folder, folder, info-hash and size; torrent names reach the shell only as quoted variables, never as code. A watched folder's .torrent files are added once their size holds still, then renamed `.torrent.added` (or `.torrent.invalid`). Moves and commands run on the worker tasks; what goes wrong shows in the status bar. Kept under `[automation]` in `config.toml`

### 🛠️ Changed
- 💾 **Settings are saved as they change**, once no dialog is open (a dialog closed, a sort or a column changed), not only on quit, so a crash or a kill keeps them; written only when something differs, and a failure is said in the status bar. F11 says "Saved to". The demo still saves on quit
- ⌨️ **Columns moved to `v`** (or `V`), and `C` is a second key for Recheck with `c`, so Caps Lock no longer turns a recheck into the column picker; a right-click on the header still opens it
- ⌨️ **The status bar's key hints** list the F keys in order first (with the new F3 Open and F7 Auto), then Ctrl+P, Ctrl+S, Space and Tab; a narrow terminal drops the hints from the end
- 🩸 **The selected row keeps its blood bag**, drawn in the selection's text color on the theme's background so it shows on the highlight; it was a plain bar

### 🐛 Fixed
- ⌨️ **Alt keys work in a real terminal**: Alt+. in the Open Torrent browser came as Esc and then a dot, which closed it; Alt with a key is now one key
- 🖱️ **A click in the details panel focuses it**, on any tab and on the tab names, as Tab does; before, only the Content tab's files took a click. Tab clicks also measured the English names, so in other languages a click could pick the wrong tab
- 🚦 **A very high speed limit could overflow** the engine's byte arithmetic (a 9-digit KiB/s limit over a slow turn passed 64 bits); rates now count as 10^10 B/s at most, more than any link moves, and a turn as one second at most

## [0.6.0] - 2026-12-30

### ✨ Added
- 🌍 **Twenty-two more languages** - all of fm84's: Turkish, Norwegian Bokmål, German, Italian, Greek, French, Slovenian, Croatian, Macedonian, Hungarian, Slovak, Czech, Polish, Swedish, Spanish, Brazilian Portuguese, Dutch, Danish, Irish, Romanian and Bulgarian, with English and Serbian. Every string, each with its language's plural forms: French and Portuguese count 0 as one, Slovenian has a dual, the Slavic languages a few for 2 to 4, Romanian a few up to 19 and Irish five forms. Options lists them in fm84's order
- 📖 **A man page** - `doc/transfusion.1`: the commands and their options, the keys, the files kept, the environment and the exit codes. `man ./doc/transfusion.1` reads it from a checkout; release archives carry it too
- 📼 **This changelog**, from 0.1.0 on
- 📦 **Install notes** - `doc/INSTALL.md`: which archive to take, where to put the binary, what macOS and Windows say about an unsigned program and how to get past it, and building from source

### 🛠️ Changed
- 🔤 **The locale is read as fm84 reads it** - `sr_RS.UTF-8` is now Serbian in Latin script; Cyrillic takes `sr_RS@cyrillic`. `no_NO` is Bokmål. `LANGUAGE` no longer counts when the locale is C, as in gettext
- 🧰 **`tools/lang.py`** builds any number of languages and the list Options shows; `--check` names what each one lacks
- 📐 **Help, Options, Speed Limits, the column picker and the donor card grow to fit the language**, so longer words are not cut

### 🐛 Fixed
- 🔤 **The Speed Limits dialog was partly English in Serbian**: its four limits, "unlimited" and the days
- 🔤 **"KiB/s" in Cyrillic** had a Cyrillic "с"
- ⌨️ **Key lines in dialogs lost a letter at the edge** (the column picker's "Space")

## [0.5.0] - 2026-12-29

### ✨ Added
- 🌍 **Languages** - the whole interface in English or Serbian, in Latin or Cyrillic script: filters, columns, tabs, statuses, dialogs, notices, help, the command palette, the EKG and the donor card. Picked from `LANGUAGE`, `LC_ALL`, `LC_MESSAGES` and `LANG`, as fm84 reads them (`sr_RS` is Cyrillic, `sr_RS@latin` Latin), or chosen on F11's new Language row and kept as `ui.language` in `config.toml`. Sentences with numbers in them take Serbian's three plural forms
- 🔤 **Translations in `lang/*.lang`** - fm84's format, the English as the key. `tools/lang.py` makes the Cyrillic from the Latin letter by letter, keeping key names and `{names}`, and builds both into the binary; `--check` fails when one is out of date or a string the interface shows is not translated, and the release workflow runs it

### 🛠️ Changed
- 📸 **The screenshots** taken again, with the EKG and the blood bags

## [0.4.1] - 2026-12-29

Released again, with no changes to the program.

## [0.4.0] - 2026-12-29

### ✨ Added
- 💓 **EKG vitals** - the Vitals tab is a heart monitor: a trace that sweeps left, each beat as tall as the speed was then, faint squares behind it as on monitor paper. The heart rate is 60 BPM at rest and 20 more for each doubling over 16 KiB/s, up to 180; the line goes flat and red when no peer is connected and nothing moves
- 🩸 **Blood bag progress** - each torrent's progress fills an IV bag, its tube and walls drawn, in eighths of a cell. While it downloads, the blood runs dark to arterial red in the Transfusion theme and magenta to cyan in Synthwave, Outrun and Vaporwave; every other status keeps its own color
- 🏅 **The donor card** - **b** shows everything given and taken since the first run, kept in `donor.txt` between runs: donated, received, the lifetime ratio, awards at 1, 10, 50, 100, 500 and 1024 GiB donated as for blood donors, a bag filling toward the next, and the best speeds as arcade high scores

## [0.3.0] - 2026-12-29

### ✨ Added
- 🧲 **Magnet links** - added like .torrent files, pasted anywhere; the info dictionary is fetched from peers (BEP 9 and 10), kept as a .torrent, and served to peers that ask. A bare info-hash, hex or base32, is taken as a magnet
- 🔁 **Peer exchange** - peers are told of others and tell us of theirs every minute (BEP 11); not for private torrents
- 🕸️ **The DHT** - peers found without a tracker (BEP 5): its own routing table, kept in `dht.txt` between runs, bootstrapped from the well-known routers, asked every 5 minutes while downloading and 30 while seeding. The status bar counts its nodes
- 🔒 **Protocol encryption** - RC4 with a Diffie-Hellman handshake (MSE/PE), tried first, with plain connections still accepted and retried when a peer refuses; the Peers tab marks an encrypted peer **E**
- 🚦 **Queueing** - at most so many downloading, seeding and active at once (3, 3 and 5 to start with, set on F11), the rest waiting in Triage; the **#** column shows each place, **Ctrl+Up**/**Ctrl+Down** (or **K**/**J**), **Ctrl+Home** and **Ctrl+End** move them
- ⏩ **Sequential download** and **first and last pieces first**, from the command palette, for watching while it downloads
- 🚪 **Port mapping** - the router is asked to forward port 6881 by NAT-PMP, or else UPnP, at start and every 20 minutes; the status bar says whether it is open
- ⏰ **The speed limit scheduler** - the alternative limits switch on and off by themselves at set times and days (every day, weekdays, weekends or one day), set in F9's Limits dialog; a switch by hand holds until the next edge, as in qBittorrent
- 🧪 **`transfusion create PATH`** - a new .torrent of a file or folder, with trackers, web seeds, a comment, the private flag and the piece size; read back and described when written, and never written over one already there

## [0.2.0] - 2026-12-29

### ✨ Added
- 📡 **Trackers** - announces over HTTP and UDP, compact peer lists, trackers asked from the first tiers; **`transfusion announce`** asks a torrent's trackers and reports
- 🤝 **The peer wire** - the handshake, messages and bitfields, clients named from their peer ids; **`transfusion peers`** meets a torrent's peers and says what they have
- ⬇️ **Downloading and seeding** - pieces picked rarest first, checked, and written into their files; **`transfusion get`** downloads a torrent from the command line
- 🖥️ **The interface on the real engine** - `a` adds a .torrent file, checked against what is already in the save path, then downloaded with live speeds, peers, pieces, files and trackers; pause, resume, recheck and remove, with or without the files. Announces run on worker tasks, so a dead tracker holds nothing up
- 💾 **Kept between runs** - torrents in `torrents/` beside `config.toml`, back on the next start, checked again, paused or not as they were
- 🐢 **Speed limits** that hold both ways, shared between the running torrents, and **skipped files** never fetched

## [0.1.4] - 2026-12-29

### 🐛 Fixed
- 🪟 **Paths on Windows** use `\`, where `/` mixed in

## [0.1.3] - 2026-12-29

### 🐛 Fixed
- 🪟 **Saving settings on Windows**

## [0.1.2] - 2026-12-29

### 🐛 Fixed
- 🪟 **The tests on Windows**, so a release can be cut there

## [0.1.1] - 2026-12-29

### 🐛 Fixed
- 🏗️ **The release workflow** on fresh runners

## [0.1.0] - 2026-12-29

### ✨ Added
- 🗂️ **The ward** - qBittorrent's layout in the terminal, on a demo engine of seven pretend torrents: sidebar filters by status, category, tag and tracker, with counts; the transfer list sorted by any column; details in General, Trackers, Peers, Content, Pieces and Vitals tabs
- 🔍 **Find by name** on **Ctrl+S** or **/**, **file priorities** in Content, **speed limits** on F9, normal and alternative
- ⌨️ **A command palette** on **Ctrl+P**: every action, filter, tab and sort, found by typing
- 🎨 **Nineteen themes** on F11, Synthwave first; Transfusion's own is blood red
- 🧱 **Columns** shown, hidden and ordered with **C** or a right-click on the header
- ⚙️ **Settings in `config.toml`**, in each platform's folder, kept between runs
- 📄 **`transfusion info`** describes a .torrent file, and **`transfusion check`** hashes its data on every core and says what is there
- 📦 **Release binaries** for Linux, macOS and Windows, built when a tag is pushed

[Unreleased]: https://github.com/coltwillcox/transfusion/compare/v0.22.0...HEAD
[0.22.0]: https://github.com/coltwillcox/transfusion/compare/v0.21.0...v0.22.0
[0.21.0]: https://github.com/coltwillcox/transfusion/compare/v0.20.0...v0.21.0
[0.20.0]: https://github.com/coltwillcox/transfusion/compare/v0.19.2...v0.20.0
[0.19.2]: https://github.com/coltwillcox/transfusion/compare/v0.19.1...v0.19.2
[0.19.1]: https://github.com/coltwillcox/transfusion/compare/v0.19.0...v0.19.1
[0.19.0]: https://github.com/coltwillcox/transfusion/compare/v0.18.0...v0.19.0
[0.18.0]: https://github.com/coltwillcox/transfusion/compare/v0.17.0...v0.18.0
[0.17.0]: https://github.com/coltwillcox/transfusion/compare/v0.16.0...v0.17.0
[0.16.0]: https://github.com/coltwillcox/transfusion/compare/v0.15.0...v0.16.0
[0.15.0]: https://github.com/coltwillcox/transfusion/compare/v0.14.0...v0.15.0
[0.14.0]: https://github.com/coltwillcox/transfusion/compare/v0.13.0...v0.14.0
[0.13.0]: https://github.com/coltwillcox/transfusion/compare/v0.12.0...v0.13.0
[0.12.0]: https://github.com/coltwillcox/transfusion/compare/v0.11.1...v0.12.0
[0.11.1]: https://github.com/coltwillcox/transfusion/compare/v0.11.0...v0.11.1
[0.11.0]: https://github.com/coltwillcox/transfusion/compare/v0.10.0...v0.11.0
[0.10.0]: https://github.com/coltwillcox/transfusion/compare/v0.9.0...v0.10.0
[0.9.0]: https://github.com/coltwillcox/transfusion/compare/v0.8.4...v0.9.0
[0.8.4]: https://github.com/coltwillcox/transfusion/compare/v0.8.3...v0.8.4
[0.8.3]: https://github.com/coltwillcox/transfusion/compare/v0.8.2...v0.8.3
[0.8.2]: https://github.com/coltwillcox/transfusion/compare/v0.8.1...v0.8.2
[0.8.1]: https://github.com/coltwillcox/transfusion/compare/v0.8.0...v0.8.1
[0.8.0]: https://github.com/coltwillcox/transfusion/compare/v0.7.3...v0.8.0
[0.7.3]: https://github.com/coltwillcox/transfusion/compare/v0.7.2...v0.7.3
[0.7.2]: https://github.com/coltwillcox/transfusion/compare/v0.7.1...v0.7.2
[0.7.1]: https://github.com/coltwillcox/transfusion/compare/v0.7.0...v0.7.1
[0.7.0]: https://github.com/coltwillcox/transfusion/compare/v0.6.0...v0.7.0
[0.6.0]: https://github.com/coltwillcox/transfusion/compare/v0.5.0...v0.6.0
[0.5.0]: https://github.com/coltwillcox/transfusion/compare/v0.4.1...v0.5.0
[0.4.1]: https://github.com/coltwillcox/transfusion/compare/v0.4.0...v0.4.1
[0.4.0]: https://github.com/coltwillcox/transfusion/compare/v0.3.0...v0.4.0
[0.3.0]: https://github.com/coltwillcox/transfusion/compare/v0.2.0...v0.3.0
[0.2.0]: https://github.com/coltwillcox/transfusion/compare/v0.1.4...v0.2.0
[0.1.4]: https://github.com/coltwillcox/transfusion/compare/v0.1.3...v0.1.4
[0.1.3]: https://github.com/coltwillcox/transfusion/compare/v0.1.2...v0.1.3
[0.1.2]: https://github.com/coltwillcox/transfusion/compare/v0.1.1...v0.1.2
[0.1.1]: https://github.com/coltwillcox/transfusion/compare/v0.1.0...v0.1.1
[0.1.0]: https://github.com/coltwillcox/transfusion/releases/tag/v0.1.0
