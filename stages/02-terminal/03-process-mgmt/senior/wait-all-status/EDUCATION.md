# Collect PIDs, wait individually

## Intuition

`wait` with no arguments blocks until every child exits and then returns
**0**, whatever the children returned. Their statuses are gone.

`wait PID` returns that child's exit status, even if the child exited long ago:
bash remembers the statuses of reaped background jobs.

## Approach

1. Record `$!` after each `&` (done above).
2. Loop over the PIDs, `wait "$p"`.
3. Any non-zero sets `rc=1`, and the loop keeps waiting for the rest.

## Solution

```bash
#!/usr/bin/env bash
# run_parallel CMD... — run each CMD string with `bash -c` in parallel.
# Return 0 only if all succeed.
run_parallel() {
	local c rc=0
	local -a pids=()
	for c in "$@"; do
		bash -c "$c" &
		pids+=("$!")
	done
	local p
	for p in "${pids[@]}"; do
		wait "$p" || rc=1
	done
	return "$rc"
}
```

## Walkthrough

`false` exits 1, `wait` on its PID returns 1, so `rc=1`, and the other PIDs are still waited on.

## Pitfalls

- `wait -n` (bash 4.3+) returns the next finished job's status, which is useful for fail-fast.
- Don't `return` on the first failure: the other jobs become orphans that keep writing.
- Limit concurrency for big lists: `xargs -P 4` or GNU `parallel --halt now,fail=1`.
