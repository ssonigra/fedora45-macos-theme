#!/usr/bin/env bash
set -Eeuo pipefail
repo_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
dry_run=false
[[ "${1:-}" == "--dry-run" ]] && dry_run=true
if [[ "${EUID}" -eq 0 ]]; then echo 'Run this as your normal user, not root.' >&2; exit 1; fi
if [[ "$(. /etc/os-release; echo "$ID")" != fedora ]]; then echo 'This installer targets Fedora.' >&2; exit 1; fi
packages=(git curl gnome-tweaks gnome-extensions-app gnome-shell-extension-user-theme gnome-shell-extension-dash-to-dock gnome-shell-extension-blur-my-shell gnome-shell-extension-appindicator gnome-shell-extension-caffeine gnome-shell-extension-gsconnect adw-gtk3-theme kitty zsh)
if $dry_run; then printf 'Would install packages:\n  %s\n' "${packages[*]}"; printf '%s\n' 'Would clone WhiteSur GTK, icon, and cursor themes.'; exit 0; fi
sudo dnf install -y "${packages[@]}"
theme_dir="${XDG_DATA_HOME:-$HOME/.local/share}/themes"
icon_dir="${XDG_DATA_HOME:-$HOME/.local/share}/icons"
mkdir -p "$theme_dir" "$icon_dir"
tmp_dir="$(mktemp -d)"
trap 'rm -rf "$tmp_dir"' EXIT
git clone --depth=1 https://github.com/vinceliuice/WhiteSur-gtk-theme.git "$tmp_dir/gtk"
git clone --depth=1 https://github.com/vinceliuice/WhiteSur-icon-theme.git "$tmp_dir/icons"
git clone --depth=1 https://github.com/vinceliuice/WhiteSur-cursors.git "$tmp_dir/cursors"
"$tmp_dir/gtk/install.sh" -d "$theme_dir" -t blue -c dark -o solid
"$tmp_dir/icons/install.sh" -d "$icon_dir" -t default
"$tmp_dir/cursors/install.sh" -d "$icon_dir"
mkdir -p "$HOME/.config/kitty"
cp "$repo_dir/config/kitty/kitty.conf" "$HOME/.config/kitty/kitty.conf"
cp "$repo_dir/config/kitty/current-theme.conf" "$HOME/.config/kitty/current-theme.conf"
cp "$repo_dir/config/starship.toml" "$HOME/.config/starship.toml"
if command -v starship >/dev/null; then
  if [[ -f "$HOME/.bashrc" ]] && ! grep -q 'starship init bash' "$HOME/.bashrc"; then printf '\n# Fedora 45 macOS-style prompt\neval "$(starship init bash)"\n' >> "$HOME/.bashrc"; fi
  if [[ ! -e "$HOME/.zshrc" ]]; then printf '%s\n' 'eval "$(starship init zsh)"' > "$HOME/.zshrc"; fi
elif [[ ! -e "$HOME/.zshrc" ]]; then
  printf '%s\n' 'PROMPT="%F{cyan}%~%f %F{magenta}❯%f "' > "$HOME/.zshrc"
fi
"$repo_dir/scripts/apply-gnome.sh"
echo 'Done. Log out and back in to reload GNOME Shell and the theme.'
