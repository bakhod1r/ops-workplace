# The Daemon That Never Restarts

**Level:** senior
**Topic:** 02-terminal → 03-process-mgmt

## Context

A watchdog restarts a daemon when `is_running PIDFILE` fails. After a crash
the pidfile stayed behind, the watchdog believed the daemon was alive, and the
service stayed down for 6 hours.

## Task

Fix the check between the markers in [is_running.sh](is_running.sh). Return 0 only
if the pidfile holds a numeric PID of a live process. Handle missing, empty and garbage files.

Do **not** change the function signature or the tests.

## Examples

**Example 1:**

```
Input:  pidfile with live PID
Output: rc 0
```

**Example 2:**

```
Input:  pidfile with dead PID
Output: rc 1
```

**Example 3:**

```
Input:  empty / `abc` / missing
Output: rc 1
```

## Topics to Master

| # | Topic | What to understand |
|---|-------|--------------------|
| 1 | **`kill -0`** | Sends no signal, only checks that the PID exists and is signalable. |
| 2 | **Stale state** | A file's existence proves nothing about a process. |
| 3 | **Input validation** | `kill -0 ''` or `kill -0 -1` can mean something else entirely. |

## Hint

<details><summary>Show hint</summary>

Read the file, check `[[ $pid =~ ^[0-9]+$ ]]`, then `kill -0 "$pid" 2>/dev/null`.

</details>

## Validate

```bash
make verify
```

Solution and explanation: [EDUCATION.md](EDUCATION.md). Try the puzzle yourself first.
