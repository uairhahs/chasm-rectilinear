#!/bin/bash
# Selection highlights: a hairline rounded square with a breath of fill, the same
# for both rows. All values come from tokens.sh. Requires rsvg-convert.
# usage: make_selection.sh [OUTDIR]   (default: ../rectilinear/icons)
set -euo pipefail

HERE=$(dirname "$0")
. "$HERE/tokens.sh"
OUT=${1:-"$HERE/../rectilinear/icons"}
mkdir -p "$OUT"

make() { # IMAGE_SIZE FILE ON_SCREEN_SIZE
  awk -v px="$3" -v inset="$INSET_PCT" -v r="$RADIUS_PX" -v line="$LINE_PX" -v tint="$TINT" \
    -v fill="$FILL_OPACITY" -v ink="$LINE_OPACITY" 'BEGIN {
    off = px * inset / 100 + line / 2; side = px - 2 * off
    printf "<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 %s %s\"><rect x=\"%.2f\" y=\"%.2f\" width=\"%.2f\" height=\"%.2f\" rx=\"%s\" fill=\"%s\" fill-opacity=\"%s\" stroke=\"%s\" stroke-width=\"%s\" stroke-opacity=\"%s\"/></svg>\n", px, px, off, off, side, side, r, tint, fill, tint, line, ink
  }' | rsvg-convert -w "$1" -h "$1" -o "$2"
}

make 432 "$OUT/selection_big.png" "$BIG_SELECTION_PX"
make 192 "$OUT/selection_small.png" "$SMALL_SELECTION_PX"
