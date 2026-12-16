# Module 16: Shell Expansion Order & `$IFS` Internals

Before executing any command line, the shell transforms it through **7 strict expansion stages** in a fixed order. Understanding this pipeline explains why variables don't expand inside `{1..$n}`, why unquoted variables split on spaces, and how `$IFS` (Internal Field Separator) controls parsing.

---

## 🧠 The 7 Stages of Shell Expansion (In Exact Order)
1. **Brace Expansion:** `{a,b,c}` or `{1..5}` *(Happens FIRST—before variables!)*
2. **Tilde Expansion:** `~` -> `/home/user`
3. **Parameter & Variable Expansion:** `$var`, `${var:-default}`
4. **Command Substitution:** `$(cmd)`
5. **Arithmetic Expansion:** `$(( 1 + 2 ))`
6. **Word Splitting:** Splits unquoted results from steps 3–5 using characters in `$IFS` (default: space, tab, newline).
7. **Pathname Expansion (Globbing):** Expands `*`, `?`, `[a-z]` into matching filenames.

---

## 📂 Scripts in This Module
1. **`01-expansion-order-and-ifs.sh`** — The 7 expansion stages, brace expansion traps, custom `$IFS` parsing, and `set -f` glob control.
2. **`02-word-splitting-and-globbing.sh`** — Safe word splitting with `mapfile`/`read -a`, extended globbing (`extglob`), and nullglob behavior.
3. **`exercises.md`** — Debugging expansion order and `$IFS` traps.
