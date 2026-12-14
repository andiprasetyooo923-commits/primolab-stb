#!/bin/sh
DIR="/opt/primolab"
PIDFILE="$DIR/miner.pid"

if [ ! -f "$PIDFILE" ]; then
    echo "Miner tidak berjalan."
    exit 0
fi

PID="$(cat "$PIDFILE")"

if kill -0 "$PID" 2>/dev/null; then
    kill "$PID"
    echo "Perintah penghentian dikirim."
else
    echo "Proses sudah tidak berjalan."
fi

rm -f "$PIDFILE"
