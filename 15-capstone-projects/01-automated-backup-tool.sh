#!/usr/bin/env bash
# ==============================================================================
# Script Name:  01-automated-backup-tool.sh
# Description:  Creates compressed, timestamped backups with retention cleanup.
# Usage:        ./01-automated-backup-tool.sh -s /path/to/src -d /path/to/backups -r 7
# ==============================================================================

set -euo pipefail

source_dir=""
backup_dir=""
retention_days=7

usage() {
    cat <<EOF
Usage: $(basename "$0") -s SOURCE_DIR -d BACKUP_DIR [-r RETENTION_DAYS]

Options:
  -s DIR    Directory to back up (required)
  -d DIR    Destination directory for archives (required)
  -r DAYS   Delete backups older than DAYS (default: $retention_days)
  -h        Show help
EOF
}

while getopts ":s:d:r:h" opt; do
    case "$opt" in
        s) source_dir="$OPTARG" ;;
        d) backup_dir="$OPTARG" ;;
        r) retention_days="$OPTARG" ;;
        h) usage; exit 0 ;;
        *) usage >&2; exit 1 ;;
    esac
done

if [[ -z "$source_dir" || -z "$backup_dir" ]]; then
    echo "Error: Both -s (source) and -d (destination) are required." >&2
    usage >&2
    exit 1
fi

if [[ ! -d "$source_dir" ]]; then
    echo "Error: Source directory '$source_dir' does not exist." >&2
    exit 1
fi

mkdir -p "$backup_dir"

timestamp=$(date +"%Y%m%d_%H%M%S")
base_name=$(basename "$source_dir")
archive_path="$backup_dir/${base_name}_${timestamp}.tar.gz"

echo "[INFO] Archiving '$source_dir' -> '$archive_path'..."
tar -czf "$archive_path" -C "$(dirname "$source_dir")" "$base_name"

archive_size=$(du -h "$archive_path" | cut -f1)
echo "[OK]   Backup created ($archive_size)."

echo "[INFO] Pruning backups older than $retention_days days..."
find "$backup_dir" -type f -name "${base_name}_*.tar.gz" -mtime +"$retention_days" -print -delete

echo "[DONE] Backup rotation complete."
exit 0
