# Module 13: POSIX `sh` Portability vs. Bash

Minimal Linux containers (like Alpine Linux), embedded devices, BSD systems, and Debian/Ubuntu `/bin/sh` (`dash`) do **not** have Bash installed by default. Writing portable POSIX `#!/bin/sh` scripts ensures your automation runs anywhere without crashing on "Bashisms."

---

## 🧠 Bashisms vs. Portable POSIX Equivalents

| Feature | Bash-Only ("Bashism") | Portable POSIX `sh` Alternative |
| :--- | :--- | :--- |
| **Shebang** | `#!/usr/bin/env bash` | `#!/bin/sh` |
| **Test Brackets** | `[[ "$a" == "$b" ]]` | `[ "$a" = "$b" ]` *(single `=`, always quote variables!)* |
| **Regex / Wildcard** | `[[ "$f" == *.log ]]` | `case "$f" in *.log) ... ;; esac` |
| **Arrays** | `arr=("a" "b")` | Positional parameters (`set -- "a" "b"`) or newline strings |
| **Arithmetic** | `(( count++ ))` | `count=$((count + 1))` |
| **C-style Loops** | `for ((i=0; i<5; i++))` | `i=0; while [ "$i" -lt 5 ]; do ... i=$((i + 1)); done` |
| **Functions** | `function my_func { ... }` | `my_func() { ... }` |
| **Sourcing** | `source ./lib.sh` | `. ./lib.sh` |
| **Output** | `echo -e "a\nb"` | `printf "a\nb\n"` |

---

## 📂 Scripts in This Module
1. **`01-posix-compliant-script.sh`** — A 100% POSIX `#!/bin/sh` script demonstrating portable loops, `case` pattern matching, and `set --` positional lists.
2. **`02-detecting-bashisms.sh`** — Common Bashisms that break `/bin/sh` and how to verify scripts with `sh -n` and `shellcheck -s sh`.
3. **`exercises.md`** — Refactoring Bash scripts into pure POSIX `sh`.
