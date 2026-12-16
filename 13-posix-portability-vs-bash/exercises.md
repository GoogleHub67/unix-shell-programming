# Module 13: Practice Exercises

### Exercise 1: Translate Bash to Pure POSIX `sh`
Rewrite the Bash script below so it runs cleanly under `#!/bin/sh` (`dash`) with zero Bashisms:
```bash
#!/usr/bin/env bash
items=("apple" "banana" "cherry")
for (( i=0; i<\${#items[@]}; i++ )); do
    if [[ "\({items[\)i]}" == b* ]]; then
        echo -e "Found B-fruit:\t\({items[\)i]}"
    fi
done
```

### Exercise 2: Syntax Check with `/bin/sh`
Run `sh -n 01-posix-compliant-script.sh` in your terminal to verify syntax parsing without executing the script.
