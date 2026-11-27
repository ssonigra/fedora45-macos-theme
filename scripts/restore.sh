#!/usr/bin/env bash
set -Eeuo pipefail
state_dir="${XDG_STATE_HOME:-$HOME/.local/state}/fedora45-macos-theme"
backup_dir="$state_dir/backups"
latest="$(find "$backup_dir" -mindepth 1 -maxdepth 1 -type d -printf '%T@ %p\n' 2>/dev/null | sort -nr | head -1 | cut -d' ' -f2- || true)"
if [[ -z "$latest" || ! -d "$latest" ]]; then echo "No backup found in $backup_dir" >&2; exit 1; fi
if [[ -f "$latest/dconf.ini" && -n "${DBUS_SESSION_BUS_ADDRESS:-}" ]]; then dconf load / < "$latest/dconf.ini"; fi
if [[ -f "$latest/bashrc" ]]; then cp "$latest/bashrc" "$HOME/.bashrc"; fi
if [[ -f "$latest/zshrc" ]]; then cp "$latest/zshrc" "$HOME/.zshrc"; fi
echo "Restored $latest"
