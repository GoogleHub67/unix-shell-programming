#!/usr/bin/env bash
# ==============================================================================
# Script Name:  02-parallel-workers-and-wait.sh
# Description:  Runs tasks concurrently using '&', 'wait', PIDs, and 'xargs -P'.
# Usage:        chmod +x 02-parallel-workers-and-wait.sh && ./02-parallel-workers-and-wait.sh
# ==============================================================================

# Simulated slow network/build task
run_task() {
    local task_name="$1"
    local duration="$2"
    local exit_code="${3:-0}"

    echo "[START] $task_name (will take ${duration}s)..."
    sleep "$duration"
    echo "[DONE]  $task_name (exit code: $exit_code)"
    return "$exit_code"
}

# 1. Parallel Execution with Background Jobs (&) & Tracking Exit Codes
echo "=== 1. Parallel Jobs with PID Exit Code Tracking ==="
start_time=$SECONDS

declare -A pids
run_task "Build-Frontend" 2 0 &
pids["Build-Frontend"]=$!

run_task "Build-Backend" 2 0 &
pids["Build-Backend"]=$!

run_task "Run-Linter" 1 1 &
pids["Run-Linter"]=$!

# Wait for each specific PID so we don't lose failed exit codes!
for name in "${!pids[@]}"; do
    pid="${pids[$name]}"
    if wait "$pid"; then
        echo "Result -> $name (PID $pid): SUCCEEDED"
    else
        echo "Result -> $name (PID $pid): FAILED (status $?)"
    fi
done

echo "All 3 tasks finished in $((SECONDS - start_time))s (instead of 5s sequentially)!"

# 2. Throttled Concurrency Pool using 'xargs -P'
echo ""
echo "=== 2. Worker Pool (Max 2 Concurrent Jobs via xargs -P 2) ==="
printf "server-1\nserver-2\nserver-3\nserver-4\n" | \
    xargs -P 2 -I {} bash -c 'echo "Pinging {} on worker PID $$..."; sleep 1'

exit 0
