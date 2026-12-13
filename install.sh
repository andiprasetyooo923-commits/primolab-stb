#!/usr/bin/env bash
set -euo pipefail

SRC_DIR="$(cd "$(dirname "$0")" && pwd)"
TARGET_DIR="/opt/primolab"
LIB_DIR="$TARGET_DIR/lib"
SERVICE_FILE="/etc/systemd/system/primolab.service"

if [ "$(id -u)" -ne 0 ]; then
    echo "[ERR] Jalankan install.sh sebagai root (contoh: sudo bash install.sh)." >&2
    exit 1
fi

echo "[INFO] Membuat direktori target di $TARGET_DIR..."
mkdir -p "$TARGET_DIR" "$LIB_DIR"

echo "[INFO] Memasang dependensi sistem..."
apt-get update -y
apt-get install -y --no-install-recommends curl ca-certificates wget libomp5

if ! ldconfig -p 2>/dev/null | grep -q "libcrypto.so.1.1" && [ ! -f "$LIB_DIR/libcrypto.so.1.1" ]; then
    echo "[INFO] Menyediakan libcrypto.so.1.1 (arm64) di $LIB_DIR..."
    mkdir -p /tmp/primo-ssl11
    wget -q -O /tmp/primo-ssl11/libssl1.1.deb \
        "http://archive.debian.org/debian/pool/main/o/openssl/libssl1.1_1.1.1w-0+deb11u1_arm64.deb"
    dpkg-deb -x /tmp/primo-ssl11/libssl1.1.deb /tmp/primo-ssl11
    cp -a /tmp/primo-ssl11/usr/lib/aarch64-linux-gnu/libcrypto.so.1.1* "$LIB_DIR/"
    cp -a /tmp/primo-ssl11/usr/lib/aarch64-linux-gnu/libssl.so.1.1* "$LIB_DIR/" 2>/dev/null || true
    rm -rf /tmp/primo-ssl11
fi

if [ "$SRC_DIR" != "$TARGET_DIR" ] && [ -f "$SRC_DIR/start.sh" ]; then
    cp -f "$SRC_DIR/start.sh" "$TARGET_DIR/start.sh"
fi

if [ ! -f "$TARGET_DIR/stop.sh" ]; then
    cat <<'STOP_EOF' > "$TARGET_DIR/stop.sh"
#!/usr/bin/env bash
set -euo pipefail

pkill -f "primo-arm-miner" 2>/dev/null || true
echo "[OK] Proses primo-arm-miner dihentikan."
STOP_EOF
fi

if [ "$SRC_DIR" != "$TARGET_DIR" ] && [ -f "$SRC_DIR/config.json" ] && [ ! -f "$TARGET_DIR/config.json" ]; then
    cp -f "$SRC_DIR/config.json" "$TARGET_DIR/config.json"
elif [ ! -f "$TARGET_DIR/config.json" ]; then
    cat <<'CFG_EOF' > "$TARGET_DIR/config.json"
{
  "algo": "verus",
  "url": "stratum+tcp://ap.luckpool.net:3960",
  "user": "RPDY7CtU9kanXYrugZ4a2N8Hr3kF3rzCUw.stb01",
  "pass": "c=VRSC",
  "threads": 8
}
CFG_EOF
fi

chmod +x "$TARGET_DIR/start.sh" "$TARGET_DIR/stop.sh" "$TARGET_DIR/install.sh"

if command -v systemctl >/dev/null 2>&1 && [ -d /run/systemd/system ]; then
    echo "[INFO] Mengonfigurasi systemd service di $SERVICE_FILE..."
    cat <<SVC_EOF > "$SERVICE_FILE"
[Unit]
Description=Primolab Verus ARM Miner
After=network-online.target
Wants=network-online.target

[Service]
Type=simple
User=root
WorkingDirectory=$TARGET_DIR
ExecStart=/usr/bin/env bash $TARGET_DIR/start.sh
ExecStop=/usr/bin/env bash $TARGET_DIR/stop.sh
Restart=always
RestartSec=10

[Install]
WantedBy=multi-user.target
SVC_EOF

    systemctl daemon-reload
    systemctl enable primolab.service
    systemctl restart primolab.service
    echo "[OK] Service primolab.service aktif dan berjalan otomatis saat boot."
else
    echo "[WARN] systemd tidak aktif di lingkungan ini (misalnya proot/container)."
    echo "[INFO] Jalankan manual dengan: bash $TARGET_DIR/start.sh"
fi

echo "[OK] Instalasi selesai di $TARGET_DIR"
