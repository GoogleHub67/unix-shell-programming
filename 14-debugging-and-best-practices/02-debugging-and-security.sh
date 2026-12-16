#!/usr/bin/env bash
# ==============================================================================
# Script Name:  02-debugging-and-security.sh
# Description:  Demonstrates selective xtrace debugging and command-injection safety.
# Usage:        chmod +x 02-debugging-and-security.sh && ./02-debugging-and-security.sh
# ==============================================================================

set -euo pipefail

# 1. Selective Debugging (set -x / set +x)
echo "=== 1. Selective Tracing ==="
user="alice"

# Turn on verbose execution trace ONLY for the block we want to inspect
PS4='+ [Line $LINENO] '
set -x
upper_user="${user^^}"
greeting="Hello, $upper_user"
set +x

echo "Result: $greeting"

# 2. Defending Against Filenames Starting with Hyphens ('--')
echo ""
echo "=== 2. Safe File Operations with '--' ==="
WORK_DIR=$(mktemp -d)
trap 'rm -rf "$WORK_DIR"' EXIT

# Imagine a malicious or accidental file named "-f" or "-v"
tricky_file="$WORK_DIR/-weird-filename.txt"
touch -- "$tricky_file"
ls -l -- "$tricky_file"
rm -- "$tricky_file"
echo "Safely created, listed, and deleted '$tricky_file' using '--'."

exit 0
