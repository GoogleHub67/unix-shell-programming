# Module 14: Debugging, Security & Defensive Scripting

By default, Bash keeps marching forward even when a command fails or an uninitialized variable expands to empty text—which can lead to disasters like `rm -rf /$UNSET_VAR/*`. Defensive scripting eliminates silent failures and command injection risks.

---

## 🧠 Core Concepts

### 1. The Strict Mode Header (`set -euo pipefail`)
Put this near the top of every production Bash script:
* **`set -e` (`errexit`):** Exit immediately if any command returns a non-zero exit code.
* **`set -u` (`nounset`):** Treat unset variables as an immediate error instead of expanding to `""`.
* **`set -o pipefail`:** Make a pipeline (`cmd1 | cmd2`) fail if **any** command in the chain fails, not just the final one.
* **`IFS=$'\n\t'`:** Prevent accidental word splitting on spaces.

---

### 2. Automatic Cleanup with `trap`
Use `trap` to guarantee temporary files, lock files, or background processes are cleaned up whether the script succeeds, fails, or is interrupted with `Ctrl+C`:
```bash
TMP_DIR=\$(mktemp -d)
cleanup() { rm -rf "\$TMP_DIR"; }
trap cleanup EXIT
```

---

### 3. Debugging Tools
* **`bash -n script.sh`:** Dry-run syntax check without running commands.
* **`bash -x script.sh`:** Execution trace—prints every command after variable expansion prefixed with `+`. (Or wrap a noisy section with `set -x` ... `set +x`).
* **`ShellCheck`:** Industry-standard static analysis linter (`shellcheck script.sh`) that catches quoting bugs, Bashisms, and subtle edge cases.

---

### 4. Security Essentials
* **Never use `eval` on untrusted input** (allows arbitrary code injection).
* **Always pass `--` before user-supplied filenames** (e.g., `rm -- "$filename"`) so a file named `-rf` isn't treated as CLI flags.

---

## 📂 Scripts in This Module
1. **`01-strict-mode-and-traps.sh`** — Production strict mode template with `trap` cleanup and error line reporting (`$LINENO`).
2. **`02-debugging-and-security.sh`** — Selective `set -x` tracing, safe `--` flag termination, and avoiding injection flaws.
3. **`exercises.md`** — Hardening vulnerable scripts.
