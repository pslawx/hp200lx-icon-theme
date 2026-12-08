#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

if ! command -v convert >/dev/null 2>&1 && ! command -v magick >/dev/null 2>&1; then
  echo "Error: ImageMagick (convert or magick) is required to compile 128x128 icons."
  exit 1
fi

CMD="convert"
command -v magick >/dev/null 2>&1 && CMD="magick"

for dir in apps places mimetypes devices; do
  mkdir -p "128x128/$dir"
  for src in "16x16/$dir"/*.png; do
    [ -e "$src" ] || continue
    base=$(basename "$src")
    "$CMD" "$src" -filter point -resize 128x128 "128x128/$dir/$base"
  done
done

echo "Compiled 128x128 HP 200LX LCD icons successfully."
