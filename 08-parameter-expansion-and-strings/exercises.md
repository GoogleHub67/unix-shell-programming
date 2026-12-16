# Module 08: Practice Exercises

### Exercise 1: URL Domain Extractor
Given `url="https://example.com"`, use **only parameter expansion** (no `awk` or `cut`) to extract `https://example.com`.
*(Hint: First strip `https://` from the front using `#`, then strip `/*` from the back using `%`.)*

### Exercise 2: Required Environment Variable Guard
Write a one-line parameter expansion check that forces a script to exit with the message `"FATAL: SECRET_TOKEN must be set"` if `$SECRET_TOKEN` is empty or unset.

### Exercise 3: Filename Sanitizer
Given `messy="My Report Final (2026).pdf"`, replace all spaces with underscores (`_`) using `${messy// /_}` and convert the entire string to lowercase (`,,`).
