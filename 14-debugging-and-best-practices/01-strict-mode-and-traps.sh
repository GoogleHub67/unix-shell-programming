#!/usr/bin/env bash
# ==============================================================================
# Script Name:  01-strict-mode-and-traps.sh
# Description:  Production defensive template with set -euo pipefail and traps.
# Usage:        chmod +x 01-strict-mode-and-traps.sh && ./01-strict-mode-and-traps.sh
# ==============================================================================

set -euo pipefail
IFS=$'\n\t'

TMP_DIR=$(mktemp -d)

# Runs automatically on ANY exit (success, error, or Ctrl+C)
cleanup() {
    local exit_code=$?
    rm -rf "$TMP_DIR"
    echo "[CLEANUP] Removed $TMP_DIR (Script exited with code: $exit_code)"
}
trap cleanup EXIT

# Reports exact line number and failing command on unexpected errors
on_error() {
    echo "[ERROR] Command '$BASH_COMMAND' failed on line $1!" >&2
}
trap 'on_error $LINENO' ERR

echo "Working safely inside $TMP_DIR..."
touch "$TMP_DIR/data.txt"

# Safe handling of potentially unset optional variables under 'set -u'
optional_env="${DEPLOY_ENV:-staging}"
echo "Target environment: $optional_env"

exit 0
