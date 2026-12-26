# VEM OS

A fresh Debian 13 desktop distribution: lightweight Wayland session, coherent glass-inspired styling and reproducible hybrid ISO builds.

**Status: early alpha.** A successful build is not considered a successful release until the ISO has also passed VM boot and desktop checks.

## Reference projects

VEM OS is a new implementation informed by:
- [Lumo OS](https://github.com/salom600/lumo-os): Debian 13, labwc, Waybar, SDDM, small desktop utilities and automated ISO testing.
- [Luma OS](https://github.com/ikarelin/luma-os): coherent defaults, polished visual direction, dock-first workflow and original branding.

No repository files, logos, wallpapers or themes are copied from those projects. See [docs/INSPIRATION.md](docs/INSPIRATION.md).

## Stack

- Debian 13 Trixie / amd64
- labwc Wayland session
- Waybar panel and taskbar, Wofi launcher, Mako notifications
- SDDM, Foot, Thunar, Firefox ESR
- PipeWire, WirePlumber, NetworkManager
- Debian live-build hybrid ISO

## Build

On Debian 13 or Ubuntu x86_64:

```bash
sudo apt update
sudo apt install -y live-build debootstrap xorriso squashfs-tools grub-pc-bin grub-efi-amd64-bin mtools dosfstools
git clone https://github.com/upol098/vem-os.git
cd vem-os
sudo ./scripts/build-iso.sh
```

The ISO and SHA-256 file are created in the repository root. GitHub Actions performs source validation, builds the ISO and uploads the artifact.

## Validate

```bash
make check
```

See [BUILDING](docs/BUILDING.md), [ARCHITECTURE](docs/ARCHITECTURE.md), [VM TESTING](docs/VM-TESTING.md) and [ROADMAP](docs/ROADMAP.md).

## Alpha limitations

Installer integration, custom greeter, graphical settings, software center, update tooling and recovery are not yet complete. Hardware support and memory use must be measured; no performance number is promised until tested.

Original VEM OS source is MIT licensed. Third-party packages retain their own licenses.
