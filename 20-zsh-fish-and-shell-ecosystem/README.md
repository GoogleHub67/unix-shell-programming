# Module 20: Zsh, Fish & The Broader Shell Ecosystem

While **Bash** and **POSIX `sh`** dominate Linux servers and CI/CD pipelines, modern developer workstations frequently run **Zsh** (default on macOS since Catalina) or **Fish** (Friendly Interactive Shell). Knowing how they differ prevents cross-platform surprises.

---

## 🧠 Bash vs. Zsh vs. Fish Comparison

| Feature | Bash | Zsh (macOS Default) | Fish |
| :--- | :--- | :--- | :--- |
| **POSIX Compatible?** | Mostly | Mostly (`emulate sh`) | **No** (completely custom syntax) |
| **Array Indexing** | **0-based** (`${arr[0]}`) | **1-based** (`${arr[1]}`) | **1-based** (`$arr[1]`) |
| **Variable Assignment** | `var="value"` | `var="value"` | `set var "value"` |
| **Command Substitution** | `$(cmd)` | `$(cmd)` | `(cmd)` *(no `$` sign!)* |
| **Unquoted Var Splitting** | Splits on `$IFS` | **Does NOT split** by default | **Does NOT split** by default |
| **Best Use Case** | Portable server scripts | Interactive CLI + macOS | Interactive developer terminal |

---

## 📂 Scripts in This Module
1. **`01-cross-shell-compatibility.sh`** — Detecting the active shell interpreter at runtime and writing scripts that avoid Bash vs. Zsh indexing pitfalls.
2. **`02-zsh-and-fish-equivalents.sh`** — Portable positional iteration that works identically in `sh`, Bash, and Zsh, plus a side-by-side Fish shell syntax reference.
3. **`exercises.md`** — Cross-shell portability questions.
