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
export BAZAAROS_ARCH="$ARCH"

# Nettoyer tout état généré puis laisser auto/config exécuter
# la vraie configuration Live Build via "lb config noauto".
lb clean --purge || true
rm -f config/binary config/bootstrap config/chroot config/common config/source

lb config

# Vérifier que la phase config a bien généré ses fichiers.
for f in config/common config/bootstrap config/chroot config/binary; do
  if [[ ! -s "$f" ]]; then
    echo "Configuration Live Build incomplète : $f absent ou vide." >&2
    exit 1
  fi
done

if grep -RniE 'archive\.ubuntu\.com|ports\.ubuntu\.com|precise' config/bootstrap config/common config/chroot 2>/dev/null; then
  echo 'Configuration incorrecte : miroir Ubuntu ou suite precise détecté.' >&2
  exit 1
fi

lb build

ISO="$(find . -maxdepth 1 -type f -name '*.iso' -print -quit)"
test -n "$ISO" || { echo 'ISO introuvable après compilation.' >&2; exit 1; }
echo "ISO générée : $ISO"
