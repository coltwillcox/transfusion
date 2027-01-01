#!/usr/bin/env bash
# Takes the screenshots in images/: Transfusion in a kitty window of its own,
# captured with grim. Needs Hyprland (to float the window and find where it
# is), kitty, grim, python3 and the Blood toolchain. Run by hand when a
# release is cut.
#
#   tools/screenshots.sh                  every shot
#   tools/screenshots.sh main nord        only those
#   COLS=140 ROWS=36 tools/screenshots.sh (default 120 x 32 cells)
#   TALL_COLS=56 TALL_ROWS=44 tools/screenshots.sh stacked (default 60 x 48)
#   OUT=/tmp/shots tools/screenshots.sh   try a run without touching images/
#
#   main     images/screen-main.png     the ward: Debian downloading, General
#   palette  images/screen-palette.png  Ctrl+P, "sort" typed, matches lit
#   options  images/screen-options.png  F11 over the ward
#   content  images/screen-content.png  Content focused, the poster skipped
#   pieces   images/screen-pieces.png   Debian's piece map
#   vitals   images/screen-vitals.png   Debian's speed graph, 90 s in
#   add      images/screen-add.png      a magnet pasted, the Add dialog
#   transfusion images/screen-transfusion.png the main scene in Transfusion's own blood theme
#   outrun   images/screen-outrun.png   the main scene in Outrun
#   nord     images/screen-nord.png     the main scene in Nord
#   latte    images/screen-latte.png    the main scene in Catppuccin Latte
#   stacked  images/screen-stacked.png  the ward stacked, as on an upright
#                                       screen: a window taller than wide
#
# Every shot is of the demo engine: seven pretend torrents, no network, no
# files written. Each window starts with the demo already run some seconds
# ahead (TRANSFUSION_DEMO_WARMUP), so nothing waits for it to fill in. The
# demo is deterministic, but runs on the clock once open, so the numbers
# differ a little from run to run.
#
# The window must fit on the screen, below any bar: kitty sizes it in cells,
# so how many pixels that is depends on your kitty font.
#
# Nothing of yours goes into a shot or comes out of one. Each runs with a
# throwaway XDG_CONFIG_HOME, XDG_DATA_HOME and XDG_STATE_HOME, for when
# Transfusion has settings and resume data to keep. It runs without
# WAYLAND_DISPLAY and DISPLAY, and kitty refuses OSC 52, so it cannot reach
# your clipboard. The binary is built into the throwaway directory too.
#
# The shots are in English, whatever your locale: LC_MESSAGES is set to it,
# and LANGUAGE and LC_ALL, which would win over it, are unset.
#
# It opens and closes windows on your desktop: leave the machine alone
# while it runs.

set -euo pipefail

cols=${COLS:-120}
rows=${ROWS:-32}
tall_cols=${TALL_COLS:-60}
tall_rows=${TALL_ROWS:-48}
root=$(cd "$(dirname "$0")/.." && pwd)
out=${OUT:-$root/images}
class="transfusion-screenshot"
socket="${XDG_RUNTIME_DIR:-/tmp}/$class.sock"

