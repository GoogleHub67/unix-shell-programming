# Module 01: Practice Exercises

Complete these short tasks in your terminal to lock in what you learned.

### Exercise 1: Create Your First Executable Script
1. Create a file named `sysinfo.sh`.
2. Add the portable Bash shebang (`#!/usr/bin/env bash`).
3. Print your username (`$USER`), your hostname (`hostname` command), and the current date (`date`).
4. Try running `./sysinfo.sh` *before* changing permissions to observe the `Permission denied` error.
5. Grant execute permissions with `chmod +x sysinfo.sh` and run it again.

### Exercise 2: `echo` vs. `printf`
Write a one-line `printf` command that prints two columns separated by a tab (`\t`):
```text
Name:   [Your Name]
Role:   Shell Scripter
```

### Exercise 3: Understanding `$PATH`
1. Run `which python3` or `command -v bash` in your terminal.
2. Check if `/usr/local/bin` is inside your `$PATH` variable.
3. **Thought Question:** If you create a script named `mytool.sh` inside `~/scripts/`, why can't you just type `mytool.sh` from anywhere in your system yet? *(Hint: How do you add a folder to `$PATH`?)*
