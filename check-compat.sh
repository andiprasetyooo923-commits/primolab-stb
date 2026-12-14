#!/usr/bin/env bash

echo "===== PRIMOLAB COMPATIBILITY CHECK ====="

ARCH="$(uname -m)"
FLAGS="$(grep -m1 -E '^(Features|flags)' /proc/cpuinfo 2>/dev/null)"

echo "Architecture: $ARCH"

if [ "$ARCH" != "aarch64" ]; then
    echo "RESULT: ARM64 binary tidak cocok."
    exit 1
fi

echo "CPU FEATURES:"
echo "$FLAGS"

if grep -qiE '(^|[[:space:]])(aes|pmull)([[:space:]]|$)' /proc/cpuinfo; then
    echo "RESULT: Ada indikasi dukungan crypto."
else
    echo "RESULT: AES/PMULL belum terdeteksi."
    echo "Miner harus memverifikasi dukungan saat startup."
fi

echo "========================================"
