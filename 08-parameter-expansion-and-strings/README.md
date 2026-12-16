# Module 08: Parameter Expansion & String Manipulation

Beginners often spawn slow external processes like `sed`, `awk`, or `cut` just to slice a string or strip a file extension. Bash can perform all of these operations **natively in memory** using `${...}` parameter expansion—making your scripts dramatically faster and cleaner.

---

## 🧠 Quick Reference Cheat Sheet

| Syntax | Action | Example (`f="archive.tar.gz"`) | Result |
| :--- | :--- | :--- | :--- |
| `${#var}` | String length | `${#f}` | `14` |
| `${var:-default}` | Use default if unset or empty | `${PORT:-8080}` | `8080` |
| `${var:=default}` | Assign & use default if unset/empty | `${PORT:=8080}` | `8080` (and sets `PORT`) |
| `${var:?error msg}` | Exit script with error if unset/empty | `${API_KEY:?Missing key!}` | Exits with error |
| `${var:offset:len}` | Substring slicing | `${f:0:7}` | `archive` |
| `${var#pattern}` | Strip **shortest** match from **front** | `${f#*.}` | `tar.gz` |
| `${var##pattern}` | Strip **longest** match from **front** | `${f##*.}` | `gz` |
| `${var%pattern}` | Strip **shortest** match from **back** | `${f%.*}` | `archive.tar` |
| `${var%%pattern}` | Strip **longest** match from **back** | `${f%%.*}` | `archive` |
| `${var/old/new}` | Replace **first** match | `${f/a/A}` | `Archive.tar.gz` |
| `${var//old/new}` | Replace **all** matches | `${f//./_}` | `archive_tar_gz` |
| `${var^^}` / `${var,,}` | Convert to UPPERCASE / lowercase | `${f^^}` | `ARCHIVE.TAR.GZ` |

*(Mnemonic tip: `#` is on the left of `$` on a US keyboard -> strips from the **left/front**; `%` is on the right -> strips from the **right/back**.)*

---

## 📂 Scripts in This Module
1. **`01-parameter-expansion.sh`** — Default values, required variable guards, slicing, prefix/suffix stripping, and case conversion.
2. **`02-advanced-string-tricks.sh`** — Pure Bash URL parsing, indirect variable expansion (`${!var}`), and batch array prefixing/suffixing.

---

## 🎯 Next Steps
Run both scripts in your terminal, then complete **[exercises.md](./exercises.md)**.
