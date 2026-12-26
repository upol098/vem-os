# VM testing

Use a disposable VM during alpha testing; do not install over a real disk.

Suggested VirtualBox profile:
- Type: Linux / Debian (64-bit)
- RAM: 3072 MB (2048 MB only for constrained smoke tests)
- CPUs: 2
- Disk: 24 GB dynamically allocated
- Firmware: test EFI and BIOS separately
- Display: VMSVGA, 128 MB video memory; enable 3D only if supported
- Network: NAT
- Optical drive: attach the VEM OS ISO

Acceptance checks:
1. Boot menu appears without a kernel panic.
2. Live system reaches SDDM and offers VEM Desktop.
3. labwc shows wallpaper and Waybar.
4. Super+D, Super+Enter and Super+E work.
5. Network, audio, notifications, lock and power controls work.
6. Display resizing and mouse input work.
7. Reboot and shutdown complete cleanly.

A successful ISO build is not proof that the desktop boots. Record screenshots, logs and measured memory use.
