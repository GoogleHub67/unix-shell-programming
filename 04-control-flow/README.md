# Module 04: Control Flow & Conditional Logic

Automation scripts need to make decisions—such as checking if a file exists before deleting it, verifying if a backup succeeded, or handling different user inputs. In Unix shells, conditional logic relies entirely on **exit codes**.

---

## 🧠 Core Concepts

### 1. Exit Codes (`$?`)
Every command that finishes running returns an integer exit code between `0` and `255`:
* **`0`** = **True / Success**
* **`1–255`** = **False / Failure** (Non-zero means something went wrong)

You can inspect the exit status of the most recent command using `$?`.

---

### 2. `[ ... ]` vs. `[[ ... ]]` vs. `(( ... ))`
* **`[ ... ]` (POSIX `test`):** Works in all shells (`sh`, `bash`, `zsh`), but is strict—you must quote variables (`[ -z "$var" ]`) and escape `<` or `>`.
* **`[[ ... ]]` (Extended Test):** Built into Bash/Zsh. Safer against word splitting, supports regex matching (`=~`), pattern matching (`== *.log`), and logical `&&` / `||` inside the brackets. **Preferred for Bash scripts.**
* **`(( ... ))` (Arithmetic Evaluation):** Best for pure math comparisons (`(( count > 10 ))`) using familiar `<`, `>`, `<=`, `>=`, `==`, `!=` symbols.

---

### 3. Common Comparison Operators

#### File Tests (Inside `[[ ... ]]`)

| Flag | True if... |
| :--- | :--- |
| `-e "$file"` | File or directory exists |
| `-f "$file"` | Exists and is a regular file |
| `-d "$dir"` | Exists and is a directory |
| `-r` / `-w` / `-x` | File is readable / writable / executable |
| `-s "$file"` | File exists and is **not empty** (size > 0) |

#### String Tests (Inside `[[ ... ]]`)

| Operator | True if... |
| :--- | :--- |
| `-z "$str"` | String is empty (zero length) |
| `-n "$str"` | String is non-empty |
| `"$a" == "$b"` | Strings are equal |
| `"$a" != "$b"` | Strings are not equal |
| `"$a" =~ regex` | String matches an extended regular expression |

#### Integer Comparisons (Inside `[[ ... ]]`)

| Operator | Meaning |
| :--- | :--- |
| `-eq` | Equal to (`==`) |
| `-ne` | Not equal to (`!=`) |
| `-gt` / `-ge` | Greater than (`>`) / Greater than or equal (`>=`) |
| `-lt` / `-le` | Less than (`<`) / Less than or equal (`<=`) |

---

### 4. Short-Circuit Operators (`&&` and `||`)
* **`cmd1 && cmd2`**: Run `cmd2` **only if** `cmd1` succeeds (exits with `0`).
* **`cmd1 || cmd2`**: Run `cmd2` **only if** `cmd1` fails (exits non-zero).

---

## 📂 Scripts in This Module
1. **`01-conditionals-and-tests.sh`** — `if/elif/else`, file/string/numeric checks, regex matching, and short-circuiting.
2. **`02-case-statements.sh`** — Clean multi-branch pattern matching with `case ... esac`.

---

## 🎯 Next Steps
Run the scripts below in your terminal, then complete **[exercises.md](./exercises.md)**.
