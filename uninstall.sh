#!/usr/bin/env bash
set -Eeuo pipefail
repo_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
"$repo_dir/scripts/restore.sh" || true
rm -f "$HOME/.config/kitty/kitty.conf" "$HOME/.config/kitty/current-theme.conf" "$HOME/.config/starship.toml"
rm -f "$HOME/.local/state/fedora45-macos-theme/enabled-extensions"
echo 'Project configuration removed/restored. Packages and themes were intentionally left installed.'
