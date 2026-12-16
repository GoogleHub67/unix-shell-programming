#!/usr/bin/env bash
# ==============================================================================
# Script Name:  01-custom-fds-and-fifos.sh
# Description:  Demonstrates custom file descriptors (exec 3>), process sub, FIFOs.
# Usage:        chmod +x 01-custom-fds-and-fifos.sh && ./01-custom-fds-and-fifos.sh
# ==============================================================================

set -euo pipefail
WORK_DIR=$(mktemp -d)
trap 'rm -rf "$WORK_DIR"' EXIT

# 1. Opening a Persistent Custom File Descriptor (FD 3)
exec 3> "$WORK_DIR/audit.log"
echo "Entry 1: System initialized" >&3
echo "Entry 2: User authenticated" >&3
exec 3>&-   # Close FD 3 when finished

echo "=== Contents written via FD 3 ==="
cat "$WORK_DIR/audit.log"

# 2. Process Substitution <(...) — Comparing two command outputs without temp files
echo ""
echo "=== Process Substitution diff ==="
diff -u <(printf "apple\nbanana\ncherry\n") <(printf "apple\nblueberry\ncherry\n") || true

# 3. Named Pipe (FIFO) for Real-Time Inter-Process Communication
echo ""
echo "=== Named Pipe (FIFO) Demo ==="
PIPE="$WORK_DIR/events.fifo"
mkfifo "$PIPE"

(
    echo "EVENT_1: Payment received" > "$PIPE"
    sleep 0.5
    echo "EVENT_2: Receipt emailed" > "$PIPE"
) &

while IFS= read -r msg; do
    echo "Consumer received -> $msg"
done < "$PIPE"

wait
exit 0
