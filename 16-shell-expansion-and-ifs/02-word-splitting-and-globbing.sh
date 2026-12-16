#!/usr/bin/env bash
# ==============================================================================
# Script Name:  02-word-splitting-and-globbing.sh
# Description:  Demonstrates safe array splitting (IFS + read -a) and extglob.
# Usage:        chmod +x 02-word-splitting-and-globbing.sh && ./02-word-splitting-and-globbing.sh
# ==============================================================================

# 1. Splitting a Delimited String Safely into an Array (No Globbing Risk!)
raw_tags="linux,bash,automation,devops"

# Temporarily disable globbing so values like "v1.*" don't expand to filenames
set -f
IFS=',' read -ra tag_array <<< "$raw_tags"
set +f

echo "=== 1. Safe String-to-Array Splitting ==="
echo "Parsed ${#tag_array[@]} tags:"
for tag in "${tag_array[@]}"; do
    echo "  - $tag"
done

# 2. Extended Globbing (extglob) for Advanced Pattern Matching
echo ""
echo "=== 2. Extended Globbing (extglob) ==="
WORK_DIR=$(mktemp -d)
touch "$WORK_DIR/app.log" "$WORK_DIR/error.log" "$WORK_DIR/config.yml" "$WORK_DIR/readme.md"

shopt -s extglob nullglob

# Match everything EXCEPT .log files using !(pattern)
echo "Non-log files in workspace:"
for f in "$WORK_DIR"/!(*.log); do
    echo "  -> $(basename "$f")"
done

shopt -u extglob nullglob
rm -rf "$WORK_DIR"
exit 0
