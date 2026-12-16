# Module 09: Practice Exercises

### Exercise 1: Extract Usernames & Shells
Using `/etc/passwd` (where fields are separated by `:`):
1. Use `awk -F':'` to print only the **username (`$1`)** and **login shell (`$7`)** for users whose shell ends in `bash` or `sh`.

### Exercise 2: Delete Comments & Blank Lines with `sed`
Write a `sed` command that removes all lines starting with `#` and all empty lines from a configuration file (`sed -E '/^#|^$/d' config.conf`).

### Exercise 3: Calculate Total Bytes with `awk`
Given a space-separated file where column 4 is file size in bytes, write an `awk` one-liner that sums column 4 across all rows and prints `Total: <sum>` in the `END` block.
