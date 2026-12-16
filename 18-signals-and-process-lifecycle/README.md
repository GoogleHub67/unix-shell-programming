# Module 18: Signals, Traps & Process Lifecycle

The Unix kernel communicates with running processes using **signals** (like pressing `Ctrl+C` or shutting down a server). Catching signals properly ensures your scripts shut down gracefully without corrupting files or leaving orphaned child processes behind.

---

## 🧠 Common Unix Signals

| Signal | Number | Trigger / Meaning | Can Be Caught? |
| :--- | :--- | :--- | :--- |
| `SIGHUP` | `1` | Terminal closed / reload config | Yes |
| `SIGINT` | `2` | User pressed `Ctrl+C` | Yes |
| `SIGQUIT` | `3` | User pressed `Ctrl+\` | Yes |
| `SIGKILL` | `9` | Immediate forced termination (`kill -9`) | **No** (Kernel kills immediately) |
| `SIGTERM` | `15` | Polite termination request (default `kill`) | Yes |

---

## 📂 Scripts in This Module
1. **`01-signal-handling.sh`** — Intercepting `SIGINT` and `SIGTERM` for graceful shutdowns.
2. **`02-child-process-cleanup.sh`** — Preventing orphan/zombie background processes when a parent script exits or receives a kill signal, plus `SIGHUP` config reloading.
3. **`exercises.md`** — Testing `SIGTERM` vs. `SIGKILL` and child process cleanup.
