# Module 09: Text Processing (`grep`, `sed`, `awk`, `cut`, `sort`, `uniq`)

Unix excels at processing logs, CSVs, and configuration files through text streams. Mastering the "Big Three" text tools—**`grep`** (search), **`sed`** (stream edit), and **`awk`** (column/data processing)—lets you analyze gigabytes of logs in seconds.

---

## 🧠 Core Concepts

| Tool | Primary Role | Classic Example |
| :--- | :--- | :--- |
| **`grep`** | Filter lines matching a pattern | `grep -iE "error\|fail" app.log` |
| **`sed`** | Find & replace or delete lines in a stream | `sed 's/http:/https:/g' urls.txt` |
| **`awk`** | Extract columns, filter fields, and do math | `awk -F',' '{print $1, $3}' data.csv` |
| **`cut`** | Fast byte/character/delimiter slicing | `cut -d':' -f1 /etc/passwd` |
| **`sort` & `uniq`** | Sort lines and count duplicates | `sort ips.txt \| uniq -c \| sort -nr` |
| **`xargs`** | Convert `stdin` lines into command arguments | `find . -name "*.tmp" \| xargs rm -f` |

---

## 📂 Scripts in This Module
1. **`01-grep-sed-awk.sh`** — Hands-on log parsing, regex filtering, stream substitution, and top-IP pipelines.
2. **`02-csv-and-xargs-pipelines.sh`** — Grouping and summing CSV financial data with `awk`, plus safe batch file processing with `xargs -0`.

---

## 🎯 Next Steps
Run both scripts in your terminal, then complete **[exercises.md](./exercises.md)**.
