# Module 12: Networking, URLs, HTTPS (`curl`) & JSON (`jq`)

Modern Unix shell scripts frequently act as glue between cloud services, REST APIs, webhooks, and microservices. Using **`curl`** for HTTP/HTTPS traffic and **`jq`** for safe JSON parsing lets you interact with web endpoints without writing a full Python or Node.js app.

---

## 🧠 Core Concepts

### 1. Essential `curl` Flags for Scripting
By default, `curl` prints a progress bar to `stderr` and succeeds (`exit 0`) even when a server returns HTTP `404` or `500`! Always use these flags in scripts:

| Flag | Purpose |
| :--- | :--- |
| `-s` / `--silent` | Hide progress bar and noisy transfer stats |
| `-S` / `--show-error` | Still display real network/DNS/TLS errors when `-s` is active (`-sS`) |
| `-f` / `--fail` | Force `curl` to exit non-zero (`22`) on HTTP `4xx`/`5xx` errors |
| `-L` / `--location` | Automatically follow `301`/`302` HTTP redirects |
| `-X POST` | Specify HTTP method (`GET`, `POST`, `PUT`, `DELETE`) |
| `-H "Header: Val"` | Add custom HTTP headers (e.g., `Authorization: Bearer ...`) |
| `-d '{"key":"val"}'` | Send request body payload |
| `-w "%{http_code}"` | Print the exact HTTP status code (e.g., `200`, `404`) |
| `--connect-timeout 5` | Abort if TCP/TLS handshake takes longer than 5 seconds |

---

### 2. Parsing & Building JSON Safely with `jq`
Never parse JSON with `grep`, `sed`, or `awk`—multiline formatting or escaped quotes will break your script. Always use **`jq`**:
* **Extract a field cleanly (raw string without quotes):** `jq -r '.user.login'`
* **Iterate over a JSON array:** `jq -r '.items[] | "\(.id): \(.name)"'`
* **Safely construct JSON payloads (prevents injection):**
  ```bash
  payload=\$(jq -n --arg msg "Deploy complete" --arg env "prod" '{text: msg, environment: env}')
  ```

---

### 3. Security Best Practices for APIs
* **Never pass API tokens directly on the command line** if other users share the machine (`ps aux` exposes CLI arguments!). Use environment variables or `--config` / `-H @header_file`.
* **URL-encode user input** with `curl --data-urlencode "q=$search_term"` so spaces and `&` symbols don't corrupt query strings.

---

## 📂 Scripts in This Module
1. **`01-http-requests-and-status.sh`** — Checking website health, capturing HTTP status codes + response bodies separately, following redirects, and downloading files.
2. **`02-rest-apis-and-jq.sh`** — Making `GET` & `POST` JSON requests, building safe payloads with `jq -n`, and parsing nested API responses.

---

## 🎯 Next Steps
Run both scripts (requires internet access and `curl`; install `jq` via `apt`/`brew` for script 02), then complete **[exercises.md](./exercises.md)**.
