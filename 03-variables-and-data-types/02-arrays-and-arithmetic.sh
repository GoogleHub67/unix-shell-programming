#!/usr/bin/env bash
# ==============================================================================
# Script Name:  02-arrays-and-arithmetic.sh
# Description:  Demonstrates integer arithmetic, indexed arrays, and dictionaries.
# Usage:        chmod +x 02-arrays-and-arithmetic.sh && ./02-arrays-and-arithmetic.sh
# ==============================================================================

# 1. Integer Arithmetic with $(( ... ))
a=15
b=4

echo "=== Integer Arithmetic ($a and $b) ==="
echo "Addition:       $((a + b))"
echo "Subtraction:    $((a - b))"
echo "Multiplication: $((a * b))"
echo "Division:       $((a / b)) (Note: truncates decimals!)"
echo "Modulo:         $((a % b))"

# Incrementing a counter
count=0
((count++))
((count += 5))
echo "Updated count:  $count"

# 2. Indexed Arrays (Zero-based lists)
echo ""
echo "=== Indexed Arrays ==="
servers=("web-01" "web-02" "db-01" "cache-01")

# Append a new element
servers+=("worker-01")

echo "First server:    ${servers[0]}"
echo "Third server:    ${servers[2]}"
echo "All servers:     ${servers[@]}"
echo "Total count:     ${#servers[@]}"
echo "Array indices:   ${!servers[@]}"

# Delete an element
unset 'servers[3]'
echo "After removing index 3: ${servers[@]}"

# 3. Associative Arrays (Key-Value Maps - requires Bash 4+)
echo ""
echo "=== Associative Arrays (Dictionaries) ==="
declare -A server_ips
server_ips["web-01"]="10.0.1.10"
server_ips["db-01"]="10.0.1.20"
server_ips["cache-01"]="10.0.1.30"

echo "IP of db-01:     ${server_ips["db-01"]}"
echo "All keys:        ${!server_ips[@]}"
echo "All values:      ${server_ips[@]}"

exit 0
