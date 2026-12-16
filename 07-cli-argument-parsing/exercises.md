# Module 07: Practice Exercises

Practice building professional command-line interfaces with `getopts` and `shift`.

### Exercise 1: Build a Greeting CLI (`getopts`)
Create a script `greet.sh` using `getopts` that supports:
* `-u <username>` (required; if omitted, print an error and exit `1`)
* `-U` (optional boolean flag; if passed, convert the greeting to ALL UPPERCASE using `tr 'a-z' 'A-Z'`)
* `-h` (prints usage instructions and exits `0`)

### Exercise 2: Why `shift $((OPTIND - 1))` Matters
Run `./01-getopts-short-flags.sh -v -n api server1 server2`.
* What are `$1` and `$2` **after** `shift $((OPTIND - 1))` runs?
* What would `$1` have been if you forgot that `shift` line?

### Exercise 3: Add a `--port` Flag
Extend `02-long-flags-parser.sh` so it also accepts both `-p 8080` and `--port=8080`, validates that the port is numeric, and prints `Port: 8080` in the summary.
