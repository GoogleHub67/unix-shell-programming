# Module 17: Advanced File Descriptors & Named Pipes (FIFOs)

Beyond standard `0` (`stdin`), `1` (`stdout`), and `2` (`stderr`), Unix lets you open custom file descriptors (`3`–`9`), compare command outputs directly with **Process Substitution (`<(...)`)**, and stream real-time data between independent processes using **Named Pipes (`mkfifo`)**.

---

## 📂 Scripts in This Module
1. **`01-custom-fds-and-fifos.sh`** — Opening custom file descriptors (`exec 3>`), process substitution `diff <(...) <(...)`, and named pipes (`mkfifo`).
2. **`02-fd-duplication-and-coproc.sh`** — Saving/restoring `stdout` (`exec 3>&1`), bidirectional read/write FDs (`exec 4<>`), and Bash co-processes (`coproc`).
3. **`exercises.md`** — Custom FD logging and process substitution tasks.
