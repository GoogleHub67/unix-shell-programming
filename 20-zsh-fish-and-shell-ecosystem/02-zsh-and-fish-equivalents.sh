#!/usr/bin/env bash
# ==============================================================================
# Script Name:  02-zsh-and-fish-equivalents.sh
# Description:  Demonstrates portable idioms that work identically in Bash & Zsh,
#               plus prints side-by-side Fish shell syntax equivalents.
# Usage:        chmod +x 02-zsh-and-fish-equivalents.sh && ./02-zsh-and-fish-equivalents.sh
# ==============================================================================

set -euo pipefail

# 1. Avoiding the 0-based (Bash) vs 1-based (Zsh) Array Trap
# Instead of indexing ${arr[0]} vs ${arr[1]}, iterate directly or shift positional args:
set -- "alpha" "beta" "gamma"
echo "First item (works in sh, Bash, AND Zsh): $1"

echo "Looping over items (works in sh, Bash, AND Zsh):"
for item in "$@"; do
    echo "  * $item"
done

# 2. Side-by-Side Syntax Reference (Bash/Zsh vs. Fish)
echo ""
cat <<'EOF'
=== Quick Syntax Comparison: Bash/Zsh vs. Fish ===

Task                  | Bash / Zsh                 | Fish Shell
----------------------|----------------------------|---------------------------
Set variable          | name="Alice"               | set name "Alice"
Export env var        | export PATH="$PATH:/bin"   | set -gx PATH $PATH /bin
Command substitution  | today=$(date +%F)          | set today (date +%F)
If condition          | if [[ -f file ]]; then ... | if test -f file; ... end
Last exit status      | $?                         | $status
EOF

exit 0
