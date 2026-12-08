#!/usr/bin/env bash
set -euo pipefail
DEST="${HOME}/.local/share/icons/hp200lx-lcd"
SRC="$(cd "$(dirname "$0")/hp200lx-lcd" && pwd)"

mkdir -p "${HOME}/.local/share/icons"
rm -rf "$DEST"
ln -s "$SRC" "$DEST"

if command -v convert >/dev/null 2>&1 || command -v magick >/dev/null 2>&1; then
  "$SRC/compile-icons.sh"
fi

echo "Linked HP 200LX LCD icon theme at $DEST"
