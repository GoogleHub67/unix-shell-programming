#!/usr/bin/env bash
# ==============================================================================
# Script Name:  01-parameter-expansion.sh
# Description:  Native Bash string manipulation, defaults, slicing, and trimming.
# Usage:        chmod +x 01-parameter-expansion.sh && ./01-parameter-expansion.sh
# ==============================================================================

# 1. Default Values & Required Checks
unset DB_HOST
echo "DB_HOST with fallback: ${DB_HOST:-localhost}"

# Assign default permanently using ':='
: "${DB_PORT:=5432}"
echo "DB_PORT is now set to: $DB_PORT"

# 2. Path & Extension Parsing (No 'basename' or 'dirname' needed!)
filepath="/var/log/nginx/access.2026.log.gz"

echo ""
echo "=== Path & Extension Stripping ==="
echo "Full path:          $filepath"
echo "Filename only:      ${filepath##*/}"       # Strip longest */ from front
echo "Directory only:     ${filepath%/*}"        # Strip shortest /* from back
echo "Remove .gz:         ${filepath%.gz}"       # Strip .gz from back
echo "Base name (no ext): ${filepath%%.*}"       # Strip longest .* from back
echo "Final extension:    ${filepath##*.}"       # Strip longest *. from front

# 3. Search, Replace & Slicing
echo ""
echo "=== Slicing, Replacement & Case ==="
raw_text="  hello_unix_world_2026  "
echo "Length of raw_text: ${#raw_text}"
echo "Substring (2..7):   ${raw_text:2:5}"

clean_text="${raw_text//_/ }"                 # Replace all underscores with spaces
echo "Replaced '_':      '$clean_text'"
echo "Uppercase:          ${clean_text^^}"
echo "Lowercase:          ${clean_text,,}"

exit 0
