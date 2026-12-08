#!/usr/bin/env bash
set -Eeuo pipefail

ARCH="${1:-amd64}"
case "$ARCH" in
  amd64|arm64) ;;
  *) echo 'Usage: ./build.sh [amd64|arm64]' >&2; exit 2 ;;
esac

if [[ "$EUID" -ne 0 ]]; then
  echo 'Lance ce script avec sudo.' >&2
  exit 1
fi

cd "$(dirname "$0")"
export DEBIAN_FRONTEND=noninteractive

# Nettoyer l'ancienne configuration, puis imposer les miroirs Debian.
lb clean --purge || true
lb config \
  --mode debian \
  --distribution trixie \
  --architectures "$ARCH" \
  --binary-images iso-hybrid \
  --archive-areas 'main contrib non-free non-free-firmware' \
  --mirror-bootstrap 'http://deb.debian.org/debian' \
  --mirror-chroot 'http://deb.debian.org/debian' \
  --mirror-chroot-security 'http://security.debian.org/debian-security' \
  --mirror-binary 'http://deb.debian.org/debian' \
  --mirror-binary-security 'http://security.debian.org/debian-security' \
  --apt-recommends true \
  --debian-installer false \
  --iso-application 'BazaarOS' \
  --iso-publisher 'BazaarOS Community' \
  --iso-volume 'BAZAAROS' \
  --bootappend-live 'boot=live components username=user hostname=bazaaros locales=en_US.UTF-8 keyboard-layouts=us'

lb build

ISO="$(find . -maxdepth 1 -type f -name '*.iso' -print -quit)"
test -n "$ISO" || { echo 'ISO introuvable après compilation.' >&2; exit 1; }
echo "ISO générée : $ISO"
