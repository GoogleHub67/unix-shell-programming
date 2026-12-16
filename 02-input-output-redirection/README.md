# Module 02: Input, Output & Redirection

One of Unix's most powerful design philosophies is **"everything is a file"** and **"write programs that work together."** Instead of building giant monolithic tools, Unix lets you connect small commands together by controlling where their input comes from and where their output goes.

---

## 🧠 Core Concepts

### 1. The Three Standard Streams
Every running Unix command automatically opens three communication channels (file descriptors):

| Stream | Abbreviation | File Descriptor | Default Connection |
| :--- | :--- | :--- | :--- |
| **Standard Input** | `stdin` | `0` | Your keyboard |
| **Standard Output** | `stdout` | `1` | Your terminal screen |
| **Standard Error** | `stderr` | `2` | Your terminal screen |

Separating `stdout` (normal data) from `stderr` (error messages) allows you to save clean data to a file while still seeing errors on your screen—or silence errors completely.

---

### 2. Redirection Operators

| Operator | Action | Example |
| :--- | :--- | :--- |
| `>` | **Overwrite** a file with `stdout` | `ls -l > files.txt` |
| `>>` | **Append** `stdout` to the end of a file | `echo "Log entry" >> app.log` |
| `<` | Feed a file into a command's `stdin` | `sort < unsorted.txt` |
| `2>` | Redirect `stderr` (errors) to a file | `find / -name "secret" 2> errors.log` |
| `2>>` | Append `stderr` to a file | `cmd 2>> errors.log` |
| `&>` or `> file 2>&1` | Redirect **both** `stdout` and `stderr` to one file | `cmd &> all_output.log` |
| `/dev/null` | Discard output completely ("the black hole") | `noisy_cmd > /dev/null 2>&1` |

---

### 3. Pipes (`|`) and `tee`
* **Pipe (`|`):** Connects the `stdout` of Command A directly into the `stdin` of Command B without creating temporary files.
  ```bash
  cat /var/log/syslog | grep "ERROR" | wc -l
  ```
* **`tee` (The T-Splitter):** Reads from `stdin` and writes to **both** `stdout` (your screen) and one or more files simultaneously. Use `tee -a` to append.
  ```bash
  ./deploy.sh | tee deploy.log
  ```

---

### 4. Here Documents (`<<EOF`) & Here Strings (`<<<`)
* **Here Document (`<<EOF`):** Feeds multi-line blocks of text directly into a command's `stdin`. Great for generating config files inside scripts.
* **Here String (`<<<`):** Feeds a single string or variable into a command's `stdin` without needing `echo ... |`.
  ```bash
  wc -w <<< "Count how many words are in this string"
  ```

---

## 📂 Scripts in This Module
1. **`01-redirection-streams.sh`** — Separating `stdout` and `stderr`, using `/dev/null`, and safe appending.
2. **`02-pipes-and-heredocs.sh`** — Chaining commands with `|`, splitting streams with `tee`, and writing multi-line files with `<<EOF`.

---

## 🎯 Next Steps
Read through the scripts below, run them in your terminal, and complete **[exercises.md](./exercises.md)**.
