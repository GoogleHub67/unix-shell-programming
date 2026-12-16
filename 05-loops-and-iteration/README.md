# Module 05: Loops & Iteration

Loops let you repeat commands across lists of files, server names, numeric ranges, or lines inside a text file. Knowing which loop construct to pick—and how to read files line-by-line safely—prevents classic shell bugs like breaking on filenames with spaces.

---

## 🧠 Core Concepts

### 1. `for` Loops
Used when you know the items or range you want to iterate over:
* **List iteration:** `for server in web-01 web-02 db-01; do ... done`
* **Brace expansion ranges:** `for i in {1..5}; do ... done` or with steps `{0..20..5}`
* **Globbing (files):** `for file in *.log; do ... done` *(Never parse `ls` output in a `for` loop!)*
* **C-style `for` loop:** `for (( i=0; i<5; i++ )); do ... done`

---

### 2. `while` and `until` Loops
* **`while`:** Repeats **as long as** the condition exits with `0` (True).
* **`until`:** Repeats **until** the condition exits with `0` (i.e., while it is False)—great for waiting until a server or file becomes ready.

---

### 3. Reading Files Line-by-Line Safely
Never use `for line in $(cat file.txt)`—that splits on every space, not every newline! Always use the **`IFS= read -r`** idiom:
```bash
while IFS= read -r line; do
    echo "Line: \$line"
done < "input.txt"
```
* `IFS=` prevents leading/trailing whitespace from being trimmed.
* `-r` prevents backslashes (`\`) from being interpreted as escape characters.

---

### 4. Loop Control (`break` & `continue`)
* **`break`:** Immediately exits the entire loop.
* **`continue`:** Skips the rest of the current iteration and jumps to the next one.

---

## 📂 Scripts in This Module
1. **`01-for-loops.sh`** — Iterating over lists, ranges, arrays, globs, and C-style counters.
2. **`02-while-until-and-file-reading.sh`** — `while`, `until`, `break`/`continue`, and safe line-by-line file reading.

---

## 🎯 Next Steps
Run the scripts below in your terminal, then complete **[exercises.md](./exercises.md)**.
