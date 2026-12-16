#!/usr/bin/env bash
# ==============================================================================
# Script Name:  02-while-until-and-file-reading.sh
# Description:  Demonstrates while, until, break/continue, and safe file reading.
# Usage:        chmod +x 02-while-until-and-file-reading.sh && ./02-while-until-and-file-reading.sh
# ==============================================================================

# 1. 'while' loop with 'continue' and 'break'
echo "=== 1. While Loop with continue & break ==="
counter=0
while (( counter < 10 )); do
    ((counter++))

    # Skip even numbers
    if (( counter % 2 == 0 )); then
        continue
    fi

    # Stop completely when counter reaches 7
    if (( counter == 7 )); then
        echo "Reached 7! Breaking out of loop."
        break
    fi

    echo "Odd number: $counter"
done

# 2. 'until' loop (runs UNTIL condition becomes true)
echo ""
echo "=== 2. Until Loop (Countdown) ==="
seconds_left=3
until (( seconds_left == 0 )); do
    echo "Launching in $seconds_left..."
    ((seconds_left--))
done
echo "Liftoff!"

# 3. Reading a File Line-by-Line Safely (IFS= read -r)
echo ""
echo "=== 3. Reading a File Safely ==="
WORK_DIR=$(mktemp -d)
cat <<EOF > "$WORK_DIR/hosts.txt"
10.0.0.1   web-server-01
10.0.0.2   db-server-01
# This is a comment line
10.0.0.3   cache-server-01
EOF

line_num=0
while IFS= read -r line; do
    ((line_num++))
    # Skip empty lines or comments
    [[ -z "$line" || "$line" =~ ^# ]] && continue
    printf "Line %d -> %s\n" "$line_num" "$line"
done < "$WORK_DIR/hosts.txt"

rm -rf "$WORK_DIR"
exit 0
