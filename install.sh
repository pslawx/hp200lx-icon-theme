#!/usr/bin/env bash
set -euo pipefail
DEST="${HOME}/.local/share/icons/hp200lx-lcd"
SRC="$(cd "$(dirname "$0")/hp200lx-lcd" && pwd)"

mkdir -p "${HOME}/.local/share/icons"
rm -rf "$DEST"
cp -r "$SRC" "$DEST"

if command -v convert >/dev/null 2>&1 || command -v magick >/dev/null 2>&1; then
  "$DEST/compile-icons.sh"
fi

gtk-update-icon-cache -f -t "$DEST" 2>/dev/null || true
echo "Installed HP 200LX LCD icon theme to $DEST"