all=(main palette options content pieces vitals add transfusion outrun nord latte stacked)
wanted=("$@")
[[ ${#wanted[@]} -eq 0 ]] && wanted=("${all[@]}")
for shot in "${wanted[@]}"; do
    [[ " ${all[*]} " == *" $shot "* ]] || {
        echo "screenshots: no shot $shot (there are: ${all[*]})" >&2
        exit 1
    }
done

for tool in blood kitty kitten hyprctl grim python3; do
    command -v "$tool" >/dev/null || { echo "screenshots: $tool not found" >&2; exit 1; }
done

scratch=$(mktemp -d)
bin="$scratch/transfusion"

echo "Building..."
(cd "$root" && blood build transfusion.main -o "$bin" >/dev/null)

remote() { kitten @ --to "unix:$socket" "$@"; }
# A key as kitty sends it (`ctrl+p`, `down`, `f11`...), then a pause for
# Transfusion to draw it: it redraws on every key, so a short one.
key() { remote send-key "$1" >/dev/null; sleep "${2:-0.05}"; }
type_() { remote send-text -- "$1" >/dev/null; sleep 0.1; }
paste() { remote send-text --bracketed-paste=enable -- "$1" >/dev/null; sleep 0.1; }
screen_text() { remote get-text 2>/dev/null || true; }

# Waits for `text` to show in the window, up to `seconds`; false if it
# never does.
wait_for() {
    local text=$1 seconds=${2:-10}
    for _ in $(seq $((seconds * 20))); do
        screen_text | grep -qF -- "$text" && return 0
        sleep 0.05
    done
    return 1
}

# The window's place on screen, once Hyprland has it ("x,y wxh" for grim).
geometry() {
    hyprctl clients -j | python3 -c '
import json, sys
for c in json.load(sys.stdin):
    if c["class"] == sys.argv[1]:
        (x, y), (w, h) = c["at"], c["size"]
        print(f"{x},{y} {w}x{h}")
' "$class"
}

close() {
    remote close-window --match all >/dev/null 2>&1 || true
    for _ in $(seq 100); do
        [[ -z $(geometry) ]] && break
        sleep 0.05
    done
    rm -f "$socket"
}

cleanup() {
    close
    rm -rf "$scratch"
}
trap cleanup EXIT

# Hyprland 0.50+ takes Lua: a rule for the class, set once (floating, no
# rounding or border to capture, no animation to wait out), then each
# command; a new floating window is centered, and a `center` key would void
# the rule. Older ones take the rules in front of the command.
lua=false
if hyprctl eval "hl.window_rule({ match = { class = \"^($class)\$\" }, float = true, decorate = false, no_anim = true })" \
    2>/dev/null | grep -q '^ok'; then
    lua=true
fi

# --- driving the window ------------------------------------------------------

# Transfusion in a floating window sized in cells, a solid background and no
# padding, so the capture is Transfusion and nothing else, its demo `warmup`
# seconds in from the start. Returns once the title bar shows. The window is
# `w` by `h` cells (COLS by ROWS unless given), with any `extra` lines under
# [ui] in its config.
start() {
    local warmup=${1:-6}
    win_cols=${2:-$cols}
    win_rows=${3:-$rows}
    local extra=${4:-}
    rm -rf "$scratch/xdg"
    mkdir -p "$scratch/xdg/config/transfusion" "$scratch/xdg/data" "$scratch/xdg/state"
    # Plain progress bars rather than blood bags; the rest as it comes.
    printf '[ui]\nprogress = "bar"\n%b' "$extra" > "$scratch/xdg/config/transfusion/config.toml"
    rm -f "$socket"
    local command
    command=$(printf '%q ' kitty \
        --class "$class" \
        --listen-on "unix:$socket" \
        -o allow_remote_control=socket-only \
        -o remember_window_size=no \
        -o "initial_window_width=${win_cols}c" \
        -o "initial_window_height=${win_rows}c" \
        -o window_padding_width=0 \
        -o background_opacity=1 \
        -o confirm_os_window_close=0 \
        -o clipboard_control=no-append \
        --directory "$scratch" \
        env -u WAYLAND_DISPLAY -u DISPLAY -u LANGUAGE -u LC_ALL \
        "LC_MESSAGES=en_US.UTF-8" \
        "XDG_CONFIG_HOME=$scratch/xdg/config" \
        "XDG_DATA_HOME=$scratch/xdg/data" \
        "XDG_STATE_HOME=$scratch/xdg/state" \
        "TRANSFUSION_DEMO_WARMUP=$warmup" \
        "$bin")
    if $lua; then
        hyprctl dispatch "hl.dsp.exec_cmd([[$command]])" >/dev/null
    else
        hyprctl dispatch exec "[float; center] $command" >/dev/null
    fi
    for _ in $(seq 200); do
        [[ -S $socket && -n $(geometry) ]] && break
        sleep 0.05
    done
    [[ -S $socket ]] || { echo "screenshots: kitty did not start" >&2; exit 1; }
    wait_for "TRANSFUSION" 10 || { echo "screenshots: Transfusion did not draw" >&2; exit 1; }
    check_size
}

# Once for each size, on its first window: did it come out the size asked
# for? A tiling rule that won over ours would give images of some other shape.
checked=" "
check_size() {
    [[ $checked == *" ${win_cols}x${win_rows} "* ]] && return
    checked="$checked${win_cols}x${win_rows} "
    local got
    got=$(remote ls | python3 -c '
import json, sys
w = json.load(sys.stdin)[0]["tabs"][0]["windows"][0]
print(w["columns"], w["lines"])
')
    if [[ $got != "$win_cols $win_rows" ]]; then
        echo "  the window came out ${got/ /x} cells, not ${win_cols}x${win_rows}: is it floating?" >&2
    fi
}

# Puts the cursor on the torrent whose name holds `text`: Ctrl+S finds it,
# Esc drops the filter and leaves the cursor where it landed, whatever the
# sort order.
find_torrent() {
    key ctrl+s
    type_ "$1"
    key escape
}

# Runs the command palette entry whose name holds `text` (a theme, a tab...).
run() {
    key ctrl+p
    type_ "$1"
    key enter 0.1
}

capture() {
    local name=$1 geo
    sleep 0.3   # the last key drawn, and a tick of the demo (4 a second)
    geo=$(geometry)
    # Kept aside till the end, so a run that fails halfway leaves images/
    # as it was.
    mkdir -p "$scratch/shots"
    grim -g "$geo" "$scratch/shots/screen-$name.png"
    printf '  %-22s %s\n' "screen-$name.png" "$geo"
}

# --- the shots ---------------------------------------------------------------

# The scene most shots start from: Debian under the cursor, downloading, its
# General tab below the list.
ward() {
    start "${1:-6}"
    find_torrent debian
}

shot_main() { # the ward, in the default theme
    ward
    capture main
}

shot_palette() { # Ctrl+P over the ward, the matched letters lit
    ward
    key ctrl+p
    type_ "sort"
    capture palette
}

shot_options() { # F11 over the ward, the cursor on Theme
    ward
    key f11
    capture options
}

shot_content() { # Big Buck Bunny's files, the details focused, the poster
                 # skipped, so its size leaves the torrent's
    start
    find_torrent bunny
    run "details: content"
    key tab
    key down
    key down
    key space
    capture content
}

shot_pieces() { # Debian's piece map: have, partial, missing
    ward
    run "details: pieces"
    capture pieces
}

shot_vitals() { # Debian's speed graph, with a minute and a half of history
    ward 90
    run "details: vitals"
    capture vitals
}

shot_add() { # a magnet pasted anywhere opens Add with it
    ward
    paste "magnet:?xt=urn:btih:5a8062c076fa85e8056451c0d9aa04349ae27909&dn=Night+of+the+Living+Dead"
    capture add
}

shot_transfusion() { # Transfusion's own theme: blood
    ward
    run "theme: transfusion"
    capture transfusion
}

shot_outrun() { # the main scene in another of the dark themes
    ward
    run "theme: outrun"
    capture outrun
}

shot_nord() { # the muted blue-grey end of the range
    ward
    run "theme: nord"
    capture nord
}

shot_latte() { # and a light one
    ward
    run "theme: catppuccin latte"
    capture latte
}

shot_stacked() { # the ward on an upright screen: the filters in a band,
                 # two lines a torrent, the details under them; stacked by
                 # the config, whatever size the window comes out
    start 6 "$tall_cols" "$tall_rows" 'layout = "tall"\n'
    find_torrent debian
    capture stacked
}

# --- run ---------------------------------------------------------------------

echo "Writing to $out/ - leave the machine alone until it finishes"
for shot in "${wanted[@]}"; do
    "shot_$shot"
    close
done
mkdir -p "$out"
mv "$scratch"/shots/*.png "$out/"
echo "Done"
