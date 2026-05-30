#!/usr/bin/env bash
# Render cdn-star-logo-clean.svg to PNG-24 with transparency
# Requires: rsvg-convert (librsvg)
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
ROOT="$(dirname "$SCRIPT_DIR")"
SRC="$ROOT/src/cdn-star-logo-clean.svg"
OUT="$ROOT/renders/cdn-star-logo-clean-1024.png"

mkdir -p "$ROOT/renders"
rsvg-convert -w 1024 -h 1024 "$SRC" -o "$OUT"
echo "Rendered: $OUT ($(stat -c%s "$OUT") bytes)"
