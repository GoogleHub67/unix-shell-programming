# Module 15: Capstone Practice Exercises

Take the four production scripts in this module to the next level by adding real-world features:

### Exercise 1: Upgrade the Automated Backup Tool (`01-automated-backup-tool.sh`)
Add a **`-n` (dry-run)** flag using `getopts`:
* When `-n` is passed, print the exact `tar` command and the list of old backups that *would* be deleted, without actually creating or deleting any files on disk.

### Exercise 2: Add JSON Output to the Server Health Monitor (`02-server-health-monitor.sh`)
Add a **`--json`** mode so external monitoring tools (like Prometheus, Datadog, or a webhook) can ingest the health report programmatically, outputting:
```json
{
  "hostname": "web-01",
  "status": "HEALTHY",
  "alert_triggered": false
}
```

### Exercise 3: Extend the Log Error Analyzer (`03-log-error-analyzer.sh`)
Modify the `awk` pipeline so it also calculates the **overall error percentage** (`(total_4xx_5xx / total_requests) * 100`) and prints a summary line at the top:
`Total Requests: 8 | Errors: 4 (50.0%)`

### Exercise 4: Add Undo / Rollback Logging to the File Organizer (`04-bulk-file-organizer.sh`)
Every time a file is moved, append a line `mv "dest_file" "original_path"` into a generated `undo_organize.sh` script inside `$target_dir` so the user can reverse the entire organization with a single command if needed.
