#!/bin/bash
# ==============================================================================
# ReviveOS 1.0 - Générateur d'image ISO Linux ultra-légère (Debian + XFCE)
# Inclut : XFCE minimal, Wi-Fi (NetworkManager + firmwares), Batterie, Thunar, Firefox
# Prérequis : Exécuter sur un PC sous Debian/Ubuntu avec ~12 Go d'espace libre
# ==============================================================================

set -e

echo ">>> [1/5] Installation de live-build..."
sudo apt-get update
sudo apt-get install -y live-build

mkdir -p ~/reviveos-build && cd ~/reviveos-build

echo ">>> [2/5] Configuration de l'architecture (amd64 + dépôts non-free-firmware)..."
lb config \
  --architecture amd64 \
  --distribution bookworm \
  --archive-areas "main contrib non-free non-free-firmware" \
  --bootappend-live "boot=live components locales=fr_FR.UTF-8 keyboard-layouts=fr" \
  --iso-application "ReviveOS" \
  --iso-volume "REVIVEOS_1_0"

echo ">>> [3/5] Sélection des paquets essentiels ultra-légers..."
mkdir -p config/package-lists
cat << 'EOF' > config/package-lists/reviveos.list.chroot
# Environnement XFCE minimal + gestionnaire de fichiers + batterie
xfce4
xfce4-battery-plugin
xfce4-power-manager
thunar
lightdm
lightdm-gtk-greeter

# Réseau Wi-Fi complet + firmwares matériels courants
network-manager
network-manager-gnome
wpasupplicant
firmware-iwlwifi
firmware-realtek
firmware-atheros
firmware-linux-free

# Navigateur Web & utilitaires système
firefox-esr
zram-tools
htop
neofetch
EOF

echo ">>> [4/5] Optimisation mémoire ZRAM pour vieux PC (2 à 4 Go RAM)..."
mkdir -p config/hooks/normal
cat << 'EOF' > config/hooks/normal/01-optimize-zram.hook.chroot
#!/bin/sh
echo "ALGO=zstd" >> /etc/default/zramswap
echo "PERCENT=50" >> /etc/default/zramswap
systemctl enable NetworkManager
systemctl enable lightdm
EOF
chmod +x config/hooks/normal/01-optimize-zram.hook.chroot

echo ">>> [5/5] Construction de l'image ISO (cela prend 10 à 20 minutes)..."
sudo lb build

echo "=============================================================================="
echo "TERMINÉ ! Votre image ISO est prête : ~/reviveos-build/live-image-amd64.hybrid.iso"
echo "Gravez-la sur clé USB avec Ventoy, Rufus ou la commande dd."
echo "=============================================================================="
