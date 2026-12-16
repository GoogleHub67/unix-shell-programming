#!/usr/bin/env bash
# ==============================================================================
# Script Name:  01-expansion-order-and-ifs.sh
# Description:  Demonstrates the 7 shell expansion stages and custom $IFS parsing.
# Usage:        chmod +x 01-expansion-order-and-ifs.sh && ./01-expansion-order-and-ifs.sh
# ==============================================================================

# 1. Why {1..$max} Fails (Brace expansion happens BEFORE variable expansion!)
max=4
echo "Broken brace with variable: {1..$max}"
echo "Working brace literal:      "{1..4}
echo "Dynamic sequence with seq:  $(seq 1 "$max" | tr '\n' ' ')"
echo ""

# 2. Custom $IFS (Internal Field Separator) for Parsing Delimited Strings
# Always localize IFS to a single 'read' command so it doesn't affect the rest of the script!
csv_record="1042:alice:DevOps Engineer:/bin/bash"

IFS=':' read -r uid username role shell <<< "$csv_record"
printf "UID: %s | User: %s | Role: %s | Shell: %s\n" "$uid" "$username" "$role" "$shell"

# 3. Disabling Pathname Expansion (Globbing) with 'set -f'
echo ""
pattern="*.sh"
echo "Unquoted glob expands to files:   " $pattern

set -f  # Disable globbing ('noglob')
echo "With 'set -f' (globbing off):    " $pattern
set +f  # Re-enable globbing

exit 0
