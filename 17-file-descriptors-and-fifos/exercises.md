# Module 17: Practice Exercises

### Exercise 1: Dedicated Audit Log File Descriptor
Open File Descriptor `4` pointing to `debug_fd.log` (`exec 4> debug_fd.log`), write three timestamped messages to `>&4`, and close `4` with `exec 4>&-`.

### Exercise 2: Compare Sorted Lists with Process Substitution
Use `comm -12 <(sort file1.txt) <(sort file2.txt)` to print lines that exist in **both** files without creating intermediate sorted files.
