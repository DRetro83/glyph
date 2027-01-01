#!/usr/bin/env bash
# Builds glyph-desktop_<version>_all.deb: Glyph as one Debian package.
#   extras/deb/build.sh [OUTDIR]
# Everything goes where Debian packages belong (/usr/bin, /usr/lib/glyph,
# /usr/share/glyph). Each person gets their own settings at their first
# Glyph sign-in (glyph-setup-user), so the package needs no user.
# ./install.sh stays the way to run Glyph from a git folder (in /usr/local).
set -euo pipefail
cd "$(dirname "$0")/../.."
OUT=$(realpath -m "${1:-dist}")
VER=$(cat VERSION)
PKG=$(mktemp -d)
trap 'rm -rf "$PKG"' EXIT

# the packages Glyph needs: the same list as install.sh (one place to keep it)
# Apps Glyph can do without (a handheld image leaves them out to stay light) are
# Recommends: apt installs them as usual, and they may be removed.
OPTIONAL="atril timeshift"
DEPS=$(sed -n '/^PACKAGES=(/,/^)/p' install.sh | sed '1d;$d' | sed 's/#.*//' | tr -s ' \n' '\n' | grep -v -e '^$' -e '^labwc$' \
  | grep -vxF -f <(tr ' ' '\n' <<<"$OPTIONAL") | sort -u | paste -sd, | sed 's/,/, /g')
EXTRAS=$(sed -n '/^EXTRAS=(/,/^)/p' install.sh | sed '1d;$d' | sed 's/#.*//' | tr -s ' \n' '\n' | grep -v '^$' \
  | sed 's/^nm-connection-editor$/nm-connection-editor | network-manager-gnome/' | paste -sd, | sed 's/,/, /g')
OPTIONAL_REC=$(tr ' ' '\n' <<<"$OPTIONAL" | paste -sd, | sed 's/,/, /g')

# programs
install -d "$PKG/usr/bin" "$PKG/usr/lib/glyph" "$PKG/usr/share/glyph/lang" \
  "$PKG/usr/share/glyph/config/labwc" "$PKG/usr/share/glyph/config/waybar" \
  "$PKG/usr/share/glyph/share/applications" "$PKG/usr/share/glyph/share/xdg-desktop-portal" \
  "$PKG/usr/share/wayland-sessions" "$PKG/usr/share/polkit-1/actions" "$PKG/usr/share/doc/glyph-desktop"
for f in bin/glyph-*; do install -m 755 "$f" "$PKG/usr/bin/"; done
install -m 644 bin/glyph_lang.py "$PKG/usr/lib/glyph/"
install -m 755 share/glyph-apt "$PKG/usr/lib/glyph/"
# the polkit rule points at the helper's real place
sed 's|/usr/local/lib/glyph/glyph-apt|/usr/lib/glyph/glyph-apt|' share/polkit/org.glyph.apt.policy \
  > "$PKG/usr/share/polkit-1/actions/org.glyph.apt.policy"
install -m 755 share/glyph-admin share/glyph-nvidia share/11_glyph_nvidia "$PKG/usr/lib/glyph/"
for l in glyph_en glyph_nl; do
  install -D -m 644 "share/locale/$l/LC_MESSAGES/mate-polkit.mo" "$PKG/usr/share/locale/$l/LC_MESSAGES/mate-polkit.mo"
done
install -D -m 644 share/apt/10glyph-periodic "$PKG/etc/apt/apt.conf.d/10glyph-periodic"
sed 's|/usr/local/lib/glyph/glyph-admin|/usr/lib/glyph/glyph-admin|' share/polkit/org.glyph.admin.policy \
  > "$PKG/usr/share/polkit-1/actions/org.glyph.admin.policy"
sed 's|/usr/local/bin/glyph-session|/usr/bin/glyph-session|' share/wayland-sessions/glyph.desktop \
  > "$PKG/usr/share/wayland-sessions/glyph.desktop"

