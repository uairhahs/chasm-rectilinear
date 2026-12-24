# shellcheck shell=bash
# Sourced by the icon scripts, after tokens.sh.

halo() { # IN OUT CANVAS: put a soft dark glow of the drawing's own shape behind it
  local blur=$(($3 / 40))
  magick "$1" \( +clone -alpha extract -morphology Dilate "Disk:$((blur / 2 + 1))" -blur "0x$blur" \
    -evaluate Multiply "$HALO_OPACITY" -background "$HALO" -alpha shape \) \
    +swap -background none -compose Over -flatten "$2"
}
