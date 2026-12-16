#!/usr/bin/env bash
# shellcheck disable=SC2329
# ==============================================================================
# Script Name:  01-signal-handling.sh
# Description:  Demonstrates catching SIGINT/SIGTERM for graceful shutdowns.
# Usage:        chmod +x 01-signal-handling.sh && ./01-signal-handling.sh
# ==============================================================================

keep_running=true

handle_shutdown() {
    local sig="$1"
    echo ""
    echo "[SIGNAL] Caught $sig! Finishing current step before exiting cleanly..."
    keep_running=false
}

trap 'handle_shutdown SIGINT' INT
trap 'handle_shutdown SIGTERM' TERM

echo "Worker running (PID: $$). Press Ctrl+C (or wait 3 cycles) to test graceful exit..."

cycle=0
while [[ "$keep_running" == true && $cycle -lt 3 ]]; do
    ((cycle++))
    echo "Processing batch #$cycle..."
    sleep 1
done

echo "[EXIT] Shutdown complete. Zero corrupted state!"
exit 0
