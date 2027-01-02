# 🔧 Working on Transfusion

## Building

Transfusion needs the **Blood** toolchain; `workspace.blood` pins the version
(0.0.25).

```sh
blood run                                   # start it
TRANSFUSION_DEMO=1 blood run                # start it on the demo engine
blood build transfusion.main -o transfusion # build a binary
blood test                                  # run the tests
blood lint                                  # check the style
```

Translations live in `lang/*.lang`; after changing one, `python3 tools/lang.py`
builds them in (and makes `sr-cyrl.lang` from `sr.lang`), and
`python3 tools/lang.py --check` lists what is missing.

## 🛣️ The road ahead

1. ~~**Plasma** - bencode, .torrent parsing, the info-hash, rechecking data on disk, network groundwork~~ done
2. ~~**First donation** - trackers (HTTP and UDP), the peer wire, downloading and seeding a real torrent~~ done
3. ~~**The ward on the real engine** - this interface, with resume data~~ done
4. ~~**Magnets and the swarm** - magnet links, peer exchange, DHT, protocol encryption~~ done
5. ~~**qBittorrent parity** - queueing, sequential download, port mapping, scheduler, creating torrents, moving when done, a watch folder, a command when done, an IP filter, web seeds, RSS feeds and download rules~~ done
6. ~~**Synthwave theatrics** - an EKG for vitals, a blood bag for progress, a donor card, a POST screen, a phone link~~ done
7. **Release** - ~~languages (fm84's 23)~~, binaries for Linux, macOS and Windows
8. **The rest of the swarm** - ~~IPv6, local peers, super seeding, preallocation, the Fast Extension, DHT ports between peers, tracker scrape, uTP, BitTorrent v2, a read cache and piece suggestions~~

## 📁 Layout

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
| `src/storage/` | Data on disk: recheck, writing checked pieces into their files, preallocating them, and the cache pieces are served from |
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
| `vendor/batatui/` | Batatui, vendored with a Windows console fix, Alt keys and hover ([VENDORED.md](../vendor/batatui/VENDORED.md)) |
| `macos/` | Transfusion.app: the Swift launcher that takes magnet links and .torrent files from macOS, and its `Info.plist`; built by `tools/macos_app.sh` |
| `images/` | The screenshots, and the icon: `icon.svg` and `icon-small.svg`, made into the Windows `transfusion.ico` and the macOS `transfusion.icns` by `tools/icon.sh` |
