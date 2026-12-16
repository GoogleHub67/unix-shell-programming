# Module 14: Practice Exercises

### Exercise 1: Harden a Fragile Script
Add `set -euo pipefail`, a `mktemp -d` workspace, and an `EXIT` trap to the script below so it never leaves junk behind or continues after a failed backup:
```bash
#!/usr/bin/env bash
mkdir /tmp/work_export
cp /nonexistent/database.sql /tmp/work_export/
tar -czf backup.tar.gz /tmp/work_export
echo "Backup complete!"
```

### Exercise 2: Trace Execution
Run `bash -x 01-strict-mode-and-traps.sh` in your terminal and observe how Bash prints each expanded command before executing it.
