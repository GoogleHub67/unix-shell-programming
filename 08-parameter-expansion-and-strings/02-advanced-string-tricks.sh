#!/usr/bin/env bash
# ==============================================================================
# Script Name:  02-advanced-string-tricks.sh
# Description:  Practical URL parsing, indirect variable expansion, and padding.
# Usage:        chmod +x 02-advanced-string-tricks.sh && ./02-advanced-string-tricks.sh
# ==============================================================================

# 1. Pure Bash URL Parser (Zero external commands spawned)
url="https://github.com/repos/torvalds/linux/issues?state=open"

protocol="${url%%://*}"              # https
without_proto="${url#*://}"          # https://github.com...
host_port="${without_proto%%/*}"     # https://github.com
host="${host_port%%:*}"              # https://github.com
port="${host_port##*:}"              # 8443
path_query="/${without_proto#*/}"    # /repos/torvalds/linux/issues?state=open
path="${path_query%%\?*}"            # /repos/torvalds/linux/issues
query="${path_query#*\?}"            # state=open

echo "=== Pure Bash URL Breakdown ==="
printf "Protocol: %s\nHost:     %s\nPort:     %s\nPath:     %s\nQuery:    %s\n" \
    "$protocol" "$host" "$port" "$path" "$query"

# 2. Indirect Expansion (${!var_name})
echo ""
echo "=== Indirect Expansion ==="
# shellcheck disable=SC2034
ENV_PROD_URL="https://example.com"
# shellcheck disable=SC2034
ENV_STAGE_URL="https://example.com"

current_env="PROD"
target_var="ENV_${current_env}_URL"
echo "Resolved URL for $current_env: ${!target_var}"

# 3. Prefix / Suffix Addition Across Arrays
echo ""
echo "=== Batch Prefixing Array Elements ==="
services=("auth" "billing" "notifications")
echo "Docker containers: ${services[*]/#/svc-}"
echo "Systemd units:     ${services[*]/%/.service}"

exit 0
