# Design tokens shared by the make_*.sh scripts.
# Change the look here; nothing else hard-codes colours or sizes.

# colours: Material 3 dynamic colour (make_scheme.sh writes scheme.sh), from a
# seed: a hex colour, or a wallpaper colour index (matugen's dominant-colour
# ranking, 0 = most dominant).
M3_SCHEME=scheme-fidelity
M3_PRIMARY_SEED='#bda0fc'     # the wallpaper's lavender
HERE_TOKENS=$(dirname "${BASH_SOURCE[0]}")
# shellcheck source=scheme.sh
[ -f "$HERE_TOKENS/scheme.sh" ] && . "$HERE_TOKENS/scheme.sh"

# icons: fine outlines straight on the wallpaper, no containers. A soft dark halo
# keeps them readable where the wallpaper is bright.
INK=${M3_ON_SURFACE:-}
HALO=${M3_SURFACE:-}
HALO_OPACITY=0.85

# function icons, tools and badges
CANVAS=144
GLYPH_BOX_PCT=66     # the 24-unit glyph grid, % of canvas
GLYPH_STROKE=1.35    # line width on that grid

# OS icons: every logo fits the same box
OS_CANVAS=384
OS_CONTENT_PCT=70    # longest side of the drawn logo, % of canvas
OS_STROKE=6          # line width in canvas pixels (a third of that on a 128 px icon)

# cursor
CURSOR_FILL=$INK
CURSOR_OUTLINE=$HALO

# highlights: a hairline with a breath of fill
TINT=${M3_PRIMARY:-}
INSET_PCT=3          # margin around the shape, % of canvas
FILL_OPACITY=0.10
LINE_OPACITY=0.75
LINE_PX=1.5          # on-screen pixels
BIG_SELECTION_PX=144 # size rEFInd draws the big selection at
SMALL_SELECTION_PX=64
RADIUS_PX=6          # corner radius of both, in on-screen pixels
