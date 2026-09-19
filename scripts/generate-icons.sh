#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SRC_DIR="$ROOT_DIR/src"
ICON_DIR="$SRC_DIR/icons"

if ! command -v magick >/dev/null 2>&1; then
  echo "ImageMagick is required. On Arch Linux: sudo pacman -S imagemagick" >&2
  exit 1
fi

mkdir -p "$ICON_DIR"

for size in 16 32 48 128; do
  magick -background none "$SRC_DIR/logo.svg" -resize "${size}x${size}" "$ICON_DIR/icon${size}.png"
done

echo "Icons regenerated from src/logo.svg"
