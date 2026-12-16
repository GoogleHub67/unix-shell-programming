#!/usr/bin/env bash
# ==============================================================================
# Script Name:  01-tput-colors-and-progress.sh
# Description:  Portable terminal styling with 'tput' and an inline progress bar.
# Usage:        chmod +x 01-tput-colors-and-progress.sh && ./01-tput-colors-and-progress.sh
# ==============================================================================

# Safely initialize tput colors only if stdout is an interactive terminal (-t 1)
if [[ -t 1 ]] && command -v tput >/dev/null 2>&1; then
    BOLD=$(tput bold)
    RED=$(tput setaf 1)
    GREEN=$(tput setaf 2)
    YELLOW=$(tput setaf 3)
    CYAN=$(tput setaf 6)
    RESET=$(tput sgr0)
else
    BOLD="" RED="" GREEN="" YELLOW="" CYAN="" RESET=""
fi

echo "${BOLD}${CYAN}=== Terminal Dimensions ===${RESET}"
echo "Columns: $(tput cols 2>/dev/null || echo 80) | Rows: $(tput lines 2>/dev/null || echo 24)"
echo "${GREEN}[PASS]${RESET} Database connection healthy"
echo "${YELLOW}[WARN]${RESET} Cache hit ratio below 80%"
echo "${RED}[FAIL]${RESET} Disk quota warning"

echo ""
echo "${BOLD}=== In-Place Progress Bar ===${RESET}"
for pct in 0 25 50 75 100; do
    filled=$((pct / 5))
    bar=$(printf '#%.0s' $(seq 1 "$filled") 2>/dev/null || true)
    printf "\rProgress: [%-20s] %3d%%" "$bar" "$pct"
    sleep 0.3
done
echo ""

exit 0
