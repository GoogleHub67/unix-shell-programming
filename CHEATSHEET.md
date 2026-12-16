# ⚡ Unix Shell Programming Quick-Reference Cheatsheet

A single-page reference covering the most essential syntax, flags, and idioms across all 20 modules.

---

## 1. Script Header & Defensive Strict Mode
```bash
#!/usr/bin/env bash
set -euo pipefail
IFS=\$'\n\t'
```
* **`set -e` (`errexit`):** Exit immediately if any command returns a non-zero exit code.
* **`set -u` (`nounset`):** Treat unset variables as an error instead of expanding to empty text.
* **`set -o pipefail`:** Make a pipeline (`cmd1 | cmd2`) fail if **any** stage fails, not just the last one.

---

## 2. Special Variables

| Variable | Meaning |
| :--- | :--- |
| `$0` | Script filename |
| `$1` .. `$9` | Positional arguments 1 through 9 |
| `$#` | Total number of positional arguments |
| `"$@"` | All arguments as separate quoted words *(always double-quote!)* |
| `"$*"` | All arguments joined into a single string separated by `$IFS` |
| `$?` | Exit status of the last foreground command (`0` = success) |
| `$$` | Process ID (PID) of the current shell |
| `$!` | Process ID (PID) of the most recently backgrounded (`&`) job |

---

## 3. Redirection, Pipes & Streams

| Syntax | Description |
| :--- | :--- |
| `cmd > file` | Overwrite `file` with `stdout` (FD `1`) |
| `cmd >> file` | Append `stdout` to the end of `file` |
| `cmd < file` | Feed `file` into `stdin` (FD `0`) |
| `cmd 2> err.log` | Redirect `stderr` (FD `2`) to `err.log` |
| `cmd > out.log 2>&1` | Redirect both `stdout` and `stderr` to `out.log` |
| `cmd > /dev/null 2>&1` | Silence all output completely |
| `cmd1 \| cmd2` | Pipe `stdout` of `cmd1` directly into `stdin` of `cmd2` |
| `cmd \| tee file.log` | Print to screen AND write to `file.log` (`tee -a` to append) |
| `cmd <<< "$var"` | Pass a string variable to `stdin` (Here String) |
| `diff <(cmd1) <(cmd2)` | Compare command outputs without temp files (Process Substitution) |

---

## 4. Conditionals (`[[ ... ]]` & `(( ... ))`)

### File Tests (`[[ ... ]]`)
* `-e "$f"` — Exists (file or directory)
* `-f "$f"` — Regular file
* `-d "$d"` — Directory
* `-s "$f"` — Exists and is **not empty** (size > 0)
* `-r` / `-w` / `-x` — Readable / Writable / Executable

### String Tests (`[[ ... ]]`)
* `-z "$s"` — String is empty (zero length)
* `-n "$s"` — String is non-empty
* `"$a" == "$b"` — Strings are equal (`!=` for not equal)
* `"$a" =~ ^[0-9]+$` — Matches extended regular expression *(do not quote the regex!)*

### Numeric Comparisons (`(( ... ))` or `[[ ... ]]`)
* **Arithmetic `(( ... ))`:** `==`, `!=`, `<`, `<=`, `>`, `>=`
* **Test Brackets `[[ ... ]]`:** `-eq`, `-ne`, `-lt`, `-le`, `-gt`, `-ge`

---

## 5. Parameter Expansion (`${...}`)

| Expression | Behavior | Result (`f="app.tar.gz"`) |
| :--- | :--- | :--- |
| `${#f}` | String length | `10` |
| `${var:-default}` | Use `default` if `var` is unset or empty | `default` |
| `${var:=default}` | Assign & use `default` if `var` is unset/empty | `default` |
| `${var:?err_msg}` | Exit script with `err_msg` if `var` is unset/empty | Exits with error |
| `${f:0:3}` | Substring slicing (`offset:length`) | `app` |
| `${f#*.}` | Strip **shortest** prefix matching `*.` | `tar.gz` |
| `${f##*.}` | Strip **longest** prefix matching `*.` | `gz` |
| `${f%.*}` | Strip **shortest** suffix matching `.*` | `app.tar` |
| `${f%%.*}` | Strip **longest** suffix matching `.*` | `app` |
| `${f/old/new}` | Replace **first** match | — |
| `${f//./_}` | Replace **all** matches | `app_tar_gz` |
| `${f^^}` / `${f,,}` | Convert to UPPERCASE / lowercase | `APP.TAR.GZ` / `app.tar.gz` |

---

## 6. Loops, Arrays & Traps

```bash
# Safe line-by-line file reading (preserves whitespace & backslashes)
while IFS= read -r line; do
    echo "\$line"
done < "input.txt"

# Safe file globbing (never parse 'ls')
shopt -s nullglob
for file in *.log; do
    echo "\$file"
done

# Indexed array iteration
servers=("web-01" "db-01" "cache-01")
for srv in "\${servers[@]}"; do
    echo "Checking \$srv..."
done

# Guaranteed cleanup on exit, error, or Ctrl+C
TMP_DIR=\$(mktemp -d)
trap 'rm -rf "\$TMP_DIR"' EXIT INT TERM
```

---

## 7. Essential Unix One-Liners

* **Top 10 IP addresses in a log:**
  ```bash
  awk '{print \$1}' access.log | sort | uniq -c | sort -nr | head -n 10
  ```
* **Find & delete `.tmp` files safely (handles spaces in names):**
  ```bash
  find . -type f -name "*.tmp" -print0 | xargs -0 rm -f
  ```
* **Check HTTP status code cleanly:**
  ```bash
  curl -sSL -o /dev/null -w "%{http_code}\n" https://example.com
  ```
* **Parse JSON field safely with `jq`:**
  ```bash
  curl -fsSL https://example.com | jq -r '.version'
  ```
* **Run up to 4 tasks in parallel:**
  ```bash
  printf "%s\n" host1 host2 host3 host4 | xargs -P 4 -I {} ping -c 1 {}
  ```
