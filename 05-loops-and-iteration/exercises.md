# Module 05: Practice Exercises

Practice writing clean, bug-free loops with these four challenges.

### Exercise 1: Multiplication Table
Use a C-style `for` loop (`for (( i=1; i<=10; i++ ))`) to print the multiplication table for `7`:
```text
7 x 1 = 7
7 x 2 = 14
...
7 x 10 = 70
```

### Exercise 2: Batch File Renamer (Dry Run)
Create a temporary folder with 3 `.txt` files (`note1.txt`, `note2.txt`, `note3.txt`). Write a `for` loop using globbing (`*.txt`) that prints how each file would be renamed with a `.bak` extension (e.g., `Renaming note1.txt -> note1.txt.bak`).

### Exercise 3: Safe Line Counter
Write a `while IFS= read -r line` loop that reads `/etc/passwd` (or any multi-line file) and counts how many lines **do not** start with `#` and are **not** empty. Print the final count at the end.

### Exercise 4: Retry Simulator with `until`
Create a variable `attempt=0` and write an `until` loop that simulates connecting to a service until `attempt` equals `4`. Print `"Attempt #X failed, retrying..."` on each step, and `"Connected!"` once the loop finishes.
