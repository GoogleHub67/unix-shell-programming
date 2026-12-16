# Module 10: File & System Management (`find`, `tar`, `cron`, Processes)

System administration scripts spend most of their time locating files, archiving backups, monitoring CPU/memory/disk usage, managing background processes, and scheduling recurring jobs with `cron`.

---

## 🧠 Core Concepts

### 1. Searching Files with `find`
Unlike `ls`, `find` searches directory trees recursively by name, size, age, or permissions:
```bash
# Find .log files larger than 10MB modified more than 7 days ago
find /var/log -type f -name "*.log" -size +10M -mtime +7
```
* **Safe execution with spaces:** Always pair `find -print0` with `xargs -0` (or use `find ... -exec cmd {} +`).

---

### 2. Archiving & Compression (`tar`)
* **Create compressed archive:** `tar -czf backup.tar.gz /path/to/dir` (`c`=create, `z`=gzip, `f`=file)
* **List contents without extracting:** `tar -tzf backup.tar.gz`
* **Extract archive:** `tar -xzf backup.tar.gz -C /target/dir` (`x`=extract)

---

### 3. Process & Disk Inspection
* **`ps aux` / `pgrep -f name`:** Inspect running processes and find PIDs safely.
* **`kill -TERM <PID>` vs `kill -KILL <PID>` (`-9`):** Always try `-TERM` (`-15`) first so the process can close files cleanly; use `-9` only as a last resort.
* **`df -h` & `du -sh *`:** Check filesystem free space (`df`) and folder sizes (`du`).

---

### 4. Scheduling Tasks with `cron`
Edit your user schedule with `crontab -e`. Format:
```text
┌───────────── minute (0 - 59)
│ ┌───────────── hour (0 - 23)
│ │ ┌───────────── day of month (1 - 31)
│ │ │ ┌───────────── month (1 - 12)
│ │ │ │ ┌───────────── day of week (0 - 6, Sunday=0)
│ │ │ │ │
* * * * * /usr/local/bin/backup.sh >> /var/log/backup.log 2>&1
```

---

## 📂 Scripts in This Module
1. **`01-find-tar-and-system.sh`** — Safe `find` pipelines, creating/verifying `.tar.gz` archives, and checking disk/system snapshots.
2. **`02-processes-and-cron-helpers.sh`** — Preventing overlapping `cron` jobs with PID lock files, monitoring top memory processes, and managing background jobs.

---

## 🎯 Next Steps
Run both scripts in your terminal, then complete **[exercises.md](./exercises.md)**.
