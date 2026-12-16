# Module 01: Shell Fundamentals

Welcome to the first module of **Unix Shell Programming**. Before writing complex automation, you need to understand what a shell actually is, how the operating system executes a script, and how your environment is configured.

---

## 🧠 Core Concepts

### 1. What is a Shell?
A **shell** is a command-line interpreter that sits between you (the user) and the operating system kernel. It reads commands you type—or lines from a script file—and translates them into system calls for the kernel to execute.
* **`sh` (Bourne Shell):** The original Unix shell standard (POSIX compliant).
* **`bash` (Bourne Again Shell):** The most common default shell on Linux servers.
* **`zsh` (Z Shell):** The default interactive shell on modern macOS.

### 2. The Shebang (`#!`)
The very first line of a shell script starts with `#!` (pronounced *shebang* or *hash-bang*), followed by the path to the interpreter that should execute the file.
* `#!/bin/bash` — Hardcodes the path to Bash (fails on systems where Bash is in `/usr/local/bin/bash`, like FreeBSD or macOS Homebrew).
* `#!/usr/bin/env bash` — **Best Practice.** Asks the system's `$PATH` to locate `bash` dynamically, making your script portable across Linux and macOS.

### 3. File Permissions (`chmod`)
By default, newly created text files cannot be executed as programs. You must grant **execute (`x`)** permission using `chmod` (change mode):
```bash
chmod +x script.sh   # Adds execute permission for everyone
chmod 755 script.sh  # rwxr-xr-x (Owner can read/write/execute; others can read/execute)
```

### 4. Running a Script (`./` vs `bash`)
* `./script.sh` — Runs the script as a standalone executable using its **shebang** line. Requires `chmod +x`.
* `bash script.sh` — Passes the file directly to `bash`, ignoring the shebang and execute permissions.

### 5. Environment Variables & `$PATH`
* **Environment Variables** are dynamic key-value pairs that affect how processes behave (e.g., `$USER`, `$HOME`, `$SHELL`).
* **`$PATH`** is a colon-separated list of directories where the shell looks for executable commands. When you type `ls`, the shell searches `$PATH` until it finds `/bin/ls`.

---

## 📂 Scripts in This Module
1. **`01-hello-world.sh`** — Anatomy of a clean script, comments, and `echo` vs `printf`.
2. **`02-environment-and-path.sh`** — Inspecting system variables, current shell info, and `$PATH`.

---

## 🎯 Next Steps
Run the scripts in this folder, then test your understanding with **[exercises.md](./exercises.md)**.
