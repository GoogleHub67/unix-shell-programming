# Module 11: Practice Exercises

### Exercise 1: Fix the Broken Counter
Rewrite the snippet below using **Process Substitution (`< <(...)`)** so that `total_lines` prints the true line count instead of `0`:
```bash
total_lines=0
ls -1 /etc | while IFS= read -r entry; do
    ((total_lines++))
done
echo "Total entries: \$total_lines"
```

### Exercise 2: Parallel Timer Challenge
Write a script that launches **4 `sleep 2` jobs** in the background (`&`), calls `wait`, and prints the total elapsed time using `$SECONDS`. Verify that all 4 jobs finish in ~2 seconds total rather than 8 seconds.

### Exercise 3: Concurrency Limiter
Given a list of 6 items (`item1` through `item6`), use `xargs -P 3` to process them with **at most 3 parallel workers** at any given time.
