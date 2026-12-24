#!/bin/bash
# Render every OS logo as a fine outline of the same size and line width: from its
# vector in os-logos where there is one, else traced from the picture in os-src.
# usage: make_os_icons.sh [ICONDIR]   (default: ../rectilinear/icons)
# Requires rsvg-convert and ImageMagick.
set -euo pipefail
HERE=$(dirname "$0")
# shellcheck source=tokens.sh
source "$HERE/tokens.sh"
# shellcheck source=halo.sh
source "$HERE/halo.sh"

OUT=${1:-"$HERE/../rectilinear/icons"}
C=$OS_CANVAS BOX=$((OS_CANVAS * OS_CONTENT_PCT / 100))
T=$(mktemp -d); trap 'rm -rf "$T"' EXIT

# logos that are line art already: an outline would only thicken them
LINE_ART=" os_cent os_debian os_kali os_linux os_neon os_openbsd os_tails "

for src in "$HERE"/os-logos/*.svg; do
  name=$(basename "$src" .svg)
  d=$(grep -o ' d="[^"]*"' "$src" | head -1)
  # the 24-unit logo grid fills the box
  view=$(awk -v p="$OS_CONTENT_PCT" 'BEGIN { v = 2400 / p; o = 12 - v / 2; print o, o, v, v }')
  if [[ $LINE_ART == *" $name "* ]]; then
    paint="fill=\"$INK\""
  else
    w=$(awk -v s="$OS_STROKE" -v b="$BOX" 'BEGIN { print s * 24 / b }')
    paint="fill=\"none\" stroke=\"$INK\" stroke-width=\"$w\" stroke-linejoin=\"round\""
  fi
  printf '<svg xmlns="http://www.w3.org/2000/svg" viewBox="%s"><path %s%s/></svg>' "$view" "$paint" "$d" |
    rsvg-convert -w "$C" -h "$C" -o "$T/logo.png"
  halo "$T/logo.png" "$OUT/$name.png" "$C"
done

# Traced: the edge of the whole shape, and of its light parts, at twice the size.
trace() { # PICTURE
  local name t bbox mean m
  name=$(basename "$1" .png); t="$T/$name"; mkdir "$t"
  bbox=$(magick "$1" -alpha extract -threshold 10% -format %@ info:)
  magick "$1" -crop "$bbox" +repage -filter Lanczos -resize "$((BOX * 2))x$((BOX * 2))" \
    -background none -gravity center -extent "$((C * 2))x$((C * 2))" "$t/big.png"
  magick "$t/big.png" -alpha extract -blur 0x2 -threshold 50% "$t/shape.png"
  # around the shape goes its own mean colour, so only what is inside it counts
  mean=$(magick "$t/big.png" -resize 1x1! -alpha off -format '%[pixel:p{0,0}]' info:)
  magick "$t/big.png" -background "$mean" -alpha remove -colorspace Gray -blur 0x2 \
    -auto-threshold OTSU "$t/shape.png" -compose Multiply -composite "$t/light.png"
  for m in shape light; do
    magick "$t/$m.png" -morphology EdgeIn "Disk:$((OS_STROKE * 3 / 2))" "$t/$m-edge.png"
  done
  magick "$t/shape-edge.png" "$t/light-edge.png" -compose Lighten -composite -resize 50% \
    -background "$INK" -alpha shape "$t/logo.png"
  halo "$t/logo.png" "$OUT/$name.png" "$C"
}
export MAGICK_THREAD_LIMIT=2
for src in "$HERE"/os-src/*.png; do
  while [ "$(jobs -rp | wc -l)" -ge 8 ]; do wait -n; done
  trace "$src" &
done
while [ -n "$(jobs -rp)" ]; do wait -n; done
