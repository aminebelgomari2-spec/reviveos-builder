# BazaarOS

Distribution live basée sur Debian 13 (Trixie), avec XFCE léger et apparence inspirée de macOS : dock Plank, thème sombre Arc-Dark et icônes Papirus.

## Inclus
- XFCE et Plank
- Firefox ESR, VLC, GIMP et LibreOffice
- GNOME Software, Flatpak et Synaptic
- ZRAM et outils système
- Builds ISO amd64 et arm64 via GitHub Actions

BazaarOS est un projet communautaire indépendant, non affilié à Apple ou Debian.

## Compiler
Sur Debian, installe `live-build`, `debootstrap`, `squashfs-tools` et `xorriso`, puis lance `sudo ./build.sh amd64` ou `sudo ./build.sh arm64`.

Un tag `v*` déclenche la compilation des deux ISO et leur publication dans une GitHub Release. Le lancement manuel produit des artefacts Actions.

Attention : une ISO ARM64 générique ne démarre pas nécessairement sur tous les appareils ARM, qui peuvent exiger un firmware ou un chargeur spécifique.
