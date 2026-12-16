#!/usr/bin/env bash
# ==============================================================================
# Script Name:  01-cross-shell-compatibility.sh
# Description:  Identifies the active shell and demonstrates cross-shell patterns.
# Usage:        chmod +x 01-cross-shell-compatibility.sh && ./01-cross-shell-compatibility.sh
# ==============================================================================

echo "=== Runtime Shell Identification ==="
if [[ -n "${BASH_VERSION:-}" ]]; then
    echo "Running under Bash version: $BASH_VERSION"
elif [[ -n "${ZSH_VERSION:-}" ]]; then
    echo "Running under Zsh version:  $ZSH_VERSION"
else
    echo "Running under another POSIX-compatible shell ($0)"
fi

# Golden Rule for Automation:
# Even if your daily interactive terminal is Zsh or Fish, ALWAYS put
# '#!/usr/bin/env bash' or '#!/bin/sh' at the top of automation scripts
# so teammates and CI/CD runners execute them predictably!

echo ""
echo "Safe cross-shell iteration (avoids 0-based vs 1-based array index differences):"
for item in "first" "second" "third"; do
    echo "  -> $item"
done

exit 0
