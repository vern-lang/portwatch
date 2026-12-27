# PortWatch

Application desktop Linux construite avec [Pulse](../pulse) et Vern :
- liste les ports TCP/UDP ouverts via `ss -tulpnH` ;
- filtre par port, processus, adresse, PID ou protocole ;
- permet de terminer un processus (`Kill` = `SIGTERM`, `Force` = `SIGKILL`) ;
- affiche une icône dans la zone de notification (StatusNotifierItem) avec menu `Rafraîchir` / `Quitter` et compteur dynamique dans l'infobulle ;
- rafraîchissement automatique toutes les 3 secondes.

## Lancer depuis les sources

```bash
./run.sh
```

## Construire le paquet `.deb`

```bash
./packaging/build-deb.sh
sudo dpkg -i dist/portwatch_0.1.0_amd64.deb
```

## Prérequis de compilation (Debian/Ubuntu)

```bash
sudo apt install libsdl2-dev libsdl2-ttf-dev libx11-dev libdbus-1-dev libfontconfig-dev libfribidi-dev libgdk-pixbuf-2.0-dev libglib2.0-dev
```
