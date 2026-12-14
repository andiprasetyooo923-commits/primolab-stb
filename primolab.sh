#!/bin/sh

APP="PRIMOLAB VERUS ARM MINER"
BASE="/opt/primolab"
CONFIG="$BASE/config.json"
MINER="$BASE/primo-arm-miner"

detect_device() {
    ARCH="$(uname -m)"
    CORES="$(nproc 2>/dev/null || echo 1)"
    RAM="$(awk '/MemTotal/ {print int($2/1024)}' /proc/meminfo)"
    OS="Unknown"

    [ -f /etc/os-release ] && . /etc/os-release && OS="${PRETTY_NAME:-Unknown}"

    case "$ARCH" in
        aarch64|arm64) PLATFORM="ARM64" ;;
        *) PLATFORM="UNSUPPORTED" ;;
    esac
}

banner() {
    clear
    echo "=================================="
    echo " $APP"
    echo " UNIVERSAL STB EDITION"
    echo "=================================="
    echo "OS       : $OS"
    echo "CPU      : $ARCH"
    echo "CORES    : $CORES"
    echo "RAM      : ${RAM} MB"
    echo "=================================="
}

status() {
    if [ -x "$MINER" ]; then
        echo "Miner binary ditemukan."
    else
        echo "Miner belum terpasang."
    fi
}

menu() {
    while true; do
        banner
        echo "1. Install Miner"
        echo "2. Start Miner"
        echo "3. Stop Miner"
        echo "4. Restart Miner"
        echo "5. Status Miner"
        echo "6. Lihat Log"
        echo "7. Deteksi Perangkat"
        echo "0. Keluar"
        echo
        printf "Pilih menu: "
        read choice

        case "$choice" in
            1) sh "$BASE/install.sh" ;;
            2) sh "$BASE/start.sh" ;;
            3) sh "$BASE/stop.sh" ;;
            4) sh "$BASE/stop.sh"; sh "$BASE/start.sh" ;;
            5) status ;;
            6) tail -n 50 "$BASE/miner.log" 2>/dev/null ;;
            7) detect_device ;;
            0) exit 0 ;;
            *) echo "Pilihan tidak tersedia." ;;
        esac

        echo
        printf "Tekan Enter untuk kembali..."
        read pause
    done
}

detect_device
if [ "$PLATFORM" != "ARM64" ]; then
    echo "Perangkat belum didukung."
    exit 1
fi

menu
