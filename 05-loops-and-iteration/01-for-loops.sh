#!/usr/bin/env bash
# ==============================================================================
# Script Name:  01-for-loops.sh
# Description:  Demonstrates list, range, array, glob, and C-style for loops.
# Usage:        chmod +x 01-for-loops.sh && ./01-for-loops.sh
# ==============================================================================

# 1. Iterating over a simple list
echo "=== 1. Simple Word List ==="
for fruit in apple banana cherry; do
    echo "Processing fruit: $fruit"
done

# 2. Brace Expansion Ranges ({start..end..step})
echo ""
echo "=== 2. Numeric Ranges ==="
for num in {1..5}; do
    printf "%d " "$num"
done
echo ""

echo "Even numbers (0 to 10):"
for even in {0..10..2}; do
    printf "%d " "$even"
done
echo ""

# 3. Iterating over an Array safely (always quote "${array[@]}")
echo ""
echo "=== 3. Array Iteration (Preserving Spaces) ==="
files=("access log.txt" "error log.txt" "system report.pdf")

for file in "${files[@]}"; do
    echo "Archiving file: '$file'"
done

# 4. C-Style For Loop
echo ""
echo "=== 4. C-Style Counter ==="
for (( i = 1; i <= 3; i++ )); do
    echo "Attempt #$i"
done

# 5. Safe File Globbing (Never use 'for f in $(ls)')
echo ""
echo "=== 5. File Globbing ==="
WORK_DIR=$(mktemp -d)
touch "$WORK_DIR/app.log" "$WORK_DIR/db.log" "$WORK_DIR/readme.txt"

# 'shopt -s nullglob' ensures the loop doesn't run literally on "*.log" if no matches exist
shopt -s nullglob
for logfile in "$WORK_DIR"/*.log; do
    echo "Found log file: $(basename "$logfile")"
done
shopt -u nullglob

rm -rf "$WORK_DIR"
exit 0
