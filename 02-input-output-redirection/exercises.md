# Module 02: Practice Exercises

Test your mastery of Unix streams, pipes, and redirection with these tasks.

### Exercise 1: Silence the Noise
Run the command `find /etc -name "*.conf"` as a normal (non-root) user. You will see lots of `Permission denied` errors mixed in with valid file paths.
* **Task:** Rewrite the command so that **valid file paths** print to your screen, while all **Permission denied errors** are sent to `/dev/null`.

### Exercise 2: Build a Multi-Stage Pipeline
Using `/etc/passwd` (or any text file with colon-separated fields):
1. Read the file.
2. Filter only lines containing `/bin/bash` or `/bin/sh` (`grep`).
3. Sort the matching lines alphabetically (`sort`).
4. Save the result to `shell_users.txt` **while also displaying it on your terminal** (`tee`).

### Exercise 3: Config Generator with `<<EOF`
Write a short script that uses a **Here Document** (`<<EOF`) to create a `welcome.txt` file containing:
* Today's date (`$(date)`)
* Your home directory (`$HOME`)
* A custom welcome message spanning at least 3 lines.

### Exercise 4: Spot the Bug
Why does the following command leave `file.txt` completely empty?
```bash
sort file.txt > file.txt
```
*(Hint: Think about the exact millisecond the shell opens `> file.txt` compared to when `sort` starts reading it!)*
