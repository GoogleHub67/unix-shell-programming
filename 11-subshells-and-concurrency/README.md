# Module 11: Subshells, Job Control & Concurrency

Understanding how Unix spawns child processes is what separates intermediate scripters from senior systems engineers. Running tasks in parallel can turn a 10-minute sequential script into a 15-second powerhouse—provided you avoid classic subshell variable traps.

---

## 🧠 Core Concepts

### 1. Subshells `(...)` vs. Command Grouping `{ ...; }`
* **Subshell `( cmd1; cmd2 )`:** Forks a separate child process. Directory changes (`cd`) or variable updates inside `(...)` **disappear** as soon as the subshell finishes.
* **Command Group `{ cmd1; cmd2; }`:** Runs inside the **current** shell process. Faster (no fork overhead), and variable modifications persist. *(Note: Spaces after `{` and a semicolon `;` before `}` are mandatory!)*

---

### 2. The Classic Pipeline Subshell Trap
Every command in a pipeline (`cmd1 | cmd2`) runs in its own subshell! That means modifying a counter inside a piped `while` loop **loses its value** when the loop ends:
```bash
count=0
cat file.txt | while read -r line; do ((count++)); done
echo "\$count"   # Prints 0! (Because 'while' ran in a subshell)
```
**Fix:** Use input redirection (`done < file.txt`) or Process Substitution (`done < <(cmd)`) instead of piping into `while`.

---

### 3. Background Jobs & Parallelism (`&`, `wait`, `jobs`)
* **`command &`**: Launches `command` asynchronously in the background.
* **`$!`**: Holds the Process ID (PID) of the most recently launched background job.
* **`wait`**: Pauses the script until all background child jobs finish (or `wait "$pid"` for a specific job and its exit status).
* **`xargs -P N`**: Runs up to `N` worker processes in parallel—the easiest way to build a worker pool in Bash.

---

## 📂 Scripts in This Module
1. **`01-subshells-and-scope-traps.sh`** — Subshells `(...)` vs. `{ ...; }`, and fixing the pipeline `while`-loop variable trap.
2. **`02-parallel-workers-and-wait.sh`** — Running concurrent tasks with `&` + `wait`, capturing individual exit codes, and throttling concurrency with `xargs -P`.

---

## 🎯 Next Steps
Run both scripts in your terminal, then complete **[exercises.md](./exercises.md)**.
