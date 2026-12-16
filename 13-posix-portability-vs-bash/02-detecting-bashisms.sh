#!/bin/sh
# ==============================================================================
# Script Name:  02-detecting-bashisms.sh
# Description:  Demonstrates portable alternatives to common Bash-only features.
# Usage:        sh 02-detecting-bashisms.sh
# ==============================================================================

# 1. Portable Command Existence Check (Never use 'which' in scripts!)
check_dependency() {
    cmd="$1"
    if command -v "$cmd" >/dev/null 2>&1; then
        printf "[OK]      '%s' is installed at %s\n" "$cmd" "$(command -v "$cmd")"
    else
        printf "[MISSING] '%s' is not installed.\n" "$cmd" >&2
        return 1
    fi
}

check_dependency "awk"
check_dependency "sed"

# 2. Portable Substring Check (Replacing [[ "$str" == *"sub"* ]])
greeting="Welcome to Alpine Linux"
case "$greeting" in
    *Alpine*)
        printf "Matched substring 'Alpine' portably!\n"
        ;;
esac

# 3. Portable User Input (Replacing 'read -p "Prompt: " var')
printf "Simulating prompt without 'read -p' (POSIX-safe).\n"

exit 0
