#!/usr/bin/env bash
# ==============================================================================
# Script Name:  01-redirection-streams.sh
# Description:  Demonstrates stdout, stderr, redirection operators, and /dev/null.
# Usage:        chmod +x 01-redirection-streams.sh && ./01-redirection-streams.sh
# ==============================================================================

# Create a temporary workspace so we don't clutter your current directory
WORK_DIR=$(mktemp -d)
echo "Created temporary workspace at: $WORK_DIR"

# 1. Overwriting (>) vs Appending (>>)
echo "Line 1: Initial log entry" > "$WORK_DIR/app.log"
echo "Line 2: Second log entry" >> "$WORK_DIR/app.log"
echo "Line 3: Third log entry" >> "$WORK_DIR/app.log"

echo "--- Contents of app.log ---"
cat "$WORK_DIR/app.log"

# 2. Separating stdout (1) and stderr (2)
# We will list an existing file AND a non-existent file at the same time.
echo ""
echo "--- Separating stdout and stderr ---"
ls "$WORK_DIR/app.log" "$WORK_DIR/does_not_exist.txt" \
    > "$WORK_DIR/valid_files.txt" \
    2> "$WORK_DIR/error_messages.txt"

echo "Saved stdout (valid files):"
cat "$WORK_DIR/valid_files.txt"

echo "Saved stderr (errors):"
cat "$WORK_DIR/error_messages.txt"

# 3. Silencing output with /dev/null
# Redirecting both stdout and stderr (> /dev/null 2>&1) runs a command silently.
echo ""
echo "--- Silencing noisy output ---"
ls "$WORK_DIR/does_not_exist.txt" > /dev/null 2>&1
echo "The command above failed, but you saw zero error text on screen!"

# Clean up temporary files
rm -rf "$WORK_DIR"
echo "Cleaned up temporary workspace."

exit 0
