# Module 12: Practice Exercises

### Exercise 1: Build a Multi-URL Uptime Monitor
Create an array of 4 URLs (including one broken URL like `https://httpbin.org/status/503`). Loop through them using `curl -sSL -o /dev/null -w "%{http_code}"` and log any URL that does not return `200` to `alerts.log`.

### Exercise 2: Query a Public API with `curl` + `jq`
Fetch `https://github.com/users/torvalds` using `curl -fsSL` and use `jq -r` to print:
* Login name (`.login`)
* Public repo count (`.public_repos`)
* Account creation date (`.created_at`)

### Exercise 3: Safe JSON Builder
Using `jq -n --arg ...`, construct a valid JSON object containing `service="auth-api"`, `status="healthy"`, and `uptime_seconds=9420` (as a number using `--argjson`), and send it via `curl -X POST` to `https://httpbin.org/post`.
