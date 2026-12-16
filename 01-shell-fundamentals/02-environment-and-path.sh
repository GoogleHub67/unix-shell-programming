#!/usr/bin/env bash
# ==============================================================================
# Script Name:  02-environment-and-path.sh
# Description:  Inspects built-in environment variables and explains $PATH.
# Usage:        ./02-environment-and-path.sh
# ==============================================================================

echo "=== System & User Environment ==="
echo "Current User:      $USER"
echo "Home Directory:    $HOME"
echo "Default Shell:     $SHELL"
echo "Running Bash Ver:  $BASH_VERSION"
echo "Current Directory: $PWD"
echo "Process ID (PID):  $$"

echo ""
echo "=== How \$PATH Works ==="
echo "Your shell searches these directories (in order) when you type a command:"
# Translates colons (:) into newlines so $PATH is easy to read
echo "$PATH" | tr ':' '\n'

echo ""
echo "=== Locating Commands ==="
# 'command -v' shows the exact path of an executable
printf "The 'ls' command lives at:   %s\n" "$(command -v ls)"
printf "The 'bash' command lives at: %s\n" "$(command -v bash)"

exit 0
