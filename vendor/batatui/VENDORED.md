# Vendored Batatui

The Batatui library (a Blood port of Ratatui), copied into Transfusion as a
workspace member so builds need no network and no machine-specific path.

- Upstream: `github.com/orhun/batatui`, local checkout `../../orhun/batatui`
- Base commit: `148b86ce2f21cf4f38402358762f7bb8d625d682` (tag `v0.1.0`)

The vendored copy is upstream's `package.blood`, `src/` and `LICENSE` (MIT),
minus the demo files listed in `EXCLUDE`, plus `local.patch`. These changes
exist only here; upstream has none of them:

- Windows console input wait (`src/win_console.blood`): `run_app` waits with
  POSIX `poll` on Linux and macOS and on the Win32 console queue on Windows,
  and turns on VT output. It needs `batatui.WinConsoleSys`, which our `main`
  provides. Compiles for `windows-x64`; not run on Windows yet.
- `run_app` in steps (`src/event.blood`): `Screen.open`, `draw`, `events`
  and `close`, with `run_app` now a loop over them. Transfusion runs the
  steps itself, because its engine does network and disk work between
  events, which `Application`'s methods (declaring no services) cannot.
- Alt keys (`src/event.blood`): ESC and a printable key that come in the
  same read are one key, `"\x1bQ"` for Alt+Shift+Q, as terminals send Alt;
  upstream gives Esc and then the key.
- Hover (`src/event.blood`): `Application.wants_motion`, asked on each
  draw, adds any-motion reports (1003) on top of button tracking while it
  is true, and goes back to 1002 after; upstream has motion only through
  `wants_mouse` with `mouse` off. Transfusion wants it while a menu is open.
- Demos left out: the gallery, examples, theme, apps and `main` (`EXCLUDE`).
  The four widget examples in `src/widgets/` and their helpers are removed,
  `logo` moved into `mascot.blood` (the public `BatatuiLogo` needs it), and the
  manifest has no `entry`.

Sync with `tools/sync_batatui.sh`:

- `check` (default): vendored copy == upstream - `EXCLUDE` + `local.patch`
- `pull`: rebuild from upstream after it moves; then update the base commit
  above. If the patch no longer applies, fix it by hand and `refresh`.
- `refresh`: after editing the vendored code, rewrite `local.patch`

All Batatui use in Transfusion stays in `src/ui/`; the engine never imports it.
