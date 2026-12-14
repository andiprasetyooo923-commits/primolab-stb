#!/bin/sh

DIR="/opt/primolab"
PROJECT="/root/primolab-stb"

while true; do
    clear

    echo "======================================"
    echo "       PRIMOLAB VERUS ARM MINER"
    echo "           UNIVERSAL STB"
    echo "======================================"
    echo " 1. Start Miner"
    echo " 2. Stop Miner"
    echo " 3. Restart Miner"
    echo " 4. Monitoring"
    echo " 5. Lihat Log"
    echo " 6. Deteksi Perangkat"
    echo " 7. Ubah Config.json"
    echo " 0. Keluar"
    echo "======================================"
    printf "Pilih menu: "

    read CHOICE

    case "$CHOICE" in
        1)
            sh "$DIR/start.sh"
            ;;
        2)
            sh "$DIR/stop.sh"
            ;;
        3)
            sh "$DIR/stop.sh"
            sleep 2
            sh "$DIR/start.sh"
            ;;
        4)
            sh "$DIR/monitoring.sh"
            ;;
        5)
            echo "MINER REAL-TIME LOG"
            echo "Tekan CTRL+C untuk keluar."
            tail -f "$DIR/miner.log"
            ;;
        6)
            sh "$PROJECT/detect.sh"
            ;;
        7)
            echo
            echo "Membuka konfigurasi miner..."
            if command -v nano >/dev/null 2>&1; then
                nano "$DIR/config.json"
            elif command -v vi >/dev/null 2>&1; then
                vi "$DIR/config.json"
            else
                echo "Editor tidak ditemukan. Install nano:"
                echo "apt install nano -y"
            fi
            ;;
        0)
            echo "PRIMOLAB ditutup."
            exit 0
            ;;
        *)
            echo "Pilihan tidak valid."
            ;;
    esac

    echo
    printf "Tekan Enter untuk kembali ke menu..."
    read PAUSE
done
