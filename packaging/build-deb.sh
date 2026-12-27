#!/usr/bin/env bash
set -euo pipefail

here="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
version="0.1.0"
arch="$(dpkg --print-architecture 2>/dev/null || echo amd64)"
pkg="portwatch_${version}_${arch}"
dist="$here/dist"
stage="$dist/$pkg"
pulse_dir="${PULSE_DIR:-$here/../pulse}"

if [[ ! -d "$pulse_dir/pulse" ]]; then
    echo "erreur : dépôt pulse introuvable dans $pulse_dir (définis PULSE_DIR)" >&2
    exit 1
fi

rm -rf "$stage"
mkdir -p \
    "$stage/DEBIAN" \
    "$stage/usr/bin" \
    "$stage/usr/lib/portwatch" \
    "$stage/usr/share/applications" \
    "$stage/usr/share/icons/hicolor/64x64/apps"

echo "== Compilation de portwatch"
VERN_LIB="$pulse_dir" vern build --release "$here/main.vern" -o "$stage/usr/lib/portwatch/portwatch-bin"

cat > "$stage/usr/bin/portwatch" <<'EOF'
#!/usr/bin/env bash
export PULSE_RENDER="${PULSE_RENDER:-direct}"
export VERN_PROCS="${VERN_PROCS:-1}"
exec /usr/lib/portwatch/portwatch-bin "$@"
EOF
chmod +x "$stage/usr/bin/portwatch"

echo "== Copie des ressources"
cp "$here/packaging/portwatch.desktop" "$stage/usr/share/applications/portwatch.desktop"
cp "$here/assets/portwatch.png" "$stage/usr/share/icons/hicolor/64x64/apps/portwatch.png"

cat > "$stage/DEBIAN/control" <<EOF
Package: portwatch
Version: ${version}
Section: utils
Priority: optional
Architecture: ${arch}
Maintainer: Brandon <brandon@localhost>
Depends: libx11-6, libdbus-1-3, iproute2
Description: Gestionnaire de ports ouverts avec icone tray
 Application desktop construite avec Pulse/Vern permettant de lister les ports
 TCP/UDP ouverts, de filtrer par port/processus/PID et de terminer (SIGTERM /
 SIGKILL) les processus associes, avec une icone dans la zone de notification.
EOF

echo "== Construction du paquet .deb"
dpkg-deb --build "$stage" "$dist/${pkg}.deb"
rm -rf "$stage"
echo "Paquet pret : $dist/${pkg}.deb"
echo "Installation : sudo dpkg -i $dist/${pkg}.deb"
