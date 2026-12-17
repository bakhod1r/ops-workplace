# Two Backups at Once, Then None

**Level:** senior
**Topic:** 02-terminal → 08-cron-systemd-timers

## Context

Cron starts `run_locked /var/lock/backup.lock backup.sh` every 5 minutes. Slow runs
overlapped and corrupted the archive. After one failed run, the lock stayed
behind and no backup ran for a week.

## Task

Fix the locking between the markers in [run_locked.sh](run_locked.sh). Acquire the lock
atomically (no check-then-create race), exit `75` if it is held, always release it (even
when CMD fails), and return CMD's status.

Do **not** change the function signature or the tests.

## Examples

**Example 1:**

```
Input:  free lock, cmd ok
Output: rc 0, lock released
```

**Example 2:**

```
Input:  free lock, cmd fails 3
Output: rc 3, lock released
```

**Example 3:**

```
Input:  lock held
Output: rc 75, cmd not run
```

## Topics to Master

| # | Topic | What to understand |
|---|-------|--------------------|
| 1 | **Atomic acquire** | `mkdir` either creates or fails, in one syscall. |
| 2 | **Release on every path** | Use a trap in a subshell, not a line after the command. |
| 3 | **EX_TEMPFAIL 75** | The conventional code for "try again later". |

## Hint

<details><summary>Show hint</summary>

`mkdir "$lock" 2>/dev/null || return 75`, then `( trap 'rmdir "$lock"' EXIT; "$@" )`.

</details>

## Validate

```bash
make verify
```

Solution and explanation: [EDUCATION.md](EDUCATION.md). Try the puzzle yourself first.
