#!/usr/bin/env bash
# ==============================================================================
# Script Name:  02-pipes-and-heredocs.sh
# Description:  Demonstrates pipes (|), tee, Here Documents, and Here Strings.
# Usage:        chmod +x 02-pipes-and-heredocs.sh && ./02-pipes-and-heredocs.sh
# ==============================================================================

set -euo pipefail

WORK_DIR=$(mktemp -d)
trap 'rm -rf "$WORK_DIR"' EXIT

# 1. Here Document (<<EOF)
cat <<EOF > "$WORK_DIR/server.conf"
# Auto-generated Server Configuration
server_name=production-web-01
admin_user=$USER
port=8080
environment=production
EOF

echo "--- Generated Config via Here Document ---"
cat "$WORK_DIR/server.conf"

# 2. Pipes (|)
echo ""
echo "--- Pipeline Output (Filtered & Sorted) ---"
grep -v "^#" "$WORK_DIR/server.conf" | sort | nl

# 3. Using 'tee' to view output AND save it simultaneously
echo ""
echo "--- Using 'tee' ---"
printf "alpha\nbeta\ngamma\n" | tee "$WORK_DIR/greek.txt" | tr '[:lower:]' '[:upper:]'
echo "(Notice lowercase was saved to greek.txt while uppercase printed above!)"

# 4. Here String (<<<)
echo ""
echo "--- Using Here String (<<<) ---"
WORD_COUNT=$(wc -w <<< "Unix pipes make automation effortless")
echo "Word count: $WORD_COUNT"

exit 0
