#!/bin/sh
set -e

BASE="$(cd "$(dirname "$0")" && pwd)"
DIR="/opt/primolab"

echo "=== PRIMOLAB UNIVERSAL INSTALLER ==="

ARCH="$(uname -m)"
if [ "$ARCH" != "aarch64" ] && [ "$ARCH" != "arm64" ]; then
    echo "ARM64 diperlukan. Ditemukan: $ARCH"
    exit 1
fi

if ! command -v curl >/dev/null 2>&1; then
    apt-get update
    apt-get install -y curl ca-certificates
fi

mkdir -p "$DIR"

if [ ! -f "$DIR/config.json" ]; then
    cp "$BASE/config.json" "$DIR/config.json"
    chmod 600 "$DIR/config.json"
else
    echo "Konfigurasi lama dipertahankan."
fi

echo "Mengunduh installer resmi PrimoLab..."
curl -fsSL https://primolab.dev/install.sh -o /tmp/primo-install.sh

echo "Memasang miner resmi..."
sh /tmp/primo-install.sh

if ! command -v primo-arm-miner >/dev/null 2>&1; then
    echo "Binary belum ditemukan di PATH."
    exit 1
fi

echo "Instalasi selesai."
primo-arm-miner --version

cp "$BASE/start.sh" "$DIR/start.sh"
cp "$BASE/stop.sh" "$DIR/stop.sh"
chmod +x "$DIR/start.sh" "$DIR/stop.sh"

echo "Lokasi konfigurasi: $DIR/config.json"
