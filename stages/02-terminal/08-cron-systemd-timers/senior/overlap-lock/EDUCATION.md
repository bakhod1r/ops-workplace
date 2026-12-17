# Atomic locks for cron jobs

## Intuition

`[[ -e lock ]] && exit; touch lock` is a race: two runs can both see "no lock"
before either creates it. `mkdir` is atomic. The kernel guarantees exactly
one caller creates the directory, and every other caller gets EEXIST.

The release must run on **every** exit path. `cmd || return` skips the
cleanup, so one failure leaves a permanent lock and every later run is
skipped. A subshell with an EXIT trap releases on success, failure and `set -e`.

## Approach

1. `mkdir` to acquire; on failure return 75.
2. Run CMD in a subshell whose EXIT trap does `rmdir`.
3. The subshell's status is CMD's status.

## Solution

```bash
#!/usr/bin/env bash
# run_locked LOCKDIR CMD [ARGS...] — run CMD unless another run holds LOCKDIR.
run_locked() {
	local lock=$1
	shift
	mkdir "$lock" 2>/dev/null || return 75
	(
		trap 'rmdir "$lock"' EXIT
		"$@"
	)
}
```

## Walkthrough

A failing CMD makes the subshell exit 3, the trap removes the lock dir, and `run_locked` returns 3. The next run finds no lock.

## Pitfalls

- On Linux prefer `flock -n /var/lock/x.lock cmd`. The kernel drops the lock when the process dies, even on `kill -9`.
- `mkdir` locks survive `kill -9`. Store a PID inside and treat the lock as stale if that PID is dead.
- systemd timers never overlap the same service. A unit that is still running is not started again.
