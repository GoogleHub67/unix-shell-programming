#!/usr/bin/env bash
# ==============================================================================
# Script Name:  01-hello-world.sh
# Description:  Demonstrates basic script anatomy, comments, and output commands.
# Usage:        chmod +x 01-hello-world.sh && ./01-hello-world.sh
# ==============================================================================

# 1. Comments
# Everything after a '#' symbol is ignored by the shell (except the #! shebang).
# Use comments generously to explain WHY your code does something.

# 2. Basic Output with 'echo'
# 'echo' prints text to the terminal followed by a newline automatically.
echo "Hello, Unix World!"

# 3. Formatted Output with 'printf'
# 'printf' is more reliable and portable than 'echo' across different Unix systems.
# Note: 'printf' does NOT add a newline automatically—you must add '\n'.
printf "Hello again, %s! Today is %s.\n" "$USER" "$(date +%A)"

# 4. Exit Status
# Every Unix command returns an exit code (0 = success, 1-255 = error).
# Explicitly exiting with 0 signals to other programs that everything worked.
exit 0
