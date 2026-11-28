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
  # the picture behind the menu: no Debian picture, Glyph's background
  { grep -rl 'background_image' "$G" || true; } | xargs -r sed -i '/background_image/d'
  echo "  GRUB: Glyph theme in /boot/grub$REL ($(ls "$TD" | wc -l) files)"
else
  echo "  GRUB: no theme.txt from live-build, left as it is"
fi
rm -f "$G"/splash.svg* "$G"/splash.png

# 2. isolinux (BIOS): a dark Glyph picture (640x480) instead of the helmet
if [ -d "$I" ]; then
  rm -f "$I"/splash.svg* "$I"/splash.png
  python3 "$REPO/extras/iso/make-splash.py" "$PAL" "$I/splash.png"
  echo "  isolinux: Glyph picture"
fi

# 3. the names in both menus
{ grep -rl 'Live system' "$B" || true; } | xargs -r sed -i 's/Live system/Glyph live/g'

{ echo "== after"; for f in "$G"/*.cfg "$T" "$I"/*.cfg; do [ -f "$f" ] && { echo "== $f"; cat "$f"; }; done
} > "$OUT/bootmenu-after.txt" 2>&1 || true
