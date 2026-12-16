# 🐚 Unix Shell Programming: From Zero to Internals

[![ShellCheck Lint](https://github.com/GoogleHub67/unix-shell-programming/actions/workflows/shellcheck.yml/badge.svg)]([https://github.com](https://github.com/GoogleHub67/unix-shell-programming/actions/workflows/shellcheck.yml))

A comprehensive, hands-on curriculum and reference guide covering **100% of Unix/Linux shell programming**—from basic commands and POSIX `sh` portability to REST APIs, parallel workers, file descriptors, and kernel signals.

---

## 🛠️ Prerequisites & Setup

* **Linux / macOS:** Open your built-in Terminal.
* **Windows:** Use [WSL (Windows Subsystem for Linux)](https://microsoft.com/en-us/windows/wsl/install) or Git Bash.

```bash
git clone https://github.com/GoogleHub67/unix-shell-programming.git
cd unix-shell-programming
chmod +x 01-shell-fundamentals/01-hello-world.sh
./01-shell-fundamentals/01-hello-world.sh
```

> **⚡ Need a fast syntax reminder?** Check out the single-page **[CHEATSHEET.md](./CHEATSHEET.md)**.

---

## 📚 Complete 20-Module Curriculum

### Part I: Core Foundations

| Module | Topic | Key Concepts |
| :--- | :--- | :--- |
| **[01](./01-shell-fundamentals)** | **Shell Fundamentals** | Shebang (`#!/usr/bin/env bash`), `chmod`, `$PATH`, environment variables |
| **[02](./02-input-output-redirection)** | **I/O & Redirection** | `stdin`/`stdout`/`stderr`, pipes (`\|`), `>`, `>>`, `2>&1`, `tee`, Heredocs |
| **[03](./03-variables-and-data-types)** | **Variables & Quoting** | Single vs. double quotes, `$(...)`, `$((...))` math, arrays & dictionaries |
| **[04](./04-control-flow)** | **Control Flow** | `if/elif/else`, `[ ]` vs `[[ ]]` vs `(( ))`, `case`, exit codes (`$?`) |
| **[05](./05-loops-and-iteration)** | **Loops & Iteration** | `for`, `while`, `until`, `break`/`continue`, safe `IFS= read -r` |
| **[06](./06-functions-and-modularity)** | **Functions & Modularity** | `local` vs. global scope, `$1`/`$@`, return codes, `source` libraries |

### Part II: Practical Power Tools

| Module | Topic | Key Concepts |
| :--- | :--- | :--- |
| **[07](./07-cli-argument-parsing)** | **CLI Argument Parsing** | `getopts` short flags, manual `--long-flags`, `shift`, `--help` menus |
| **[08](./08-parameter-expansion-and-strings)** | **Parameter Expansion** | Default values (`:-`), slicing, `#`/`%` stripping, `//` replace, indirect `${!var}` |
| **[09](./09-text-processing-power-tools)** | **Text Processing** | Regex, `grep`, `sed`, `awk`, `cut`, `sort`, `uniq`, `xargs` |
| **[10](./10-file-and-system-management)** | **File & System Management** | `find -print0`, `tar`, PID lock files, process monitoring, `cron` |

### Part III: Production Engineering & Capstones

| Module | Topic | Key Concepts |
| :--- | :--- | :--- |
| **[11](./11-subshells-and-concurrency)** | **Subshells & Concurrency** | `(...)` vs `{ ...; }`, fixing pipe traps, `&`, `wait`, `xargs -P` worker pools |
| **[12](./12-networking-curl-and-apis)** | **Networking, `curl` & `jq`** | HTTPS `GET`/`POST`, HTTP status codes, headers, safe JSON parsing |
| **[13](./13-posix-portability-vs-bash)** | **POSIX `sh` Portability** | Avoiding Bashisms so scripts run on Alpine Linux, `dash`, and BSD |
| **[14](./14-debugging-and-best-practices)** | **Defensive Scripting** | `set -euo pipefail`, `trap` cleanup, `bash -x`, `ShellCheck`, `--` safety |
| **[15](./15-capstone-projects)** | **Capstone Projects** | Automated backup rotation, server health monitor, log analyzer, file sorter |

### Part IV: Deep Internals & Shell Ecosystem

| Module | Topic | Key Concepts |
| :--- | :--- | :--- |
| **[16](./16-shell-expansion-and-ifs)** | **Expansion Order & `$IFS`** | The 7 expansion stages, word splitting, `set -f` glob control |
| **[17](./17-file-descriptors-and-fifos)** | **Custom FDs & FIFOs** | `exec 3>`, process substitution `<(...)`, named pipes (`mkfifo`) |
| **[18](./18-signals-and-process-lifecycle)** | **Signals & Lifecycle** | `SIGINT`, `SIGTERM`, `SIGHUP`, graceful worker shutdowns |
| **[19](./19-terminal-control-and-customization)** | **Terminal Control (`tput`)** | `.bashrc` vs `.bash_profile`, portable colors, inline progress bars |
| **[20](./20-zsh-fish-and-shell-ecosystem)** | **Zsh, Fish & Ecosystem** | Cross-shell differences (0-based vs 1-based arrays, macOS Zsh, Fish) |

---

## 🤝 Contributing & License

Contributions, bug fixes, and additional practical examples are always welcome! Feel free to open an issue or submit a pull request.

Licensed under the **[MIT License](./LICENSE)**.
