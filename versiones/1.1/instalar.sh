#!/usr/bin/env bash
# Instala Tezcatl — Adquisición forense · Comunidad PeritoMX
# Uso:  sudo ./instalar.sh            (instalar)
#       sudo ./instalar.sh --quitar   (desinstalar)
set -euo pipefail
cd "$(dirname "$0")"

BIN=/usr/local/bin/tezcatl
DESK=/usr/local/share/applications/tezcatl.desktop

if [[ $EUID -ne 0 ]]; then
    echo "Ejecute con sudo:  sudo ./instalar.sh" >&2
    exit 1
fi

if [[ ${1:-} == --quitar ]]; then
    rm -f "$BIN" "$DESK"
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
update-desktop-database /usr/local/share/applications 2>/dev/null || true
echo "Tezcatl instalado. Búsquelo en el menú o ejecútelo con:  tezcatl"
