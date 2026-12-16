# Module 18: Practice Exercises

### Exercise 1: Test `SIGTERM` vs. `SIGINT`
Run `./01-signal-handling.sh &`, grab its PID, and send `kill -TERM <PID>` from the terminal to verify that `handle_shutdown SIGTERM` runs cleanly.

### Exercise 2: Why `SIGKILL` (`kill -9`) Should Be a Last Resort
Explain why a `trap cleanup EXIT` block **never executes** if a process is terminated with `kill -9`.
