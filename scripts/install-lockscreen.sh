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
)
for archive in "${extensions[@]}"; do
  curl -fsSL "https://extensions.gnome.org/extension-data/$archive" -o "$tmp_dir/$archive"
  gnome-extensions install --force "$tmp_dir/$archive"
done

current="$(gsettings get org.gnome.shell enabled-extensions)"
for uuid in 'lockscreen-studio@pedro.projects' 'unlockDialogBackground@sun.wxg@gmail.com'; do
  case "$current" in
    *"$uuid"*) ;;
    *) current="${current%]}"; [[ "$current" != '[' ]] && current+=", "; current+="'$uuid']" ;;
  esac
done
gsettings set org.gnome.shell enabled-extensions "$current"
echo 'Lock-screen extensions installed and enabled.'
