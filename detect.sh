#!/usr/bin/env bash

echo "======================================"
echo " PRIMOLAB VERUS ARM MINER"
echo " UNIVERSAL DEVICE DETECTOR"
echo "======================================"

ARCH="$(uname -m)"
KERNEL="$(uname -r)"
CORES="$(nproc 2>/dev/null || echo 1)"
OS="Unknown"
MODEL="Unknown"
RAM="Unknown"
ROOT_DISK="Unknown"

[ -f /etc/os-release ] && . /etc/os-release && OS="${PRETTY_NAME:-Unknown}"

if [ -r /proc/device-tree/model ]; then
    MODEL="$(tr -d '\0' < /proc/device-tree/model)"
fi

RAM="$(awk '/MemTotal/ {printf "%.0f MB", $2/1024}' /proc/meminfo 2>/dev/null)"
ROOT_DISK="$(df -h / | awk 'NR==2 {print $4 " free"}')"

case "$ARCH" in
    aarch64|arm64)
        ARCH_TYPE="ARM64"
        ;;
    armv7l|armv6l|armhf)
        ARCH_TYPE="ARM32"
        ;;
    x86_64)
        ARCH_TYPE="x86_64"
        ;;
    *)
        ARCH_TYPE="UNSUPPORTED/UNKNOWN"
        ;;
esac

echo "DEVICE       : $MODEL"
echo "OS           : $OS"
echo "ARCH         : $ARCH ($ARCH_TYPE)"
echo "KERNEL       : $KERNEL"
echo "CPU CORES    : $CORES"
echo "RAM          : $RAM"
echo "ROOT STORAGE : $ROOT_DISK"
echo "======================================"

if [ "$ARCH_TYPE" = "UNSUPPORTED/UNKNOWN" ]; then
    echo "STATUS: Arsitektur belum didukung."
else
    echo "STATUS: Arsitektur terdeteksi."
    echo "Catatan: kompatibilitas miner perlu diverifikasi."
fi
