#!/usr/bin/env bash
set -Eeuo pipefail
repo_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
state_dir="${XDG_STATE_HOME:-$HOME/.local/state}/fedora45-macos-theme"
backup_dir="$state_dir/backups/$(date +%Y%m%d-%H%M%S)"
mkdir -p "$backup_dir"
if [[ -z "${DBUS_SESSION_BUS_ADDRESS:-}" ]]; then echo 'No GNOME D-Bus session detected; run this inside the desktop session.'; exit 0; fi
dconf dump / > "$backup_dir/dconf.ini"
wallpaper_dir="${XDG_DATA_HOME:-$HOME/.local/share}/backgrounds"
mkdir -p "$wallpaper_dir"
preferred_wallpaper="$(find "$wallpaper_dir" -maxdepth 1 -type f -iname '*MacTahoe*night*.jpeg' -print -quit 2>/dev/null || true)"
if [[ -n "$preferred_wallpaper" ]]; then
  wallpaper_uri="file://$preferred_wallpaper"
else
  cp "$repo_dir/wallpapers/fedora-aurora-dark.svg" "$wallpaper_dir/fedora-aurora-dark.svg"
  wallpaper_uri="file://$wallpaper_dir/fedora-aurora-dark.svg"
fi
gsettings set org.gnome.desktop.background picture-uri "$wallpaper_uri"
gsettings set org.gnome.desktop.background picture-uri-dark "$wallpaper_uri"
gsettings set org.gnome.desktop.screensaver picture-uri "$wallpaper_uri"
gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'
gsettings set org.gnome.desktop.interface gtk-theme 'WhiteSur-Dark-solid-blue'
gsettings set org.gnome.desktop.interface icon-theme 'WhiteSur-dark'
gsettings set org.gnome.desktop.interface cursor-theme 'WhiteSur-cursors'
gsettings set org.gnome.shell.extensions.user-theme name 'WhiteSur-Dark-solid-blue' 2>/dev/null || true
gsettings set org.gnome.desktop.interface font-name 'Inter 11' 2>/dev/null || true
gsettings set org.gnome.desktop.interface monospace-font-name 'JetBrains Mono 11' 2>/dev/null || true
gsettings set org.gnome.desktop.wm.preferences button-layout 'close,minimize,maximize:'
gsettings set org.gnome.desktop.wm.preferences action-double-click-titlebar 'toggle-maximize'
gsettings set org.gnome.desktop.interface enable-animations true
if gsettings writable org.gnome.Ptyxis interface-style >/dev/null 2>&1; then
  gsettings set org.gnome.Ptyxis interface-style 'dark'
  gsettings set org.gnome.Ptyxis font-name 'JetBrains Mono 12'
  gsettings set org.gnome.Ptyxis cursor-shape 'ibeam'
  gsettings set org.gnome.Ptyxis cursor-blink-mode 'on'
  gsettings set org.gnome.Ptyxis disable-padding false
fi
if gsettings writable org.gnome.shell.extensions.blur-my-shell.panel style-panel >/dev/null 2>&1; then
  gsettings set org.gnome.shell.extensions.blur-my-shell.panel blur true
  gsettings set org.gnome.shell.extensions.blur-my-shell.panel sigma 24
  gsettings set org.gnome.shell.extensions.blur-my-shell.panel brightness 0.72
  gsettings set org.gnome.shell.extensions.blur-my-shell.panel override-background true
  gsettings set org.gnome.shell.extensions.blur-my-shell.panel style-panel 4
  gsettings set org.gnome.shell.extensions.blur-my-shell.popup blur-notifications true
  gsettings set org.gnome.shell.extensions.blur-my-shell.popup blur-quick-settings true
  gsettings set org.gnome.shell.extensions.blur-my-shell.popup sigma 24
  gsettings set org.gnome.shell.extensions.blur-my-shell.popup brightness 0.62
  gsettings set org.gnome.shell.extensions.blur-my-shell.popup notification-corner-radius 18
  gsettings set org.gnome.shell.extensions.blur-my-shell.popup quick-settings-corner-radius 24
fi
required=(user-theme@gnome-shell-extensions.gcampax.github.com dash-to-dock@micxgx.gmail.com blur-my-shell@aunetx appindicatorsupport@rgcjonas.gmail.com)
enabled=()
mapfile -t installed < <(gnome-extensions list 2>/dev/null || true)
for uuid in "${required[@]}"; do
  if printf '%s\n' "${installed[@]}" | grep -Fxq "$uuid"; then
    gnome-extensions enable "$uuid" || true
    enabled+=("$uuid")
  else
    echo "Skipping unavailable extension: $uuid"
  fi
done
printf '%s\n' "${enabled[@]}" > "$state_dir/enabled-extensions"
if gsettings list-schemas | grep -qx org.gnome.shell.extensions.dash-to-dock; then
  gsettings set org.gnome.shell.extensions.dash-to-dock dock-position 'BOTTOM'
  gsettings set org.gnome.shell.extensions.dash-to-dock extend-height false
  gsettings set org.gnome.shell.extensions.dash-to-dock dock-fixed false
  gsettings set org.gnome.shell.extensions.dash-to-dock autohide true
  gsettings set org.gnome.shell.extensions.dash-to-dock intellihide true
  gsettings set org.gnome.shell.extensions.dash-to-dock icon-size-fixed true
  gsettings set org.gnome.shell.extensions.dash-to-dock dash-max-icon-size 44
fi
echo "GNOME settings applied. Backup: $backup_dir"
