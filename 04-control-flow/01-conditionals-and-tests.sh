#!/usr/bin/env bash
# ==============================================================================
# Script Name:  01-conditionals-and-tests.sh
# Description:  Demonstrates exit codes, if/elif/else, [[ ]], (( )), and && / ||.
# Usage:        chmod +x 01-conditionals-and-tests.sh && ./01-conditionals-and-tests.sh
# ==============================================================================

# 1. Inspecting Exit Codes ($?)
ls /etc/hosts > /dev/null 2>&1
echo "Exit code for existing file: $?"

ls /nonexistent_path_xyz > /dev/null 2>&1
echo "Exit code for missing file:  $?"

# 2. String & Regex Checks with [[ ... ]]
echo ""
echo "=== String & Regex Checks ==="
username="admin_dev"

if [[ -z "$username" ]]; then
    echo "Error: Username cannot be empty."
elif [[ "$username" =~ ^admin_ ]]; then
    echo "Welcome, privileged user: $username"
else
    echo "Welcome, standard user: $username"
fi

# 3. Numeric Comparisons with (( ... )) and [[ ... ]]
echo ""
echo "=== Numeric Comparisons ==="
disk_usage=85

if (( disk_usage >= 90 )); then
    echo "CRITICAL: Disk usage is at ${disk_usage}%!"
elif [[ "$disk_usage" -ge 75 && "$disk_usage" -lt 90 ]]; then
    echo "WARNING: Disk usage is getting high (${disk_usage}%)."
else
    echo "OK: Disk usage is normal (${disk_usage}%)."
fi

# 4. File System Checks
echo ""
echo "=== File Checks ==="
target_file="/etc/passwd"

if [[ -f "$target_file" && -r "$target_file" ]]; then
    echo "Success: '$target_file' exists and is readable."
else
    echo "Error: Cannot read '$target_file'."
fi

# 5. Short-Circuiting (&& and ||)
echo ""
echo "=== Short-Circuit Operators ==="
mkdir -p /tmp/demo_check && echo "Directory ready!" || echo "Failed to create directory."
rmdir /tmp/demo_check

exit 0
