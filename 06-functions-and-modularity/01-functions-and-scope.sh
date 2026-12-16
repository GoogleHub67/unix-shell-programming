#!/usr/bin/env bash
# ==============================================================================
# Script Name:  01-functions-and-scope.sh
# Description:  Demonstrates function arguments, local scope, and return values.
# Usage:        chmod +x 01-functions-and-scope.sh && ./01-functions-and-scope.sh
# ==============================================================================

# Global variable
app_status="READY"

# 1. Local vs. Global Scope
demonstrate_scope() {
    # 'local' restricts this variable to the function only
    local temp_secret="hidden_value"
    # Without 'local', this modifies the global variable!
    app_status="RUNNING"

    echo "Inside function -> temp_secret: $temp_secret | app_status: $app_status"
}

demonstrate_scope
echo "Outside function -> temp_secret: '${temp_secret:-UNSET}' | app_status: $app_status"

# 2. Handling Arguments & Returning Exit Status (0 = true, 1 = false)
is_valid_port() {
    local port="$1"

    # Ensure an argument was provided and is numeric
    if [[ -z "$port" || ! "$port" =~ ^[0-9]+$ ]]; then
        return 1
    fi

    if (( port >= 1 && port <= 65535 )); then
        return 0
    else
        return 1
    fi
}

echo ""
echo "=== Port Validation (Exit Status) ==="
for test_port in 8080 99999 "abc"; do
    if is_valid_port "$test_port"; then
        echo "Port '$test_port' is VALID."
    else
        echo "Port '$test_port' is INVALID."
    fi
done

# 3. Returning String/Calculated Data via Command Substitution $(...)
format_bytes() {
    local bytes="$1"
    local kb=$(( bytes / 1024 ))
    # Send human-readable output to stdout so caller can capture it
    printf "%d KB" "$kb"
}

echo ""
echo "=== Capturing String Output ==="
readable_size=$(format_bytes 1048576)
echo "1,048,576 bytes = $readable_size"

exit 0
