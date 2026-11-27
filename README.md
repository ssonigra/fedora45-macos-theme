# Fedora 45 macOS-style dark desktop

Reproducible GNOME 51 configuration for Fedora 45 Workstation. It uses the
open-source WhiteSur theme family as the visual foundation and keeps the
configuration reversible.

## What it configures

- WhiteSur Dark GTK, GNOME Shell, icons, and cursor theme
- Dark appearance, macOS-like window buttons, compact typography, and animations
- Bottom centered dock with Dash to Dock and a translucent/blurred shell
- AppIndicator support for tray applications
- Ptyxis terminal UI with a dark macOS-like profile, font, cursor, and spacing
- GNOME 51 lock-screen customization with a blurred/custom clock style
- Original dark aurora wallpaper applied to desktop and lock screen
- Top-right notification banners with compact rounded macOS-like styling
- macOS-like shortcuts and a documented compatibility-aware extension catalog

It does not enable every extension at once. GNOME Shell extensions can conflict
and many break between GNOME releases. See [`docs/extensions.md`](docs/extensions.md)
for the catalog, compatibility policy, and known conflicts.

The lock-screen additions are installed by `scripts/install-lockscreen.sh`:
Lockscreen Studio and Lock screen background. Both are installed only inside a
live GNOME session, and both advertise GNOME 51 support.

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

The installer never changes your shell, prompt, aliases, startup files, terminal
shortcuts, or default terminal command. It only changes Ptyxis visual settings.
This project does not redistribute Apple fonts or proprietary artwork. It uses
Inter and JetBrains Mono, which are suitable open font defaults.
