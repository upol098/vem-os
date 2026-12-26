# Building

Host: Debian 13 or recent Ubuntu x86_64, internet access, root privileges and preferably 20 GB free disk space.

```bash
sudo apt update
sudo apt install -y live-build debootstrap xorriso squashfs-tools grub-pc-bin grub-efi-amd64-bin mtools dosfstools
./scripts/build-iso.sh
```

The script purges previous live-build state, runs auto/config, builds the image and writes a SHA-256 checksum next to the ISO.

GitHub Actions runs source validation and builds the ISO on every push to main. The artifact is named `vem-os-alpha-amd64`.

If the build fails, inspect the first package-resolution or live-build error in the Actions log. Do not treat a green source check as proof that an ISO was produced.
