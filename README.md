# ReviveOS

Distribution live + installable basée sur Debian 13 : XFCE (thème Arc-Dark + icônes Papirus), Wi-Fi, batterie en % dans la barre, Thunar, Firefox ESR, 6 fonds d'écran (Aurore par défaut), installateur Calamares, BIOS + UEFI.

L'ISO est construite par **GitHub Actions** et publiée dans **Releases**.

## Obtenir l'ISO
1. Mettez tous ces fichiers à la racine de votre dépôt GitHub.
2. Onglet **Actions → « Construire l'ISO » → Run workflow** (version `v1.0.0`), ou poussez un tag : `git tag v1.0.0 && git push origin v1.0.0`.
3. Après ~40 à 60 min, l'ISO et son `.sha256` sont dans l'onglet **Releases**.
4. Écrivez l'ISO sur une clé USB avec balenaEtcher ou Ventoy.

## Changer le fond d'écran
Clic droit sur le bureau → Paramètres du bureau, ou menu → « Changer le fond d'écran ». Les fonds sont dans `config/includes.chroot/usr/share/backgrounds/` : ajoutez vos images pour les inclure. Fond par défaut : `config/includes.chroot/usr/local/bin/reviveos-wallpaper-init` et `etc/lightdm/lightdm-gtk-greeter.conf`.

## Construire en local
`sudo ./build.sh` sur Debian/Ubuntu (≈15 Go libres).

## Limites
- Aucune distribution ne marche sur 100 % des PC. Si l'écran reste noir, ajoutez `nomodeset` au démarrage.
- GitHub limite un fichier de release à 2 Go : le workflow échoue si l'ISO les dépasse.
- Non testé de bout en bout : lisez le journal de l'onglet Actions en cas d'erreur.
