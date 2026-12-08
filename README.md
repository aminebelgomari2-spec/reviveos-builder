# BazaarOS

BazaarOS is a Debian 13 Trixie live system with an XFCE desktop styled around a macOS-inspired top bar and Plank dock.

## Included
- Debian 13 Trixie live system
- XFCE desktop, Arc-Dark theme and Papirus icons
- Plank dock and compact top panel
- NetworkManager, Wi-Fi, Bluetooth, audio and battery tools
- Firefox ESR, Thunar, terminal and system utilities
- Calamares installer packages
- zram and conservative system tuning
- Separate amd64 and arm64 GitHub Actions builds

## Build
The GitHub Actions workflow uses the supplied ReviveOS build method: a privileged Debian Trixie Docker container on each native architecture runner. It installs the matching GRUB packages, runs `lb clean --purge`, calls `auto/config`, then runs `lb build`.

Run **Actions → Build BazaarOS → Run workflow** and choose a new version tag. The ISO and SHA256 file are attached to the GitHub Release.

Live login: `user` / `live`.

## Notes
The amd64 image targets Intel/AMD PCs. The arm64 image targets compatible ARM64 devices; Apple Silicon generally requires a suitable virtual machine and is not guaranteed to boot as a generic PC ISO.
