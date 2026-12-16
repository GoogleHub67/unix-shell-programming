#!/usr/bin/env bash
# ==============================================================================
# Script Name:  01-http-requests-and-status.sh
# Description:  Demonstrates HTTPS requests, status code extraction, and headers.
# Usage:        chmod +x 01-http-requests-and-status.sh && ./01-http-requests-and-status.sh
# ==============================================================================

# Ensure 'curl' is installed before proceeding
if ! command -v curl >/dev/null 2>&1; then
    echo "Error: 'curl' is required for this script." >&2
    exit 1
fi

# 1. Website Health Check (Capturing ONLY the HTTP Status Code)
check_url_health() {
    local url="$1"
    local http_code

    # -sS: silent without hiding network errors
    # -L:  follow redirects (301/302)
    # -o /dev/null: discard response body
    # -w "%{http_code}": output only the 3-digit HTTP status
    http_code=$(curl -sSL -o /dev/null -w "%{http_code}" --connect-timeout 5 "$url" || echo "000")

    if [[ "$http_code" -ge 200 && "$http_code" -lt 300 ]]; then
        printf "[UP]   %-35s (HTTP %s)\n" "$url" "$http_code"
    else
        printf "[DOWN] %-35s (HTTP %s)\n" "$url" "$http_code"
    fi
}

echo "=== 1. URL Health Checks ==="
check_url_health "https://httpbin.org/status/200"
check_url_health "https://httpbin.org/status/404"
check_url_health "https://httpbin.org/redirect/1"

# 2. Capturing BOTH Response Body AND Status Code in a Single Request
echo ""
echo "=== 2. Separating Body and HTTP Status Code ==="
response=$(curl -sS -w "\n%{http_code}" "https://httpbin.org/json")

# Extract last line as HTTP code, and everything before it as body
status_code="${response##*$'\n'}"
body="${response%$'\n'*}"

echo "HTTP Status: $status_code"
echo "Body Preview (first 5 lines):"
echo "$body" | head -n 5

# 3. Inspecting Response Headers Only (-I / --head)
echo ""
echo "=== 3. Inspecting HTTP Headers ==="
curl -sSI "https://example.com" | grep -iE "^(HTTP/|content-type:|server:)"

exit 0
