#!/usr/bin/env bash
# ==============================================================================
# Script Name:  01-find-tar-and-system.sh
# Description:  Demonstrates find, tar archives, disk checks, and process info.
# Usage:        chmod +x 01-find-tar-and-system.sh && ./01-find-tar-and-system.sh
# ==============================================================================

WORK_DIR=$(mktemp -d)
SRC_DIR="$WORK_DIR/project"
mkdir -p "$SRC_DIR/logs" "$SRC_DIR/src"

touch "$SRC_DIR/src/main.sh" "$SRC_DIR/src/utils.sh"
touch "$SRC_DIR/logs/app.log" "$SRC_DIR/logs/debug.tmp"

# 1. Safe 'find' with -print0 and xargs -0 (handles spaces in filenames safely)
echo "=== 1. Finding and Removing .tmp Files ==="
find "$SRC_DIR" -type f -name "*.tmp" -print0 | xargs -0 rm -vf

# 2. Creating and Inspecting a .tar.gz Archive
ARCHIVE="$WORK_DIR/project_backup.tar.gz"
echo ""
echo "=== 2. Creating Compressed Tarball ==="
tar -czf "$ARCHIVE" -C "$WORK_DIR" "project"
echo "Archive created: $(du -h "$ARCHIVE" | cut -f1)"

echo "Archive contents:"
tar -tzf "$ARCHIVE"

# 3. System Resource Snapshot
echo ""
echo "=== 3. System & Disk Snapshot ==="
echo "Uptime: $(uptime -p 2>/dev/null || uptime)"
echo "Root Filesystem Usage:"
df -h / | awk 'NR==2 {printf "Total: %s | Used: %s (%s) | Avail: %s\n", $2, $3, $5, $4}'

# Clean up
rm -rf "$WORK_DIR"
exit 0
