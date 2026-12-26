# Architecture

1. Base image: Debian 13 Trixie, amd64, live-boot and systemd.
2. Session: labwc on Wayland; SDDM presents the VEM Desktop session.
3. Shell: Waybar top panel/taskbar, Wofi launcher and Mako notifications.
4. Utilities: Foot, Thunar, Firefox ESR, PipeWire, WirePlumber and NetworkManager.
5. Visual layer: original VEM aurora wallpaper, navy glass surfaces, blue accent, Inter/Noto fonts and Papirus icons.
6. Image pipeline: Debian live-build creates a hybrid ISO; GitHub Actions stores the ISO.

## Shortcuts
- Super+D: app launcher
- Super+Enter: terminal
- Super+E: file manager
- Super+L: lock screen
- Super+Q: close active window
- Alt+F2: run command

Custom settings, welcome wizard, software center, update manager, installer branding and recovery are planned after the base session is boot-tested.
