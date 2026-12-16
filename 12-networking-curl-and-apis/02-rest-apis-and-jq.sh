#!/usr/bin/env bash
# ==============================================================================
# Script Name:  02-rest-apis-and-jq.sh
# Description:  Demonstrates REST API GET/POST requests and JSON parsing with jq.
# Usage:        chmod +x 02-rest-apis-and-jq.sh && ./02-rest-apis-and-jq.sh
# ==============================================================================

if ! command -v curl >/dev/null 2>&1 || ! command -v jq >/dev/null 2>&1; then
    echo "Error: Both 'curl' and 'jq' must be installed to run this script." >&2
    echo "Install jq via: sudo apt install jq  OR  brew install jq" >&2
    exit 1
fi

# 1. GET Request + Parsing JSON with jq (-r outputs raw strings without quotes)
echo "=== 1. Fetching Public GitHub Repo Metadata (GET) ==="
repo_json=$(curl -fsSL \
    -H "Accept: application/vnd.github+json" \
    -H "User-Agent: Unix-Shell-Tutorial" \
    "https://github.com/repos/torvalds.linux")

repo_name=$(jq -r '.full_name' <<< "$repo_json")
stars=$(jq -r '.stargazers_count' <<< "$repo_json")
default_branch=$(jq -r '.default_branch' <<< "$repo_json")

printf "Repository: %s | Stars: %s | Default Branch: %s\n" \
    "$repo_name" "$stars" "$default_branch"

# 2. Safely Constructing a JSON Payload with 'jq -n' & Sending a POST Request
# Never concatenate strings manually like '{"user":"'"$user"'"}' — quotes will break it!
echo ""
echo "=== 2. Sending Authenticated JSON POST Request ==="
username="alice_dev"
deploy_note='Deployed build #42 with "zero" downtime'

json_payload=$(jq -n \
    --arg user "$username" \
    --arg note "$deploy_note" \
    --argjson retry 3 \
    '{deployer: $user, message: $note, max_retries: $retry}')

echo "Generated Safe JSON Payload:"
echo "$json_payload"

# Send POST request to httpbin.org (echoes back what we sent)
post_response=$(curl -fsSL -X POST "https://httpbin.org/post" \
    -H "Content-Type: application/json" \
    -H "Authorization: Bearer demo_token_12345" \
    -d "$json_payload")

echo ""
echo "Server Echoed Back JSON:"
jq '.json' <<< "$post_response"

exit 0
