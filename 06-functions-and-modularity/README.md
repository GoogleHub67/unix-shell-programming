# Module 06: Functions & Modularity

As your shell scripts grow beyond 30–50 lines, repeating the same logic becomes messy and error-prone. **Functions** let you break complex automation into small, reusable, testable building blocks—and **`source`** lets you share libraries of functions across multiple scripts.

---

## 🧠 Core Concepts

### 1. Defining & Calling Functions
There are two valid ways to define a function in Bash (the POSIX style without the `function` keyword is preferred for maximum portability):

```bash
# Preferred POSIX-compatible syntax
greet_user() {
    local name="\$1"
    echo "Hello, \$name!"
}

# Call it just like a regular command (NO parentheses!)
greet_user "Alice"
```

---

### 2. Positional Arguments Inside Functions
Inside a function, `$1`, `$2`, etc. refer to the **arguments passed to the function**, not the script's command-line arguments:

| Variable | Meaning |
| :--- | :--- |
| `$1`, `$2`... | 1st argument, 2nd argument passed to the function |
| `$#` | Total number of arguments passed to the function |
| `"$@"` | All arguments as separate quoted strings (**Always quote `"$@"`!**) |
| `"$*"` | All arguments joined into a single string separated by `$IFS` |
| `$FUNCNAME` | Name of the currently executing function (great for logging/debugging) |

---

### 3. Variable Scope (`local` vs. Global)
By default, **every variable in Bash is global**—even if created inside a function! Always use the `local` keyword inside functions so you don't accidentally overwrite variables in the main script.

---

### 4. Returning Data from Functions
Unlike Python or C, `return` in Bash **only accepts an integer exit code (`0–255`)**—it cannot return strings!
* **To return a status (success/failure):** Use `return 0` (success) or `return 1` (failure).
* **To return text or calculated values:** Print (`echo` or `printf`) the result inside the function and capture it with command substitution: `result=$(my_func)`.

---

### 5. Modular Scripts (`source` / `.`)
You can store reusable helper functions (like logging or color formatting) in a separate file (e.g., `utils.sh`) and load them into any script using `source ./utils.sh` (or `. ./utils.sh`).

---

## 📂 Scripts in This Module
1. **`01-functions-and-scope.sh`** — Arguments, `local` vs. global scope, exit codes, and capturing string outputs.
2. **`02-modular-library.sh`** — Creating and sourcing a shared helper library (`lib_logger.sh`).

---

## 🎯 Next Steps
Run the scripts below in your terminal, then complete **[exercises.md](./exercises.md)**.
