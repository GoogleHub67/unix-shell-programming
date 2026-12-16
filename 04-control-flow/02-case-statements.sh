#!/usr/bin/env bash
# ==============================================================================
# Script Name:  02-case-statements.sh
# Description:  Demonstrates clean multi-branch matching using 'case' statements.
# Usage:        chmod +x 02-case-statements.sh && ./02-case-statements.sh
# ==============================================================================

# 'case' is much cleaner than long if/elif chains when matching patterns.
# Note: ';;' ends each branch (like 'break' in C/Java).

environment="${1:-staging}"
echo "Evaluating deployment target: '$environment'"

case "$environment" in
    prod|production)
        echo "🚨 WARNING: Deploying to PRODUCTION. Extra approvals required!"
        ;;
    stage|staging)
        echo "🧪 Deploying to STAGING environment for QA testing."
        ;;
    dev|development)
        echo "💻 Deploying to local DEVELOPMENT sandbox."
        ;;
    test-*)
        echo "🔍 Matched wildcard test environment: $environment"
        ;;
    *)
        echo "❌ Unknown environment '$environment'. Use: prod | stage | dev"
        exit 1
        ;;
esac

# Practical Example: Identifying File Type by Extension
filename="archive_2026.tar.gz"
echo ""
echo "Inspecting file: $filename"

case "$filename" in
    *.tar.gz|*.tgz)
        echo "Action: Extract with 'tar -xzf'"
        ;;
    *.zip)
        echo "Action: Extract with 'unzip'"
        ;;
    *.sh)
        echo "Action: Execute with 'bash'"
        ;;
    *)
        echo "Action: Unknown file format"
        ;;
esac

exit 0
