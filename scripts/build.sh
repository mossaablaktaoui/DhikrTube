#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SRC_DIR="$ROOT_DIR/src"
MANIFEST_DIR="$ROOT_DIR/manifests"
DIST_DIR="$ROOT_DIR/dist"
TARGET="${1:-all}"

case "$TARGET" in
  chromium|firefox|all) ;;
  *)
    echo "Usage: $0 [chromium|firefox|all]" >&2
    exit 1
    ;;
esac

VERSION="$(python3 - "$MANIFEST_DIR/chromium.json" <<'PY'
import json, sys
with open(sys.argv[1], encoding='utf-8') as f:
    print(json.load(f)['version'])
PY
)"

COMMON_FILES=(
  content.js
  page-skipper.js
  popup.css
  popup.html
  popup.js
  logo.svg
)

validate_source() {
  for file in "${COMMON_FILES[@]}"; do
    [[ -f "$SRC_DIR/$file" ]] || { echo "Missing src/$file" >&2; exit 1; }
  done

  for size in 16 32 48 128; do
    [[ -f "$SRC_DIR/icons/icon${size}.png" ]] || {
      echo "Missing src/icons/icon${size}.png. Run ./scripts/generate-icons.sh" >&2
      exit 1
    }
  done

  python3 -m json.tool "$MANIFEST_DIR/chromium.json" >/dev/null
  python3 -m json.tool "$MANIFEST_DIR/firefox.json" >/dev/null

  if command -v node >/dev/null 2>&1; then
    node --check "$SRC_DIR/content.js" >/dev/null
    node --check "$SRC_DIR/page-skipper.js" >/dev/null
    node --check "$SRC_DIR/popup.js" >/dev/null
  fi
}

build_one() {
  local target="$1"
  local manifest="$MANIFEST_DIR/$target.json"
  local out_dir="$DIST_DIR/$target"
  local browser_name

  if [[ "$target" == "chromium" ]]; then
    browser_name="Chromium"
  else
    browser_name="Firefox"
  fi

  rm -rf "$out_dir"
  mkdir -p "$out_dir/icons"

  for file in "${COMMON_FILES[@]}"; do
    cp "$SRC_DIR/$file" "$out_dir/$file"
  done
  cp "$SRC_DIR"/icons/*.png "$out_dir/icons/"
  cp "$manifest" "$out_dir/manifest.json"

  local package="$DIST_DIR/DhikrTube-${browser_name}-${VERSION}.zip"
  rm -f "$package"
  (
    cd "$out_dir"
    zip -qr "$package" .
  )

  echo "Built $target -> $package"
}

validate_source
mkdir -p "$DIST_DIR"

if [[ "$TARGET" == "all" || "$TARGET" == "chromium" ]]; then
  build_one chromium
fi

if [[ "$TARGET" == "all" || "$TARGET" == "firefox" ]]; then
  build_one firefox
fi
