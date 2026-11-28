#!/bin/sh
# The boot menu of the stick in Glyph's look (build.sh runs this in the
# live-build folder, after copying live-build's menus to config/bootloaders):
#  - UEFI (GRUB): the same Glyph theme as an installed Glyph (extras/boot),
#    instead of live-build's theme with the yellow helmet and a title that
#    lands on top of the picture's text
#  - BIOS (isolinux): a dark Glyph picture instead of the helmet
#  - "Live system" is called "Glyph live"
#   stick-menu.sh REPO PALETTE OUTDIR
set -e
REPO=$1; PAL=$2; OUT=$3
B=config/bootloaders
G=$B/grub-pc
I=$B/isolinux

# what live-build gave us (in the build output, to see what changed)
{ echo "== files"; find "$G" "$I" -maxdepth 2 2>/dev/null | sort
  for f in "$G"/*.cfg "$G"/*/theme.txt "$I"/*.cfg; do [ -f "$f" ] && { echo "== $f"; cat "$f"; }; done
} > "$OUT/bootmenu-before.txt" 2>&1 || true

# 1. GRUB: Glyph's theme, made by extras/boot/install-boot.sh (nothing installed, only made)
T=$(find "$G" -name theme.txt 2>/dev/null | head -n1)
if [ -n "$T" ]; then
  TD=$(dirname "$T")
  K=$(mktemp -d)
  GLYPH_BOOT_SYSTEM=1 GLYPH_PALETTE="$PAL" GLYPH_BOOT_RES=1920x1080 GLYPH_BOOT_KEEP="$K" \
    sh "$REPO/extras/boot/install-boot.sh" --check grub
  rm -f "$TD"/*.png "$TD"/*.svg "$TD"/theme.txt
  cp "$K"/grub/* "$TD/"
  rm -rf "$K"
  # live-build's menu loads no fonts of its own: load Glyph's (the theme asks for them by name)
  REL=${TD#"$G"}
  CFG=$G/config.cfg
  [ -f "$CFG" ] || CFG=$G/grub.cfg
  for f in "$TD"/*.pf2; do
    [ -e "$f" ] && echo "loadfont /boot/grub$REL/$(basename "$f")" >> "$CFG"
  done
  # the theme is laid out for 1920x1080: ask GRUB for that (or what the screen can do)
  if grep -rq 'set gfxmode=' "$G"; then
    { grep -rl 'set gfxmode=' "$G" || true; } | xargs -r sed -i 's/set gfxmode=.*/set gfxmode=1920x1080,auto/'
  else
    { echo 'set gfxmode=1920x1080,auto'; cat "$CFG"; } > "$CFG.new" && mv "$CFG.new" "$CFG"
  fi
  # the picture behind the menu: Glyph's background instead of Debian's
  # (live-build's theme.cfg sets the theme inside "if background_image ...")
  if [ -f "$TD/bg.png" ]; then cp "$TD/bg.png" "$G/splash.png"; fi
  echo "  GRUB: Glyph theme in /boot/grub$REL ($(ls "$TD" | wc -l) files)"
else
  echo "  GRUB: no theme.txt from live-build, left as it is"
fi
rm -f "$G"/splash.svg*

# 2. isolinux (BIOS): a dark Glyph picture (640x480) instead of the helmet
if [ -d "$I" ]; then
  rm -f "$I"/splash.svg* "$I"/splash.png
  python3 "$REPO/extras/iso/make-splash.py" "$PAL" "$I/splash.png"
  # the chosen line: tan with dark letters instead of blue
  . "$PAL"
  { grep -rl 'menu color sel' "$I" "$B"/syslinux_common 2>/dev/null || true; } | xargs -r sed -i \
    "s/^\([[:space:]]*menu color sel[[:space:]]\).*/\1* #ff${GLYPH_LO#\#} #ff${GLYPH_TAN#\#} none/"
  echo "  isolinux: Glyph picture"
fi

# 3. the names in both menus
{ grep -rl 'Live system' "$B" || true; } | xargs -r sed -i 's/Live system/Glyph live/g'

{ echo "== after"; for f in "$G"/theme.cfg "$T" "$G"/config.cfg "$I"/stdmenu.cfg "$B"/syslinux_common/stdmenu.cfg; do [ -f "$f" ] && { echo "== $f"; cat "$f"; }; done
} > "$OUT/bootmenu-after.txt" 2>&1 || true
