# Module 03: Practice Exercises

Practice variable expansion, safe quoting, and array manipulation with these exercises.

### Exercise 1: Fix the Broken Variables
Identify and fix the **3 syntax/quoting bugs** in the snippet below:
```bash
greeting = "Hello World"
file_name="report final.pdf"
echo 'Message: \$greeting'
ls \$file_name
```

### Exercise 2: Dynamic Backup Filename
Write a 3-line script that:
1. Stores the current username (`$USER`) in a variable called `author`.
2. Uses command substitution `$(...)` to store today's date (`YYYY-MM-DD`) in a variable called `today`.
3. Prints the exact filename format: `backup_<author>_<today>.zip` using `${...}` brace expansion.

### Exercise 3: Array Manipulation
1. Create an indexed array called `languages` containing `"C"`, `"Python"`, `"Bash"`, and `"Go"`.
2. Append `"Rust"` to the array.
3. Print the **total number of elements** in the array.
4. Print **only the last element** using negative indexing (`${languages[-1]}`).

### Exercise 4: Area Calculator
Using `$(( ... ))`, create variables `width=12` and `height=7`, calculate the area of a rectangle, and print:
`A 12x7 rectangle has an area of 84.`
