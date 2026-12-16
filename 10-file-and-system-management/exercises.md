# Module 10: Practice Exercises

### Exercise 1: Clean Old Log Files Safely
Write a `find` command that searches `/tmp` for files ending in `.log` that were modified more than `30` days ago (`-mtime +30`) and prints them without deleting them yet.

### Exercise 2: Write a `cron` Schedule Expression
Write the 5-field `cron` schedule expression for a script that should run:
1. Every day at **2:30 AM**.
2. Every **15 minutes** during business hours (**9 AM to 5 PM**), **Monday through Friday**.

### Exercise 3: Archive & Verify
Create a directory with 3 files, compress it into `data.tar.gz` using `tar -czf`, and verify the contents without extracting using `tar -tzf`.
