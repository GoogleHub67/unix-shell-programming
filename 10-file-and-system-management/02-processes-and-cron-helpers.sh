#!/usr/bin/env bash
# ==============================================================================
# Script Name:  02-processes-and-cron-helpers.sh
# Description:  Demonstrates process monitoring, PID locking, and cron safety.
# Usage:        chmod +x 02-processes-and-cron-helpers.sh && ./02-processes-and-cron-helpers.sh
# ==============================================================================

# 1. Preventing Overlapping Cron Jobs with a Lock File (flock / PID check)
LOCK_FILE="/tmp/my_backup_job.lock"

if [[ -f "$LOCK_FILE" ]]; then
    old_pid=$(cat "$LOCK_FILE")
    # 'kill -0' checks if process exists without actually killing it
    if kill -0 "$old_pid" 2>/dev/null; then
        echo "Error: Another instance is already running (PID: $old_pid). Exiting."
        exit 1
    else
        echo "Stale lock file found from dead PID $old_pid. Cleaning up..."
        rm -f "$LOCK_FILE"
    fi
fi

# Write current script PID ($$) to lock file and clean up automatically on exit
echo $$ > "$LOCK_FILE"
trap 'rm -f "$LOCK_FILE"' EXIT

echo "Acquired lock (PID: $$). Running protected task..."

# 2. Inspecting Top Memory-Consuming Processes
echo ""
echo "=== Top 5 Processes by Memory Usage ==="
# Works across Linux and macOS
ps -eo pid,comm,%mem,%cpu --sort=-%mem 2>/dev/null | head -n 6 || \
    ps -eo pid,comm,%mem,%cpu -m | head -n 6

# 3. Background Process Management Demo
echo ""
echo "=== Background Job Lifecycle ==="
sleep 1 &
bg_pid=$!
echo "Started background job with PID: $bg_pid"

if kill -0 "$bg_pid" 2>/dev/null; then
    echo "Confirmed PID $bg_pid is currently running."
fi

wait "$bg_pid"
echo "Background job $bg_pid completed with exit status: $?"

exit 0
