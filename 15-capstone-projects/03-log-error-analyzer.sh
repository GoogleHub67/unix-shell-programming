#!/usr/bin/env bash
# ==============================================================================
# Script Name:  03-log-error-analyzer.sh
# Description:  Analyzes HTTP access logs for error rates, top IPs, and endpoints.
# Usage:        ./03-log-error-analyzer.sh [PATH_TO_LOG]
# ==============================================================================

set -euo pipefail

TMP_LOG=""
cleanup() { [[ -n "$TMP_LOG" ]] && rm -f "$TMP_LOG"; }
trap cleanup EXIT

# If no log path is provided, generate realistic sample data for immediate testing
if [[ $# -eq 0 ]]; then
    TMP_LOG=$(mktemp)
    cat <<'EOF' > "$TMP_LOG"
203.0.113.10 GET /api/v1/users 200
198.51.100.42 POST /api/v1/login 401
198.51.100.42 POST /api/v1/login 401
198.51.100.42 POST /api/v1/login 403
203.0.113.10 GET /api/v1/orders 500
192.0.2.88 GET /index.html 200
203.0.113.10 GET /api/v1/orders 502
192.0.2.88 GET /pricing 200
EOF
    log_file="$TMP_LOG"
    echo "[INFO] No log file passed; analyzing generated sample log..."
else
    log_file="$1"
    [[ -f "$log_file" ]] || { echo "Error: File '$log_file' not found." >&2; exit 1; }
fi

echo ""
echo "=== HTTP Status Code Breakdown ==="
awk '{codes[$4]++} END {for (c in codes) printf "  HTTP %s : %d requests\n", c, codes[c]}' "$log_file" | sort

echo ""
echo "=== Top Offending IPs (4xx / 5xx Errors) ==="
awk '$4 >= 400 {print $1}' "$log_file" | sort | uniq -c | sort -nr | \
    awk '{printf "  %-16s (%d errors)\n", $2, $1}'

echo ""
echo "=== Failing Endpoints ==="
awk '$4 >= 400 {print $2, $3, "(" $4 ")"}' "$log_file" | sort | uniq -c | sort -nr

exit 0
