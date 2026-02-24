#!/usr/bin/env bash
set -euo pipefail

OUT_DIR="${1:-./out_bootanimation}"
mkdir -p "$OUT_DIR/part0" "$OUT_DIR/part1"
cp "$(dirname "$0")/desc.txt" "$OUT_DIR/desc.txt"

if ! command -v convert >/dev/null 2>&1; then
  echo "ImageMagick 'convert' is required to generate PNG frames."
  exit 1
fi

for i in $(seq 0 29); do
  frame=$(printf "%05d" "$i")
  angle=$((i * 12))
  convert -size 1080x2340 xc:'#050505' \
    -fill '#28F7A1' -stroke none \
    -draw "circle 540,1170 540,$((1170-180))" \
    -fill '#0D0D0D' -draw "circle 540,1170 540,$((1170-140))" \
    -fill '#28F7A1' -pointsize 120 -gravity center -annotate ${angle} 'DEXOS' \
    "$OUT_DIR/part0/${frame}.png"
done

cp "$OUT_DIR/part0/00029.png" "$OUT_DIR/part1/00000.png"

(
  cd "$OUT_DIR"
  zip -r9 bootanimation.zip desc.txt part0 part1 >/dev/null
)

echo "Boot animation generated at: $OUT_DIR/bootanimation.zip"
