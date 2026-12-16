#!/usr/bin/env bash
# ==============================================================================
# Script Name:  02-modular-library.sh
# Description:  Demonstrates splitting reusable code into a sourced library file.
# Usage:        chmod +x 02-modular-library.sh && ./02-modular-library.sh
# ==============================================================================

WORK_DIR=$(mktemp -d)
LIB_FILE="$WORK_DIR/lib_logger.sh"

# 1. Create a standalone reusable library file
cat <<'EOF' > "$LIB_FILE"
# Reusable Logging Library (lib_logger.sh)

log_info() {
    printf "[%s] [INFO]  %s\n" "$(date +%H:%M:%S)" "$*"
}

log_warn() {
    printf "[%s] [WARN]  %s\n" "$(date +%H:%M:%S)" "$*" >&2
}

log_error() {
    printf "[%s] [ERROR] %s\n" "$(date +%H:%M:%S)" "$*" >&2
}
EOF

# 2. Import ('source') the library into the current shell session
# Note: 'source file.sh' and '. file.sh' do the exact same thing.
# shellcheck source=/dev/null
source "$LIB_FILE"

# 3. Use the imported functions seamlessly
log_info "Starting system backup workflow..."
log_warn "Disk space is below 20% threshold."
log_error "Failed to reach remote backup server."
log_info "Workflow finished."

# Clean up
rm -rf "$WORK_DIR"
exit 0
