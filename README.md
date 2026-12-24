# Rectilinear

## A minimal rEFInd and Chasm theme: fine outline icons on light through glass, Space Mono

![Rectilinear](preview.png)

### Usage

1.  Locate your refind EFI directory. This is commonly `/boot/EFI/refind`
    though it will depend on where you mount your ESP and where rEFInd is
    installed.

2.  Create a folder called `themes` inside it, if it doesn't already exist

3.  Clone this repository and place `rectilinear` subfolder into the `themes` directory.

4.  The `utils` folder regenerates every generated asset, including `preview.png`:
    run `utils/build.sh` after editing `utils/tokens.sh` (colours, shapes, sizes), the glyphs in
    `utils/glyphs`, or the font. OS logos are drawn as outlines of one size and line width: from the vectors in
    `utils/os-logos`, or traced from the pictures in `utils/os-src` where there is none. Colours come from one seed colour via `matugen` (`M3_PRIMARY_SEED` in `tokens.sh`). Needs ImageMagick, `rsvg-convert`, `matugen` and `jq`. The preview is a mock-up
    composited from the real assets, not a screenshot of rEFInd.

5.  To enable the theme add `include themes/rectilinear/theme.conf` at the end of
    `refind.conf`.

6.  You may need to change the default resolution of the rEFInd menu (see refind.conf).

7.  HiDPI screens: fonts are drawn at their native pixel size, so on a large panel
    (for example RefindPlus at native resolution, which scales icons but not text)
    add `font themes/rectilinear/fonts/space-mono-56.png` after the `include` line.
8.  The background can be replaced by any PNG. To match the icons to it, change
    `M3_PRIMARY_SEED` and run `utils/build.sh`.
9.  The earlier look (filled icons in coloured containers) is tagged `v1.0.0`.

Entries should be autodetected and shown with the proper icons.

Manual entries can be done via `menuentry` option (see refind.conf for examples).

Manual entries on the same volume all get the same corner badge, because
rEFInd takes it from the volume, so a current and a fallback kernel look
identical. `utils/make_badged.sh` draws a badge into a copy of an icon
instead, for that entry's `icon` line:

```sh
utils/make_badged.sh os_arch tool_windows_rescue os_arch_previous
```

### Attributions

> This theme is based on the [rEFInd-glassy](https://github.com/Pr0cella/rEFInd-glassy) theme.

> Inherits some OS Icons from [munlik's](https://github.com/munlik/refind-theme-regular) repository.

> Function icon glyphs are [Lucide](https://lucide.dev) (ISC).

> Most OS logos are drawn from [Simple Icons](https://simpleicons.org) (CC0-1.0). The logos belong to their projects and are not part of this theme's licence.

> Background photo by [Veli Batuhan Aytac](https://unsplash.com/photos/Td7YwlcfStI) on Unsplash (Unsplash License).

> Font is [Space Mono](https://fonts.google.com/specimen/Space+Mono) by Colophon Foundry (SIL OFL 1.1).
