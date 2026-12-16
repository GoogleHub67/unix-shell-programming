# Module 07: CLI Argument Parsing (`getopts` & Flags)

Real-world Unix command-line utilities rarely rely on fragile positional arguments like `./deploy.sh prod true 3`. Instead, professional scripts accept clean flags and options like `./deploy.sh -e prod -v --retries 3 --help`.

---

## 🧠 Core Concepts

### 1. Positional Parameters & `shift`
When you invoke `./script.sh alpha beta gamma`:
* `$0` = Script name (`./script.sh`)
* `$1` = `"alpha"`, `$2` = `"beta"`, `$3` = `"gamma"`
* `$#` = Total argument count (`3`)
* **`shift`**: Discards `$1` and shifts all remaining parameters down by one (`$2` becomes `$1`, `$3` becomes `$2`). Essential when manually parsing flags!

---

### 2. Built-in `getopts` (Short Options: `-v`, `-f file.txt`)
`getopts` is built directly into POSIX `sh` and Bash. It automatically handles bundled flags (like `-vf file.txt`) and invalid option reporting.

```bash
while getopts ":hf:v" opt; do
    case "\$opt" in
        h) show_help; exit 0 ;;
        f) file="\$OPTARG" ;;    # ':' after 'f' means it requires an argument in \$OPTARG
        v) verbose=true ;;
        :) echo "Error: -\$OPTARG requires a value." >&2; exit 1 ;;
        \?) echo "Error: Invalid option -\$OPTARG" >&2; exit 1 ;;
    esac
done
shift \$((OPTIND - 1)) # Remove parsed flags so \$1 points to remaining positional args
```

* **Leading colon (`:hf:v`):** Silences `getopts`'s ugly default error messages so you can handle `:` (missing argument) and `?` (unknown flag) cleanly yourself.

---

### 3. Manual `while` Loop (Long Options: `--help`, `--output=file`)
Standard `getopts` does not support `--long-options`. To support GNU-style `--flags`, use a `while [[ $# -gt 0 ]]` loop paired with `case` and `shift`.

---

## 📂 Scripts in This Module
1. **`01-getopts-short-flags.sh`** — Parsing short flags (`-h`, `-v`, `-n <name>`, `-c <count>`) with `getopts` and `OPTIND`.
2. **`02-long-flags-parser.sh`** — Production-grade argument parser supporting `--help`, `--verbose`, `--env prod`, `--env=prod`, and positional files.

---

## 🎯 Next Steps
Test both scripts by passing different flags in your terminal, then complete **[exercises.md](./exercises.md)**.
