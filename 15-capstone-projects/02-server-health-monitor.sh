#!/usr/bin/env bash
# ==============================================================================
# Script Name:  02-server-health-monitor.sh
# Description:  Audits disk usage, memory pressure, and system uptime/load.
# Usage:        ./02-server-health-monitor.sh [DISK_THRESHOLD_PERCENT]
# ==============================================================================

set -euo pipefail

DISK_THRESHOLD="${1:-85}"
alert_triggered=0

echo "=============================================="
echo "  SERVER HEALTH REPORT - $(date '+%Y-%m-%d %H:%M:%S')"
echo "  Hostname: $(hostname)"
echo "=============================================="

# 1. Uptime & Load Average
echo ""
echo "[1] System Load & Uptime:"
uptime

# 2. Disk Space Check across mounted filesystems
echo ""
echo "[2] Disk Usage (Alert Threshold: ${DISK_THRESHOLD}%):"
while IFS= read -r line; do
    usage_pct=$(awk '{print $5}' <<< "$line" | tr -d '%')
    mount_point=$(awk '{print $6}' <<< "$line")
    avail=$(awk '{print $4}' <<< "$line")

    if [[ "$usage_pct" =~ ^[0-9]+$ ]] && (( usage_pct >= DISK_THRESHOLD )); then
        printf "  [ALERT] %-15s %3d%% used (%s free)\n" "$mount_point" "$usage_pct" "$avail"
        alert_triggered=1
    else
        printf "  [OK]    %-15s %3s%% used (%s free)\n" "$mount_point" "$usage_pct" "$avail"
    fi
done < <(df -hP | awk 'NR>1 && $1 !~ /^(tmpfs|devtmpfs|udev)/')

# 3. Memory Snapshot (Linux /proc/meminfo fallback)
echo ""
echo "[3] Memory Summary:"
if command -v free >/dev/null 2>&1; then
    free -h | awk 'NR==1 || NR==2 {print "  " $0}'
else
    echo "  'free' command unavailable (non-Linux host)."
fi

echo ""
if (( alert_triggered == 1 )); then
    echo "STATUS: WARNING - One or more thresholds exceeded!"
    exit 1
else
    echo "STATUS: HEALTHY"
    exit 0
fi
