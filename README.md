# Fedora 45 macOS-style dark desktop

Reproducible GNOME 51 configuration for Fedora 45 Workstation. It uses the
open-source WhiteSur theme family as the visual foundation and keeps the
configuration reversible.

## What it configures

- WhiteSur Dark GTK, GNOME Shell, icons, and cursor theme
- Dark appearance, macOS-like window buttons, compact typography, and animations
- Bottom centered dock with Dash to Dock and a translucent/blurred shell
- AppIndicator support for tray applications
- Kitty terminal with a dark macOS-like profile, blur, padding, and tabs
- Zsh prompt (and Starship integration when it is already installed), with existing shell files backed up first
- macOS-like shortcuts and a documented compatibility-aware extension catalog

It does not enable every extension at once. GNOME Shell extensions can conflict
and many break between GNOME releases. See [`docs/extensions.md`](docs/extensions.md)
for the catalog, compatibility policy, and known conflicts.

## Install

```bash
git clone https://github.com/ssonigra/fedora45-macos-theme.git
cd fedora45-macos-theme
./install.sh
```

Log out and back in when the installer asks. Backups are stored under
`~/.local/state/fedora45-macos-theme/backups/`.

Use `./install.sh --dry-run` to preview packages. Restore with
`./scripts/restore.sh`; remove project configuration with `./uninstall.sh`.

Fedora 45 Workstation ships GNOME 51. Fedora-packaged extensions are preferred,
and the installer only enables UUIDs that are installed. It leaves GNOME's
extension version validation enabled.

This project does not redistribute Apple fonts or proprietary artwork. It uses
Inter and JetBrains Mono, which are suitable open font defaults.
