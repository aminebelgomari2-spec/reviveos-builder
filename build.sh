#!/bin/bash
# Construit l'ISO ReviveOS pour l'architecture de la machine (amd64 ou arm64). À lancer en root.
set -euo pipefail

if [ "$(id -u)" -ne 0 ]; then
  echo "Lance ce script en root : sudo ./build.sh" >&2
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
