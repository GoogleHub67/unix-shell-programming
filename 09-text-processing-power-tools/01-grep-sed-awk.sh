#!/usr/bin/env bash
# ==============================================================================
# Script Name:  01-grep-sed-awk.sh
# Description:  Demonstrates grep, sed, awk, sort, and uniq on sample log data.
# Usage:        chmod +x 01-grep-sed-awk.sh && ./01-grep-sed-awk.sh
# ==============================================================================

WORK_DIR=$(mktemp -d)
LOG_FILE="$WORK_DIR/access.log"

cat <<'EOF' > "$LOG_FILE"
192.168.1.10 GET /index.html 200 120ms
192.168.1.25 POST /api/login 401 45ms
192.168.1.10 GET /dashboard 200 210ms
10.0.0.5 GET /api/data 500 980ms
192.168.1.25 POST /api/login 401 50ms
10.0.0.5 GET /admin 403 15ms
192.168.1.10 GET /profile 200 110ms
EOF

# 1. grep: Extended Regex (-E) and Line Numbers (-n)
echo "=== 1. grep: All HTTP 4xx/5xx Errors ==="
grep -nE " (40[0-9]|50[0-9]) " "$LOG_FILE"

# 2. sed: Stream Substitution (s/old/new/g)
echo ""
echo "=== 2. sed: Masking Private IP Prefixes ==="
sed -E 's/192\.168\.1\.[0-9]+/[REDACTED_IP]/g' "$LOG_FILE" | head -n 3

# 3. awk: Column Extraction & Conditional Math
# Columns: $1=IP, $2=Method, $3=Path, $4=Status, $5=Latency
echo ""
echo "=== 3. awk: Slow Requests (> 150ms) ==="
awk '{
    latency = $5
    sub(/ms/, "", latency)
    if (latency + 0 > 150) {
        printf "IP: %-13s | Path: %-12s | Latency: %s\n", $1, $3, $5
    }
}' "$LOG_FILE"

# 4. Classic Pipeline: Top Requesting IP Addresses
echo ""
echo "=== 4. Top Requesting IPs (awk + sort + uniq) ==="
awk '{print $1}' "$LOG_FILE" | sort | uniq -c | sort -nr

rm -rf "$WORK_DIR"
exit 0
