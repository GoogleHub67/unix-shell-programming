#!/usr/bin/env bash
# ==============================================================================
# Script Name:  02-long-flags-parser.sh
# Description:  Supports both short (-e) and long (--env, --env=val) CLI flags.
# Usage:        ./02-long-flags-parser.sh --env=prod --dry-run app1 app2
# ==============================================================================

environment="dev"
dry_run=false
targets=()

usage() {
    cat <<EOF
Usage: $(basename "$0") [OPTIONS] [TARGETS...]

Options:
  -e, --env ENV       Target environment (dev, staging, prod)
  -d, --dry-run       Simulate actions without making changes
  -h, --help          Display this help menu
EOF
}

while [[ $# -gt 0 ]]; do
    case "$1" in
        -h|--help)
            usage
            exit 0
            ;;
        -d|--dry-run)
            dry_run=true
            shift
            ;;
        -e|--env)
            if [[ -z "${2:-}" || "$2" == -* ]]; then
                echo "Error: $1 requires an environment value." >&2
                exit 1
            fi
            environment="$2"
            shift 2
            ;;
        --env=*)
            environment="${1#*=}" # Strip '--env=' prefix
            shift
            ;;
        --)
            # Standard Unix '--' signals the end of options
            shift
            targets+=("$@")
            break
            ;;
        -*)
            echo "Error: Unknown option '$1'" >&2
            usage >&2
            exit 1
            ;;
        *)
            # Collect non-flag positional arguments
            targets+=("$1")
            shift
            ;;
    esac
done

echo "=== Deployment Summary ==="
echo "Environment: $environment"
echo "Dry Run:     $dry_run"
echo "Targets:     ${targets[*]:-none}"

exit 0
