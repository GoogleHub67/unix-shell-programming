#!/usr/bin/env bash
# ==============================================================================
# Script Name:  02-interactive-menus-and-prompts.sh
# Description:  Demonstrates interactive Y/N confirmations, hidden password input,
#               and Bash 'select' menus.
# Usage:        chmod +x 02-interactive-menus-and-prompts.sh && ./02-interactive-menus-and-prompts.sh
# ==============================================================================

set -euo pipefail

# 1. Safe Yes/No Confirmation Prompt Helper
confirm_action() {
    local prompt="${1:-Are you sure?}"
    local reply
    while true; do
        read -r -p "$prompt [y/N]: " reply
        case "${reply,,}" in
            y|yes) return 0 ;;
            n|no|"") return 1 ;;
            *) echo "Please answer 'y' or 'n'." ;;
        esac
    done
}

# 2. Reading Secret Input Silently ('read -s')
read_secret() {
    local secret_val
    read -r -s -p "Enter demo API token (input hidden): " secret_val
    echo ""
    echo "Captured secret of length: ${#secret_val} characters."
}

# 3. Built-in 'select' Interactive Menu
echo "=== Interactive Shell Menu Demo ==="
PS3="Choose an environment number (1-4): "
options=("Development" "Staging" "Production" "Quit")

select choice in "${options[@]}"; do
    case "$choice" in
        "Development"|"Staging")
            echo "Selected: $choice"
            break
            ;;
        "Production")
            if confirm_action "Deploy to PRODUCTION?"; then
                echo "Proceeding with Production deployment!"
            else
                echo "Deployment aborted."
            fi
            break
            ;;
        "Quit")
            echo "Exiting menu."
            break
            ;;
        *)
            echo "Invalid option '${REPLY:-}'. Try again."
            ;;
    esac
done

read_secret
exit 0
