# Module 06: Practice Exercises

Practice writing modular, scope-safe functions with these tasks.

### Exercise 1: Guard Against Scope Leaks
Look at the script below. Why does `count` print `10` instead of `1` after `process_items` runs? Fix the function so `count` outside remains `1`.
```bash
count=1

process_items() {
    count=10
    echo "Processed \$count items inside function."
}

process_items
echo "Main script count: \$count"
```

### Exercise 2: File Backup Helper Function
Write a function called `backup_file` that:
1. Accepts one filename argument (`local target="$1"`).
2. Checks if the file exists (`[[ -f "$target" ]]`). If not, prints an error to `stderr` (`>&2`) and returns exit code `1`.
3. If it exists, copies it to `"${target}.bak"` and returns `0`.

### Exercise 3: String Output Function
Write a function `get_extension` that takes a filename (e.g., `"archive.tar.gz"` or `"notes.md"`) and prints its extension (`gz` or `md`) using `${1##*.}`. Capture its output into a variable `ext=$(get_extension "report.pdf")` and print `File extension is: pdf`.
