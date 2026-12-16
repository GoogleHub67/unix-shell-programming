#!/usr/bin/env bash
# ==============================================================================
# Script Name:  01-variables-and-quoting.sh
# Description:  Demonstrates variable rules, quoting behavior, and substitution.
# Usage:        chmod +x 01-variables-and-quoting.sh && ./01-variables-and-quoting.sh
# ==============================================================================

# 1. Variable Assignment (NO spaces around '=')
app_name="LogProcessor"
version="1.4.2"

# Constants (cannot be modified later in the script)
readonly MAX_RETRIES=3

echo "Starting $app_name (v$version) with max retries: $MAX_RETRIES"

# 2. Curly Braces for Clarity
prefix="backup"
echo "Archive file: ${prefix}_2026.tar.gz"

# 3. Single Quotes vs. Double Quotes
user_file="My Vacation Photo.jpg"

# shellcheck disable=SC2016
echo 'Single quotes (literal): $user_file'
echo "Double quotes (expanded): $user_file"

# 4. Command Substitution $(...)
today=$(date +"%Y-%m-%d")
kernel_version=$(uname -r)

printf "Date: %s | Kernel: %s\n" "$today" "$kernel_version"

# 5. Unsetting Variables
temp_token="secret_123"
unset temp_token
echo "Token after unset: '${temp_token:-EMPTY}'"

exit 0
