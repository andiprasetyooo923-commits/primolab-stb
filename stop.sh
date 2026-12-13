#!/usr/bin/env bash
set -euo pipefail

pkill -f "primo-arm-miner" 2>/dev/null || true
echo "[OK] Proses primo-arm-miner dihentikan."
