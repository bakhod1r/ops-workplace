# Pidfiles lie; ask the kernel

## Intuition

A pidfile is just text on disk. If the daemon crashes or gets `SIGKILL`ed, or
the host loses power, nobody deletes it. Existence proves only that the daemon
*once* started.

`kill -0 PID` asks the kernel whether that PID exists and whether you may
signal it, without sending anything. Validate the input first: `kill -0 -1`
checks *every process you can signal*, and it succeeds.

## Approach

1. File readable, else down.
2. Read the first line (tolerating a missing final newline).
3. Require digits only.
4. `kill -0`, silencing errors.

## Solution

```bash
#!/usr/bin/env bash
# is_running PIDFILE — return 0 if PIDFILE names a live process.
is_running() {
	local pf=$1 pid
	[[ -r $pf ]] || return 1
	read -r pid <"$pf" || [[ -n $pid ]] || return 1
	[[ $pid =~ ^[0-9]+$ ]] || return 1
	kill -0 "$pid" 2>/dev/null
}
```

## Walkthrough

The dead PID has no process, so `kill -0` fails and the result is down. `-1` fails the digit regex before it ever reaches `kill`.

## Pitfalls

- PID reuse: a new unrelated process can own the old PID. Compare `/proc/$pid/cmdline` or the start time as well.
- `kill -0` fails with EPERM for another user's process that is alive. Check stderr if that matters.
- Modern answer: let systemd supervise (`Restart=on-failure`) and drop the pidfile altogether.
