#!/usr/bin/env bash
# shellcheck disable=SC2329
# ==============================================================================
# Script Name:  02-child-process-cleanup.sh
# Description:  Terminates spawned background child processes cleanly on exit.
# Usage:        chmod +x 02-child-process-cleanup.sh && ./02-child-process-cleanup.sh
# ==============================================================================

set -euo pipefail

child_pids=()

cleanup_children() {
    echo ""
    echo "[CLEANUP] Terminating ${#child_pids[@]} background child process(es)..."
    for pid in "${child_pids[@]}"; do
        if kill -0 "$pid" 2>/dev/null; then
            kill -TERM "$pid" 2>/dev/null || true
            echo "  -> Stopped child PID $pid"
        fi
    done
    wait 2>/dev/null || true
}
trap cleanup_children EXIT INT TERM

# Spawn 2 long-running background workers
sleep 30 &
child_pids+=($!)

sleep 30 &
child_pids+=($!)

echo "Spawned background workers: ${child_pids[*]}"
echo "Simulating main task for 1 second, then exiting (triggering automatic child cleanup)..."
sleep 1

exit 0
