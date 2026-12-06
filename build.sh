#!/bin/bash
# Construit l'ISO ReviveOS. À lancer sur Debian/Ubuntu (ou dans une VM/conteneur), en root.
set -euo pipefail

if [ "$(id -u)" -ne 0 ]; then
  echo "Lance ce script en root : sudo ./build.sh" >&2
  exit 1
fi

cd "$(dirname "$0")"

apt-get update
apt-get install -y live-build debootstrap squashfs-tools xorriso grub-pc-bin grub-efi-amd64-bin mtools dosfstools

chmod +x auto/config config/hooks/live/*.hook.chroot
lb clean --purge || true
./auto/config
lb build 2>&1 | tee build.log

echo
ls -lh ./*.iso
echo "Écris l'ISO sur une clé USB :  sudo dd if=live-image-amd64.hybrid.iso of=/dev/sdX bs=4M status=progress conv=fsync"
echo "(ou utilise balenaEtcher / Ventoy)"
