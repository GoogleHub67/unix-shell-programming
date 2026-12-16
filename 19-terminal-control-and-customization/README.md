# Module 19: Interactive Shell Customization & Terminal Control (`tput`)

Shell programming also governs your daily interactive command-line experience—from login startup files (`.bashrc` vs `.bash_profile`), custom prompts (`$PS1`), and interactive confirmation menus to portable terminal colors and progress bars using **`tput`**.

---

## 🧠 Core Concepts

### 1. Startup File Execution Order
* **Interactive Login Shell** (SSH session, `bash -l`): Reads `/etc/profile` -> `~/.bash_profile` (or `~/.profile`), which typically sources `~/.bashrc`.
* **Interactive Non-Login Shell** (opening a new desktop terminal tab): Reads `~/.bashrc` directly.

### 2. Portable Terminal Styling (`tput` vs. Raw ANSI Codes)
Hardcoding raw ANSI escape codes like `\033[0;31m` can break on non-standard terminals or pollute redirected log files. Using **`tput`** queries the system's `terminfo` database for the exact escape sequence supported by the user's terminal—and checking `[[ -t 1 ]]` ensures colors are only emitted when `stdout` is an interactive screen (not piped to a file).

---

## 📂 Scripts in This Module
1. **`01-tput-colors-and-progress.sh`** — Portable terminal colors (`tput setaf`), bold text, terminal dimensions (`tput cols`), and an inline progress bar.
2. **`02-interactive-menus-and-prompts.sh`** — Safe `Yes/No` confirmation prompts, silent password/token input (`read -s`), and built-in `select` menus.
3. **`exercises.md`** — Building colored status badges and interactive prompts.
