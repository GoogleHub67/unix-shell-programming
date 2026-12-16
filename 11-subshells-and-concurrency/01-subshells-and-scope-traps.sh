#!/usr/bin/env bash
# ==============================================================================
# Script Name:  01-subshells-and-scope-traps.sh
# Description:  Demonstrates subshell isolation (...) vs { ...; } and pipe traps.
# Usage:        chmod +x 01-subshells-and-scope-traps.sh && ./01-subshells-and-scope-traps.sh
# ==============================================================================

# 1. Subshell (...) Isolation
# Great when you want to temporarily 'cd' or change variables without affecting main script
start_dir="$PWD"
state="INITIAL"

(
    cd /tmp || exit 1
    state="MODIFIED_IN_SUBSHELL"
    echo "Inside subshell  -> PWD: $PWD | state: $state"
)

echo "Outside subshell -> PWD: $PWD | state: $state"

# 2. Command Grouping { ...; } (Runs in CURRENT shell)
echo ""
{
    state="MODIFIED_IN_GROUP"
    echo "Inside group     -> state: $state"
}
echo "Outside group    -> state: $state"

# 3. The Classic Pipeline Subshell Trap (and how to fix it)
echo ""
echo "=== Pipeline Subshell Variable Trap ==="
WORK_DIR=$(mktemp -d)
printf "alpha\nbeta\ngamma\n" > "$WORK_DIR/items.txt"

# BROKEN WAY: Pipe creates a subshell for 'while', so 'bad_count' stays 0 outside!
bad_count=0
cat "$WORK_DIR/items.txt" | while IFS= read -r item; do
    ((bad_count++))
done
echo "Count after piped while loop (BROKEN): $bad_count"

# RIGHT WAY: Process Substitution < <(...) keeps 'while' in the main shell!
good_count=0
while IFS= read -r item; do
    ((good_count++))
done < <(cat "$WORK_DIR/items.txt")
echo "Count using Process Substitution (FIXED): $good_count"

rm -rf "$WORK_DIR"
exit 0
