# Module 03: Variables, Quoting & Data Types

In Unix shells, **everything is fundamentally stored as a string**—even numbers—unless you explicitly perform arithmetic or declare an array. Because spaces and special characters carry meaning in the shell, mastering **quoting rules** is the single most important habit for bug-free scripting.

---

## 🧠 Core Concepts

### 1. Creating & Referencing Variables
* **No spaces around `=`!** Writing `name = "Alice"` causes the shell to try running a command named `name`. Always write `name="Alice"`.
* **Naming conventions:** Use `UPPERCASE_WITH_UNDERSCORES` for environment variables or constants (`readonly`), and `lowercase_with_underscores` for local script variables.
* **Referencing:** Prefix with `$`, or wrap in curly braces `${variable}` when appending text right next to it (e.g., `${file}_backup.tar.gz`).

---

### 2. Quoting Rules (The Golden Rule of Shell Scripting)
Always double-quote your variables (`"$var"`) unless you specifically want word splitting or wildcard expansion!

| Quote Type | Behavior | Example (`USER="Alice"`) | Output |
| :--- | :--- | :--- | :--- |
| **Unquoted** | Expands variables, splits on spaces, expands wildcards (`*`) | `echo Hello $USER` | `Hello Alice` *(breaks if spaces exist!)* |
| **Double Quotes (`"..."`)** | **Weak quoting:** Preserves spaces, expands `$vars` & `$(commands)` | `echo "Hello $USER"` | `Hello Alice` |
| **Single Quotes (`'...'`)** | **Strong quoting:** Treats every single character literally | `echo 'Hello $USER'` | `Hello $USER` |

---

### 3. Command Substitution & Arithmetic
* **Command Substitution (`$(...)`):** Runs a command and captures its `stdout` into a variable. *(Avoid legacy backticks `` `...` ``—they are hard to nest and read).*
  ```bash
  current_date=\$(date +%Y-%m-%d)
  ```
* **Integer Arithmetic (`$((...))`):** Evaluates whole-number math natively without external tools. *(Note: Bash does not support floating-point decimals natively; use `bc` or `awk` for decimals).*
  ```bash
  total=\$(( 10 + 5 * 2 ))
  ```

---

### 4. Indexed Arrays & Associative Arrays (Dictionaries)
* **Indexed Arrays:** Zero-based lists of values (`arr=("apple" "banana" "cherry")`).
* **Associative Arrays:** Key-value maps (`declare -A`), introduced in Bash 4.0+.

---

## 📂 Scripts in This Module
1. **`01-variables-and-quoting.sh`** — Assignment rules, single vs. double quotes, `readonly`, and command substitution.
2. **`02-arrays-and-arithmetic.sh`** — Integer math, indexed arrays, and associative arrays (key-value dictionaries).

---

## 🎯 Next Steps
Explore the scripts below, run them in your terminal, and test your skills with **[exercises.md](./exercises.md)**.
