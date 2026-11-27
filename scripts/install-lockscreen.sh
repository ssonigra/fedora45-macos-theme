#!/usr/bin/env bash
set -Eeuo pipefail

if [[ -z "${DBUS_SESSION_BUS_ADDRESS:-}" ]]; then
  echo 'Run this inside the GNOME desktop session.' >&2
  exit 1
fi

tmp_dir="$(mktemp -d)"
trap 'rm -rf "$tmp_dir"' EXIT
extensions=(
  'lockscreen-studiopedro.projects.v11.shell-extension.zip'
  'unlockDialogBackgroundsun.wxggmail.com.v42.shell-extension.zip'
  'notification-bannerVitalyOstanin.v4.shell-extension.zip'
)
for archive in "${extensions[@]}"; do
  curl -fsSL "https://extensions.gnome.org/extension-data/$archive" -o "$tmp_dir/$archive"
  gnome-extensions install --force "$tmp_dir/$archive"
done

current="$(gsettings get org.gnome.shell enabled-extensions)"
for uuid in 'lockscreen-studio@pedro.projects' 'unlockDialogBackground@sun.wxg@gmail.com' 'notification-banner@VitalyOstanin'; do
  case "$current" in
    *"$uuid"*) ;;
    *) current="${current%]}"; [[ "$current" != '[' ]] && current+=", "; current+="'$uuid']" ;;
  esac
done
gsettings set org.gnome.shell enabled-extensions "$current"
# Persist a macOS-like top-right banner layout. These dconf values are read by
# the extension after the next GNOME Shell reload, even before its schema is
# registered in the current Shell process.
dconf write /org/gnome/shell/extensions/notification-banner/horizontal-position "'right'"
dconf write /org/gnome/shell/extensions/notification-banner/vertical-position "'top'"
dconf write /org/gnome/shell/extensions/notification-banner/padding-horizontal '16'
dconf write /org/gnome/shell/extensions/notification-banner/padding-vertical '48'
dconf write /org/gnome/shell/extensions/notification-banner/banner-width '420'
dconf write /org/gnome/shell/extensions/notification-banner/corner-radius '18'
dconf write /org/gnome/shell/extensions/notification-banner/dedupe-title 'true'
dconf write /org/gnome/shell/extensions/notification-banner/show-timestamp 'false'
echo 'Lock-screen extensions installed and enabled.'
