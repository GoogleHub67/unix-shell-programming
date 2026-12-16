# Module 04: Practice Exercises

Test your decision-making logic with these four tasks.

### Exercise 1: Safe Directory Checker
Write a script that checks if a directory path stored in `target_dir="/tmp/my_app"` exists (`-d`):
* If it exists, print `"Directory already exists."`
* If it does **not** exist (`! -d`), create it with `mkdir -p "$target_dir"` and print `"Created directory."`

### Exercise 2: Number Classifier
Create a variable `num=-12` and write an `if / elif / else` block using `(( ... ))` to print whether `num` is **positive**, **negative**, or **zero**.

### Exercise 3: Interactive `case` Menu
Write a `case` statement that checks a variable `action="restart"` and handles:
* `"start"` -> prints `"Starting service..."`
* `"stop"` -> prints `"Stopping service..."`
* `"restart"` or `"reload"` -> prints `"Reloading service..."`
* Anything else (`*`) -> prints `"Invalid action"` and exits with code `1`.

### Exercise 4: Spot the Bug
Why does this condition evaluate to **true** even when `$empty_var` has nothing inside it?
```bash
empty_var=""
if [ -n \$empty_var ]; then
    echo "This shouldn't print, yet it does!"
fi
```
*(Hint: Expand `$empty_var` mentally without quotes—what command is `[` actually seeing?)*
