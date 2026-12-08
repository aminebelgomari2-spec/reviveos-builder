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

# Supprimer les anciennes valeurs live-build et ignorer les réglages globaux
# éventuellement fournis par le runner Ubuntu.
lb clean --purge || true
rm -f config/binary config/bootstrap config/chroot config/common config/source

lb config \
  --ignore-system-defaults \
  --mode debian \
  --distribution trixie \
  --parent-distribution trixie \
  --architectures "$ARCH" \
  --binary-images iso-hybrid \
  --archive-areas 'main contrib non-free non-free-firmware' \
  --mirror-bootstrap 'https://deb.debian.org/debian' \
  --mirror-chroot 'https://deb.debian.org/debian' \
  --mirror-chroot-security 'https://security.debian.org/debian-security' \
  --mirror-binary 'https://deb.debian.org/debian' \
  --mirror-binary-security 'https://security.debian.org/debian-security' \
  --parent-mirror-bootstrap 'https://deb.debian.org/debian' \
  --parent-mirror-chroot 'https://deb.debian.org/debian' \
  --parent-mirror-chroot-security 'https://security.debian.org/debian-security' \
  --parent-mirror-binary 'https://deb.debian.org/debian' \
  --parent-mirror-binary-security 'https://security.debian.org/debian-security' \
  --apt-recommends true \
  --debian-installer false \
  --iso-application 'BazaarOS' \
  --iso-publisher 'BazaarOS Community' \
  --iso-volume 'BAZAAROS' \
  --bootappend-live 'boot=live components username=user hostname=bazaaros locales=en_US.UTF-8 keyboard-layouts=us'

# Stopper immédiatement si un paramètre Ubuntu/precise subsiste.
if grep -RniE 'archive\.ubuntu\.com|ports\.ubuntu\.com|precise' config/bootstrap config/common config/chroot 2>/dev/null; then
  echo 'Configuration live-build incorrecte : un miroir Ubuntu ou la suite precise subsiste.' >&2
  exit 1
fi

lb build

ISO="$(find . -maxdepth 1 -type f -name '*.iso' -print -quit)"
test -n "$ISO" || { echo 'ISO introuvable après compilation.' >&2; exit 1; }
echo "ISO générée : $ISO"
