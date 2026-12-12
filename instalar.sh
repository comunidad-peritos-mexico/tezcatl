#!/usr/bin/env bash
# Instala Tezcatl — Adquisición forense · Comunidad PeritoMX
# Uso:  sudo ./instalar.sh            (instalar)
#       sudo ./instalar.sh --quitar   (desinstalar)
set -euo pipefail
cd "$(dirname "$0")"

BIN=/usr/local/bin/tezcatl
DESK=/usr/local/share/applications/tezcatl.desktop
ICONOS=/usr/local/share/icons/hicolor
TAMANOS="16 24 32 48 64 128 256"

if [[ $EUID -ne 0 ]]; then
    echo "Ejecute con sudo:  sudo ./instalar.sh" >&2
    exit 1
fi

if [[ ${1:-} == --quitar ]]; then
    rm -f "$BIN" "$DESK" "$ICONOS/scalable/apps/tezcatl.svg"
    for t in $TAMANOS; do rm -f "$ICONOS/${t}x${t}/apps/tezcatl.png"; done
    gtk-update-icon-cache -q -t "$ICONOS" 2>/dev/null || true
    update-desktop-database /usr/local/share/applications 2>/dev/null || true
    echo "Tezcatl desinstalado."
    exit 0
fi

for dep in dc3dd python3 lsblk hdparm smartctl blockdev; do
    command -v "$dep" >/dev/null || { echo "Falta: $dep" >&2; exit 1; }
done
python3 -c 'import PyQt5' 2>/dev/null || { echo "Falta: python3-pyqt5" >&2; exit 1; }

install -D -m 0755 tezcatl "$BIN"
install -D -m 0644 tezcatl.desktop "$DESK"
install -D -m 0644 icono/tezcatl.svg "$ICONOS/scalable/apps/tezcatl.svg"
for t in $TAMANOS; do
    install -D -m 0644 "icono/tezcatl-$t.png" "$ICONOS/${t}x${t}/apps/tezcatl.png"
done
gtk-update-icon-cache -q -t "$ICONOS" 2>/dev/null || true
update-desktop-database /usr/local/share/applications 2>/dev/null || true
echo "Tezcatl $(cat VERSION) instalado en el menú: PeritoMX → Adquisición forense → Tezcatl"
echo "(o ejecútelo con:  tezcatl)"
