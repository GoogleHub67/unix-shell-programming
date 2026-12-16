#!/bin/sh
# ==============================================================================
# Script Name:  01-posix-compliant-script.sh
# Description:  100% POSIX-compliant shell script (runs on sh, dash, ash, bash).
# Usage:        chmod +x 01-posix-compliant-script.sh && ./01-posix-compliant-script.sh
# ==============================================================================

set -eu

# 1. POSIX Function Syntax (never use the 'function' keyword)
log_msg() {
    printf "[%s] %s\n" "$(date +%H:%M:%S)" "$1"
}

# 2. POSIX Arithmetic & While Loop (no (( )) or {1..5})
count=1
while [ "$count" -le 3 ]; do
    log_msg "POSIX iteration #$count"
    count=$((count + 1))
done

# 3. Replacing [[ $str == prefix* ]] with POSIX 'case'
filename="backup_2026.tar.gz"
case "$filename" in
    *.tar.gz|*.tgz)
        log_msg "Detected gzipped tarball: $filename"
        ;;
    *)
        log_msg "Other file type: $filename"
        ;;
esac

# 4. Simulating Arrays in POSIX sh using Positional Parameters (set --)
set -- "web-01" "db-01" "cache-01"
log_msg "Total servers in POSIX list: $#"

for server in "$@"; do
    printf "  -> Checking %s\n" "$server"
done

exit 0
