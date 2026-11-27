# Extension catalog

The goal is a macOS-like workflow, not maximum extension count. The installer
enables the first four stable entries only.

| Category | Extension | UUID / Fedora package | Profile |
| --- | --- | --- | --- |
| Theme | User Themes | `user-theme@gnome-shell-extensions.gcampax.github.com` / `gnome-shell-extension-user-theme` | Required |
| Dock | Dash to Dock | `dash-to-dock@micxgx.gmail.com` / `gnome-shell-extension-dash-to-dock` | Required |
| Shell styling | Blur my Shell | `blur-my-shell@aunetx` / `gnome-shell-extension-blur-my-shell` | Required |
| Tray | AppIndicator | `appindicatorsupport@rgcjonas.gmail.com` / `gnome-shell-extension-appindicator` | Recommended |
| Power | Caffeine | `caffeine@patapon.info` / `gnome-shell-extension-caffeine` | Optional |
| Phone integration | GSConnect | `gsconnect@andyholmes.github.io` / `gnome-shell-extension-gsconnect` | Optional |
| Clipboard | Clipboard Indicator | `clipboard-indicator@tudmotu.com` | Optional; Extension Manager |
| Shell controls | Just Perfection | `just-perfection-desktop@just-perfection` | Optional; Extension Manager |
| Alt-Tab | Coverflow Alt-Tab | `CoverflowAltTab@palatis.blogspot.com` | Optional |
| Effects | Burn My Windows | `burn-my-windows@schneegans.github.com` | Optional |
| System monitor | Vitals | `Vitals@CoreCoding.com` | Optional |
| Notifications | Notification Banner | `notification-banner@VitalyOstanin` | Enabled; top-right macOS-style banners |

Install optional entries through GNOME Extensions or Extension Manager after
confirming that they support the current GNOME Shell. Do not enable multiple dock,
overview-replacement, or window-effect extensions simultaneously.

Fedora packages are preferred because they track the Fedora GNOME stack. Missing
or incompatible optional entries are reported rather than force-enabled, avoiding
login loops and broken Shell UI after a GNOME update.