# what every person gets at their first Glyph sign-in
install -d "$PKG/usr/share/fonts/truetype/glyph"                # Settings -> Appearance -> Font
install -m 644 share/fonts/*.ttf "$PKG/usr/share/fonts/truetype/glyph/"
install -d "$PKG/usr/share/doc/glyph-desktop/fonts"
install -m 644 share/fonts/*-OFL.txt "$PKG/usr/share/doc/glyph-desktop/fonts/"
install -m 644 share/lang/*.txt share/lang/*.help "$PKG/usr/share/glyph/lang/"
install -m 644 config/labwc/{rc.xml,menu.xml,autostart,environment} "$PKG/usr/share/glyph/config/labwc/"
install -m 644 config/waybar/config.jsonc "$PKG/usr/share/glyph/config/waybar/"
install -m 644 share/applications/glyph-*.desktop "$PKG/usr/share/glyph/share/applications/"
install -m 644 share/xdg-desktop-portal/glyph-portals.conf "$PKG/usr/share/glyph/share/xdg-desktop-portal/"
install -D -m 644 share/xdg-desktop-portal/portals/glyph.portal "$PKG/usr/share/xdg-desktop-portal/portals/glyph.portal"
install -d "$PKG/usr/share/dbus-1/services"
sed 's|/usr/local/bin/glyph-portal|/usr/bin/glyph-portal|' share/dbus-1/services/org.freedesktop.impl.portal.desktop.glyph.service \
  > "$PKG/usr/share/dbus-1/services/org.freedesktop.impl.portal.desktop.glyph.service"
install -D -m 644 extras/boot/sddm/vkstyle/glyph/style.qml "$PKG/usr/share/glyph/vkstyle/glyph/style.qml"   # postinst links it for Qt

# documentation (Debian wants the licence and changelog here)
install -m 644 README.md "$PKG/usr/share/doc/glyph-desktop/"
cat > "$PKG/usr/share/doc/glyph-desktop/copyright" <<'EOT'
Format: https://www.debian.org/doc/packaging-manuals/copyright-format/1.0/
Upstream-Name: Glyph
Source: https://github.com/DRetro83/glyph

Files: *
Copyright: DRetro83 and Glyph contributors
License: GPL-3
 On Debian systems, the full text of the GNU General Public License
 version 3 can be found in /usr/share/common-licenses/GPL-3.

Files: /usr/share/fonts/truetype/glyph/*
Copyright: the authors of Workbench, Share Tech Mono, DotGothic16, Courier Prime, Space Mono and Nova Mono
License: OFL-1.1
 The SIL Open Font License, with each font's own copyright line, is in
 /usr/share/doc/glyph-desktop/fonts.
EOT
# Debian's own changelog format (short), and Glyph's full changelog as NEWS
{
  echo "glyph-desktop ($VER) unstable; urgency=medium"
  echo
  echo "  * Glyph $VER. See NEWS.md.gz for everything that changed."
  echo
  echo " -- DRetro83 <DRetro83@users.noreply.github.com>  $(date -R -d "@$(git log -1 --format=%ct 2>/dev/null || date +%s)")"
} | gzip -9n > "$PKG/usr/share/doc/glyph-desktop/changelog.gz"
gzip -9n < CHANGELOG.md > "$PKG/usr/share/doc/glyph-desktop/NEWS.md.gz"

# no compiled Python in the package
find "$PKG" -name __pycache__ -prune -exec rm -rf {} +

install -d "$PKG/DEBIAN"
SIZE=$(du -sk --exclude=DEBIAN "$PKG" | cut -f1)
cat > "$PKG/DEBIAN/control" <<EOF
Package: glyph-desktop
Version: $VER
Architecture: all
Maintainer: DRetro83 <DRetro83@users.noreply.github.com>
Installed-Size: $SIZE
Section: x11
Priority: optional
Homepage: https://github.com/DRetro83/glyph
Depends: labwc (>= 0.8.3-1+glyph3) | labwc (>= 0.8.3), $DEPS
Recommends: $OPTIONAL_REC, ddcutil, upower, python3-evdev, wvkbd, cliphist, gtklock-playerctl-module, libfuse2t64 | libfuse2, $EXTRAS, libpam-gnome-keyring | kwallet6 | libkf5wallet-bin
Description: Glyph, a calm text-first desktop for Debian
 A complete desktop built from small parts: labwc windows, a taskbar,
 start menu, quick settings, Settings, Files, Music, Software and more,
 all in one look (IBM Plex Mono, ten system colours, dark, OLED or light).
 .
 Pick "Glyph" on the login screen. Each person gets their own Glyph
 settings the first time they sign in.
EOF

cat > "$PKG/DEBIAN/postinst" <<'EOF'
#!/bin/sh
set -e
# Vivaldi's source from Glyph before 1.0.12 was for amd64 only: on an arm64 machine
# (a Glyph handheld) Vivaldi could not install. Now the machine's own architecture.
f=/etc/apt/sources.list.d/vivaldi.list
a=$(dpkg --print-architecture)
if [ "$1" = configure ] && [ -f "$f" ] && [ "$a" = arm64 ] && grep -q 'arch=amd64 signed-by=/usr/share/keyrings/vivaldi.gpg' "$f"; then
  sed -i 's/arch=amd64 signed-by=/arch=arm64 signed-by=/' "$f"
  echo "glyph-desktop: Vivaldi's package source is now for arm64"
fi
if [ "$1" = configure ] && [ -x /usr/local/bin/glyph-theme ]; then
  echo "glyph-desktop: an older Glyph from ./install.sh is still in /usr/local." >&2
  echo "glyph-desktop: remove it with ./uninstall.sh (your settings stay) so only this one is used." >&2
fi
# the Glyph look for the sign-in screen's on-screen keyboard: Qt finds styles only in its own folder
if [ "$1" = configure ]; then
  for q in /usr/lib/*/qt6/qml /usr/lib/*/qt5/qml; do
    [ -d "$q/QtQuick/VirtualKeyboard" ] || continue
    mkdir -p "$q/QtQuick/VirtualKeyboard/Styles"
    ln -sfn /usr/share/glyph/vkstyle/glyph "$q/QtQuick/VirtualKeyboard/Styles/glyph"
  done
fi
exit 0
EOF
chmod 755 "$PKG/DEBIAN/postinst"

cat > "$PKG/DEBIAN/postrm" <<'EOF'
#!/bin/sh
set -e
if [ "$1" = remove ] || [ "$1" = purge ]; then
  for l in /usr/lib/*/qt6/qml/QtQuick/VirtualKeyboard/Styles/glyph /usr/lib/*/qt5/qml/QtQuick/VirtualKeyboard/Styles/glyph; do
    [ -L "$l" ] && rm -f "$l"
  done
fi
exit 0
EOF
chmod 755 "$PKG/DEBIAN/postrm"

mkdir -p "$OUT"
DEB="$OUT/glyph-desktop_${VER}_all.deb"
dpkg-deb --root-owner-group --build "$PKG" "$DEB" >/dev/null
echo "$DEB"
