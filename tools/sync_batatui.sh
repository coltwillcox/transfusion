#!/bin/sh
# Keep vendor/batatui in step with an upstream Batatui checkout.
#
# The vendored copy is upstream's package.blood, src/ and LICENSE, minus the
# demo files in vendor/batatui/EXCLUDE, plus vendor/batatui/local.patch (our
# changes not upstream yet).
#
#   tools/sync_batatui.sh           check that vendor/batatui == upstream - EXCLUDE + patch
#   tools/sync_batatui.sh pull      rebuild vendor/batatui that way (after an upstream update)
#   tools/sync_batatui.sh refresh   rewrite local.patch from the current vendor/batatui
#                                   (after editing the vendored code)
#
# BATATUI overrides the upstream path (default ../../orhun/batatui).
set -eu
root=$(cd "$(dirname "$0")/.." && pwd)
up=${BATATUI:-$root/../../orhun/batatui}
here=$root/vendor/batatui
[ -f "$up/package.blood" ] || { echo "no Batatui checkout at $up" >&2; exit 2; }
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

# Upstream library files, demos removed, into $1.
base() {
    mkdir -p "$1"
    cp -R "$up/src" "$1/src"
    cp "$up/package.blood" "$up/LICENSE" "$1/"
    while IFS= read -r f; do
        [ -n "$f" ] && rm -f "$1/$f"
    done < "$here/EXCLUDE"
    find "$1/src" -type d -empty -delete
}

case ${1:-check} in
    check|pull)
        base "$tmp/new"
        (cd "$tmp/new" && patch -p1 -s --no-backup-if-mismatch < "$here/local.patch")
        if [ "${1:-check}" = check ]; then
            diff -ru "$tmp/new/src" "$here/src" &&
            diff -u "$tmp/new/package.blood" "$here/package.blood" &&
            diff -u "$tmp/new/LICENSE" "$here/LICENSE" &&
            echo "vendor/batatui == upstream - EXCLUDE + local.patch"
        else
            rm -rf "$here/src"
            cp -R "$tmp/new/src" "$here/src"
            cp "$tmp/new/package.blood" "$tmp/new/LICENSE" "$here/"
            echo "rebuilt from $up ($(git -C "$up" rev-parse --short HEAD 2>/dev/null || echo unknown)); update the base commit in VENDORED.md"
        fi
        ;;
    refresh)
        base "$tmp/a"
        mkdir -p "$tmp/b"
        cp -R "$here/src" "$tmp/b/src"
        cp "$here/package.blood" "$here/LICENSE" "$tmp/b/"
        (cd "$tmp" && diff -ruN a b || true) |
            sed -E 's/^((---|\+\+\+) [^	]+)	.*/\1/' > "$here/local.patch"
        echo "local.patch: $(grep -c '^diff' "$here/local.patch") files"
        ;;
    *) echo "usage: $0 [check|pull|refresh]" >&2; exit 2 ;;
esac
