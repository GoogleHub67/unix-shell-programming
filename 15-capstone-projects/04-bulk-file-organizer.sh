#!/usr/bin/env bash
# ==============================================================================
# Script Name:  04-bulk-file-organizer.sh
# Description:  Sorts files in a directory into categorized subfolders safely.
# Usage:        ./04-bulk-file-organizer.sh /path/to/messy_folder
# ==============================================================================

set -euo pipefail

target_dir="${1:-}"
if [[ -z "$target_dir" || ! -d "$target_dir" ]]; then
    echo "Usage: $(basename "$0") <directory_to_organize>" >&2
    exit 1
fi

shopt -s nullglob
moved_count=0

for filepath in "$target_dir"/*; do
    # Skip subdirectories
    [[ -f "$filepath" ]] || continue

    filename=$(basename "$filepath")
    ext="${filename##*.}"
    ext_lower="${ext,,}"

    case "$ext_lower" in
        jpg|jpeg|png|gif|svg|webp) category="Images" ;;
        pdf|doc|docx|txt|md|csv)   category="Documents" ;;
        zip|tar|gz|tgz|7z|rar)     category="Archives" ;;
        sh|py|js|ts|go|c|cpp|rs)   category="Code" ;;
        *)                         category="Other" ;;
    esac

    dest_dir="$target_dir/$category"
    mkdir -p "$dest_dir"

    # Prevent overwriting existing files by appending a timestamp if needed
    dest_file="$dest_dir/$filename"
    if [[ -e "$dest_file" ]]; then
        dest_file="$dest_dir/$(date +%s)_$filename"
    fi

    mv -- "$filepath" "$dest_file"
    printf "Moved: %-25s -> %s/\n" "$filename" "$category"
    ((moved_count++))
done

echo "Done! Organized $moved_count files inside '$target_dir'."
exit 0
