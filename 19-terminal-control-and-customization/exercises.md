# Module 19: Practice Exercises

### Exercise 1: Build a Reusable `print_status` Helper
Write a function `print_status` that prints `[OK]` in green (`tput setaf 2`) when given `0` as `$1`, and `[ERROR]` in red (`tput setaf 1`) when given any non-zero exit code—making sure to reset terminal colors (`tput sgr0`) afterward.

### Exercise 2: Safe Destructive Action Prompt
Write a script that asks `"Delete all temporary cache files? [y/N]: "` using `read -r -p` and only runs the cleanup step if the user explicitly enters `y` or `Y`.
