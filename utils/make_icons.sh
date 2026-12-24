#!/bin/bash
# Render the function/tool icons, badges, utility OS icons and mouse cursor from
# utils/glyphs: fine outlines on a transparent canvas, no container. All values
# live in tokens.sh. Requires rsvg-convert and ImageMagick.
# usage: make_icons.sh [OUTDIR]   (default: ../rectilinear/icons)
set -euo pipefail

HERE=$(dirname "$0")
. "$HERE/tokens.sh"
. "$HERE/halo.sh"
OUT=${1:-"$HERE/../rectilinear/icons"}
mkdir -p "$OUT"
T=$(mktemp -d); trap 'rm -rf "$T"' EXIT

icon() { # GLYPH OUTFILE [SIZE]
  local C=${3:-$CANVAS} pct=$GLYPH_BOX_PCT stroke=$GLYPH_STROKE view
  # OS-size icons have the OS logos' line width and size (glyphs fill 20 of 24 units)
  if [ "$C" = "$OS_CANVAS" ]; then
    pct=$((OS_CONTENT_PCT * 24 / 20))
    stroke=$(awk -v s="$OS_STROKE" -v c="$C" -v p="$pct" 'BEGIN { print s * 24 / (c * p / 100) }')
  fi
  view=$(awk -v p="$pct" 'BEGIN { v = 2400 / p; o = 12 - v / 2; print o, o, v, v }')
  sed -e '/^<!--/d' -e "s/ viewBox=\"[^\"]*\"/ viewBox=\"$view\"/" -e "s/stroke-width=\"2\"/stroke-width=\"$stroke\"/" \
    -e "s/currentColor/$INK/" "$HERE/glyphs/$1.svg" | rsvg-convert -w "$C" -h "$C" -o "$T/glyph.png"
  halo "$T/glyph.png" "$OUT/$2.png" "$C"
}

icon info                   func_about
icon list-ordered           func_bootorder
icon chevron-left           arrow_left
icon chevron-right          arrow_right
icon cpu                    func_firmware
icon download               func_install
icon lock                   func_csr_rotate
icon rotate-cw              func_reset
icon power                  func_shutdown
icon log-out                func_exit
icon eye-off                func_hidden

# tools row (rEFInd tool_* names)
icon terminal               tool_shell
icon memory-stick           tool_memtest
icon hard-drive             tool_part
icon key-round              tool_mok_tool
icon circle-fading-arrow-up tool_fwupdate
icon cloud-download         tool_netboot
icon life-buoy              tool_rescue
icon history                tool_apple_rescue
icon history                tool_windows_rescue

# volume badges (rEFInd vol_* names)
icon cpu                    vol_efi
icon usb                    vol_external
icon hard-drive             vol_internal
icon network                vol_net
icon disc                   vol_optical

# utility OS icons (no distro logo of their own), at OS-icon size
icon network                os_network "$OS_CANVAS"
icon search                 os_refind "$OS_CANVAS"
icon wrench                 boot_linux "$OS_CANVAS"   # "Arch Repair" entry
icon component              os_unknown "$OS_CANVAS"

# mouse cursor: sharp tilted pointer, straight edge to the right-hand point and a
# long concave sweep back, rounded corners and a soft shadow. rEFInd uses the
# image's top-left as the click point, so the tip sits just inside that corner.
rsvg-convert -w 128 -h 128 -o "$OUT/mouse.png" <<SVG
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 128 128">
  <defs><filter id="s" x="-20%" y="-20%" width="150%" height="150%">
    <feDropShadow dx="0" dy="3" stdDeviation="2.5" flood-color="#000" flood-opacity="0.4"/>
  </filter></defs>
  <path d="M11 10 L86 81 C62 67 26 79 11 118 Z" filter="url(#s)"
        fill="$CURSOR_FILL" stroke="$CURSOR_OUTLINE" stroke-width="7" stroke-linejoin="round"/>
</svg>
SVG
