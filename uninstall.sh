#!/usr/bin/env bash
# Glyph - remove the Glyph session. KDE and your files are not touched.
#
# Usage:  ./uninstall.sh            remove Glyph, keep the packages
#         ./uninstall.sh --packages also remove labwc, foot, swaybg ...
set -euo pipefail
CONF="${XDG_CONFIG_HOME:-$HOME/.config}"
DATA="${XDG_DATA_HOME:-$HOME/.local/share}"

[[ $EUID -eq 0 ]] && { echo "Run this as your normal user." >&2; exit 1; }

echo ":: Removing the Glyph session (asks for your password)"
sudo rm -f /usr/share/wayland-sessions/glyph.desktop /usr/local/bin/glyph-* /usr/share/xdg-desktop-portal/portals/glyph.portal \
  /usr/share/dbus-1/services/org.freedesktop.impl.portal.desktop.glyph.service
sudo rm -rf /usr/local/lib/glyph /usr/local/share/glyph /usr/local/share/fonts/glyph
rm -f "$CONF/fontconfig/conf.d/45-glyph-font.conf"
sudo rm -rf /usr/share/locale/glyph_en /usr/share/locale/glyph_nl
sudo rm -f /usr/share/polkit-1/actions/org.glyph.apt.policy
# your Glyph settings go too; a copy is kept in ~/.config/glyph.removed (delete it when you like)
[ -d "$CONF/glyph" ] && { rm -rf "$CONF/glyph.removed"; cp -a "$CONF/glyph" "$CONF/glyph.removed"; }
rm -rf "$CONF/glyph" "$DATA/themes/Glyph" "$DATA/icons/Glyph" "$DATA/icons/Glyph-b" "$DATA/icons/GlyphLetters"
case "$(gsettings get org.gnome.desktop.interface cursor-theme 2>/dev/null)" in "'Glyph'"|"'Glyph-b'") gsettings reset org.gnome.desktop.interface cursor-theme ;; esac
rm -f "$CONF/xdg-desktop-portal/glyph-portals.conf" "$DATA"/applications/glyph-*.desktop "$CONF/glyph-mimeapps.list"
# app colours that glyph-theme made (only files that are ours)
rm -rf "$HOME/.themes/Glyph"      # the copy for Flatpak apps
rm -f "$DATA"/gtksourceview-*/styles/glyph.xml "$CONF/qt5ct/colors/Glyph.conf" "$CONF/qt6ct/colors/Glyph.conf"
for f in "$CONF/qt5ct/qt5ct.conf" "$CONF/qt6ct/qt6ct.conf"; do grep -qs "Glyph.conf" "$f" && rm -f "$f"; done
grep -qs "Glyph colours come from" "$CONF/foot/foot.ini" && rm -f "$CONF/foot/foot.ini"
for f in "$DATA"/applications/libreoffice*.desktop; do grep -qs "X-Glyph-LibreOffice" "$f" && rm -f "$f"; done
for css in {"$HOME"/.mozilla,"$CONF"/mozilla}/firefox/*/chrome/userChrome.css {"$HOME"/.thunderbird,"$CONF"/thunderbird}/*/chrome/user{Chrome,Content}.css; do { head -c 8 "$css" 2>/dev/null || true; } | grep -q "glyph" && rm -f "$css"; done
for uj in {"$HOME"/.thunderbird,"$CONF"/thunderbird}/*/user.js; do [ -f "$uj" ] && sed -i 's/"\(mail.tabs.drawInTitlebar\|mailnews.start_page.enabled\|mail.inappnotifications.donation_enabled\)", false/"\1", true/' "$uj"; done

# labwc-glyph back to Debian's own labwc
if dpkg-query -W -f='${Version}' labwc 2>/dev/null | grep -q glyph; then
  echo ":: Putting back Debian's own labwc"
  # the labwc of your Debian release (also when Debian has updated it since)
  REL=$(. /etc/os-release 2>/dev/null; echo "${VERSION_CODENAME:-trixie}")
  sudo apt-get install -y --allow-downgrades "labwc/$REL" || sudo apt-get install -y --allow-downgrades "labwc=0.8.3-1" || true
fi

if [[ "${1:-}" == "--packages" ]]; then
  echo ":: Removing the packages Glyph added"
  sudo apt-get remove -y labwc swaybg xdg-desktop-portal-wlr brightnessctl waybar fuzzel mako-notifier swaylock swayidle wtype
  echo "   (foot and fonts-ibm-plex are kept: you may use them in KDE too)"
fi
echo " ✓ Glyph is removed. Next login: pick your old desktop (Plasma, GNOME …)."
[ -d /usr/share/sddm/themes/glyph ] || [ -d /boot/grub/themes/glyph ] || [ -d /usr/share/plymouth/themes/glyph ] &&
  echo "   The Glyph start-up look is still on. Remove it with: extras/boot/install-boot.sh --remove"
exit 0
