#!/usr/bin/env bash
# ==============================================================================
# Script Name:  01-getopts-short-flags.sh
# Description:  Demonstrates POSIX-compliant short-flag parsing using getopts.
# Usage:        ./01-getopts-short-flags.sh -v -n "WebServer" -c 3 extra_arg
# ==============================================================================

# Default values
verbose=false
service_name="default-app"
retry_count=1

usage() {
    cat <<EOF
Usage: $(basename "$0") [-h] [-v] [-n NAME] [-c COUNT] [target...]

Options:
  -h          Show this help message and exit
  -v          Enable verbose logging
  -n NAME     Set the service name (default: $service_name)
  -c COUNT    Number of retries (default: $retry_count)
EOF
}

# Leading ':' enables silent error handling (: for missing arg, ? for bad flag)
while getopts ":hvn:c:" opt; do
    case "$opt" in
        h)
            usage
            exit 0
            ;;
        v)
            verbose=true
            ;;
        n)
            service_name="$OPTARG"
            ;;
        c)
            if [[ ! "$OPTARG" =~ ^[0-9]+$ ]]; then
                echo "Error: -c requires a positive integer." >&2
                exit 1
            fi
            retry_count="$OPTARG"
            ;;
        :)
            echo "Error: Option -$OPTARG requires an argument." >&2
            usage >&2
            exit 1
            ;;
        \?)
            echo "Error: Unknown option -$OPTARG" >&2
            usage >&2
            exit 1
            ;;
    esac
done

# Shift away all processed options so $1 becomes the first positional argument
shift $((OPTIND - 1))

echo "=== Parsed Configuration ==="
echo "Verbose Mode: $verbose"
echo "Service Name: $service_name"
echo "Retry Count:  $retry_count"
echo "Remaining Positional Args ($#): $*"

exit 0
