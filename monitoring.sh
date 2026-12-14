#!/bin/sh

DIR="/opt/primolab"
LOG="$DIR/miner.log"
PIDFILE="$DIR/miner.pid"

clear
echo "======================================"
echo " PRIMOLAB VERUS MINER MONITOR"
echo "======================================"

if [ -f "$PIDFILE" ] && kill -0 "$(cat "$PIDFILE")" 2>/dev/null; then
    echo "STATUS       : RUNNING"
else
    echo "STATUS       : STOPPED / UNKNOWN"
fi

echo
echo "===== HASHRATE TERAKHIR ====="

if [ -f "$LOG" ]; then
    grep -E 'Total:|New work:|accepted|rejected|error|Error' "$LOG" | tail -n 15
else
    echo "Log belum tersedia."
fi

echo
echo "===== CPU ====="
echo "Core: $(nproc 2>/dev/null)"

echo
echo "===== RAM ====="
free -h 2>/dev/null

echo
echo "===== CPU TEMPERATURE ====="

FOUND=0
for f in /sys/class/thermal/thermal_zone*/temp; do
    [ -r "$f" ] || continue
    VALUE="$(cat "$f" 2>/dev/null)"
    case "$VALUE" in
        ''|*[!0-9]*) continue ;;
    esac
    if [ "$VALUE" -gt 1000 ]; then
        echo "$(basename "$(dirname "$f")"): $((VALUE / 1000)) °C"
    else
        echo "$(basename "$(dirname "$f")"): $VALUE °C"
    fi
    FOUND=1
done

[ "$FOUND" -eq 0 ] && echo "Sensor suhu tidak tersedia."

echo
echo "===== DISK ====="
df -h "$DIR" 2>/dev/null

echo "======================================"
