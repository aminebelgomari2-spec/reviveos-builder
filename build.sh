#!/bin/bash
# BazaarOS ISO builder. This build flow is preserved from the supplied working ReviveOS project.
set -euo pipefail

if [ "$(id -u)" -ne 0 ]; then
  echo "Run this script as root." >&2
  exit 1
fi

cd "$(dirname "$0")"
ARCH="$(dpkg --print-architecture)"

apt-get update
if [ "$ARCH" = "amd64" ]; then
  apt-get install -y live-build debootstrap squashfs-tools xorriso grub-pc-bin grub-efi-amd64-bin mtools dosfstools
else
  apt-get install -y live-build debootstrap squashfs-tools xorriso grub-efi-arm64-bin mtools dosfstools
fi

chmod +x auto/config config/hooks/live/*.hook.chroot
lb clean --purge || true
./auto/config
lb build 2>&1 | tee build.log

echo
ls -lh ./*.iso
