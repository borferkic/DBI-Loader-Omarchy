#!/usr/bin/env bash
# Install DBI Loader Omarchy for the current user (no root needed).
#   ./install.sh            install or update
#   ./install.sh --remove   uninstall (keeps ~/.config/dbi-loader and ~/.cache/dbi-loader)
set -euo pipefail

SRC="$(cd "$(dirname "$0")" && pwd)"
BIN="$HOME/.local/bin/dbi-loader"
ICONS="$HOME/.local/share/icons/hicolor"
DESKTOP="$HOME/.local/share/applications/dbi-loader.desktop"

refresh_icons() {
  if command -v gtk-update-icon-cache >/dev/null; then
    gtk-update-icon-cache -f -t "$ICONS" >/dev/null 2>&1 || true
  fi
}

if [[ "${1:-}" == "--remove" ]]; then
  rm -f "$BIN" "$DESKTOP" "$ICONS/scalable/apps/dbi-loader.svg" "$ICONS/scalable/apps/dbi-loader-symbolic.svg" \
        "$ICONS/scalable/actions/dbi-loader-send-symbolic.svg" "$ICONS/scalable/actions/dbi-loader-extract-symbolic.svg"
  refresh_icons
  echo "DBI Loader Omarchy removed."
  exit 0
fi

# Dependencies (Arch / Omarchy package names)
missing=()
/usr/bin/python3 -c 'import gi; gi.require_version("Gtk", "4.0"); gi.require_version("Adw", "1")' 2>/dev/null \
  || missing+=(python-gobject gtk4 libadwaita)
/usr/bin/python3 -c 'import usb.core' 2>/dev/null || missing+=(python-pyusb)
if (( ${#missing[@]} )); then
  echo "Missing packages: ${missing[*]}"
  echo "Install them with:  sudo pacman -S --needed ${missing[*]}"
  exit 1
fi

install -Dm755 "$SRC/dbi-loader" "$BIN"
install -Dm644 "$SRC/icons/dbi-loader.svg" "$ICONS/scalable/apps/dbi-loader.svg"
install -Dm644 "$SRC/icons/dbi-loader-symbolic.svg" "$ICONS/scalable/apps/dbi-loader-symbolic.svg"
install -Dm644 "$SRC/icons/dbi-loader-send-symbolic.svg" "$ICONS/scalable/actions/dbi-loader-send-symbolic.svg"
install -Dm644 "$SRC/icons/dbi-loader-extract-symbolic.svg" "$ICONS/scalable/actions/dbi-loader-extract-symbolic.svg"
mkdir -p "$(dirname "$DESKTOP")"
cat > "$DESKTOP" <<EOF
[Desktop Entry]
Type=Application
Name=DBI Loader
Comment=Install NSP/NSZ/XCI on a Nintendo Switch over USB with DBI
Exec=/usr/bin/python3 $BIN %F
Icon=dbi-loader
Terminal=false
Categories=Utility;
StartupWMClass=com.borizilla.DbiLoader
EOF
refresh_icons
echo "DBI Loader Omarchy installed: open \"DBI Loader\" from the app launcher."

# USB access without root: the Switch in DBIbackend mode is 057e:3000
if ! grep -qs '057e.*3000' /etc/udev/rules.d/*.rules /usr/lib/udev/rules.d/*.rules; then
  echo
  echo "Note: there is no udev rule for the Switch yet, so the USB connection needs root."
  echo "Install the rules with:  yay -S nx-udev   (then reconnect the Switch)"
fi
