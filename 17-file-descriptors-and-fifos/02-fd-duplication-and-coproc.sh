#!/usr/bin/env bash
# ==============================================================================
# Script Name:  02-fd-duplication-and-coproc.sh
# Description:  Demonstrates saving/restoring stdout (3>&1) and Bash 'coproc'.
# Usage:        chmod +x 02-fd-duplication-and-coproc.sh && ./02-fd-duplication-and-coproc.sh
# ==============================================================================

set -euo pipefail
WORK_DIR=$(mktemp -d)
trap 'rm -rf "$WORK_DIR"' EXIT

# 1. Temporarily Redirecting All Script Output to a Log File, Then Restoring Screen Output
LOG_FILE="$WORK_DIR/session.log"

exec 3>&1                # Save original stdout (screen) into FD 3
exec 1> "$LOG_FILE"      # Redirect all subsequent stdout to LOG_FILE

echo "This line goes silently into session.log"
echo "So does this line!"

exec 1>&3                # Restore stdout back to the terminal screen
exec 3>&-                # Close temporary FD 3

echo "Back on screen! Here is what was captured in session.log:"
cat "$LOG_FILE"

# 2. Bidirectional Co-Process ('coproc') — Two-way pipe to a background command
echo ""
echo "=== Bidirectional Co-Process (coproc) ==="
coproc UPPER_PROC { tr '[:lower:]' '[:upper:]'; }

# Write to the co-process's stdin (${UPPER_PROC[1]})
echo "hello from main script" >&"${UPPER_PROC[1]}"
# shellcheck disable=SC1083
exec {UPPER_PROC[1]}>&-  # Close write FD so 'tr' flushes and exits

# Read transformed output from the co-process's stdout (${UPPER_PROC[0]})
IFS= read -r transformed <&"${UPPER_PROC[0]}"
echo "Co-process replied: $transformed"

exit 0
