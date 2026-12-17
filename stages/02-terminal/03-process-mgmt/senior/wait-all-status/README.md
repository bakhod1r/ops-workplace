# Parallel Jobs Always Succeed

**Level:** senior
**Topic:** 02-terminal → 03-process-mgmt

## Context

`run_parallel` starts shell commands in the background and waits for them. The
nightly backup reported success while one of four dumps had failed.

## Task

Fix the waiting logic between the markers in [run_parallel.sh](run_parallel.sh). Wait
for every job and return 1 if **any** job failed, 0 otherwise.

Do **not** change the function signature or the tests.

## Examples

**Example 1:**

```
Input:  true true
Output: rc 0
```

**Example 2:**

```
Input:  true false true
Output: rc 1
```

**Example 3:**

```
Input:  false (slow) true (fast)
Output: rc 1
```

## Topics to Master

| # | Topic | What to understand |
|---|-------|--------------------|
| 1 | **Bare `wait`** | Waits for all children but always returns 0. |
| 2 | **`wait PID`** | Returns that child's exit status. |
| 3 | **`$!`** | The PID of the most recent background job. |

## Hint

<details><summary>Show hint</summary>

Collect `$!` into an array, then `for p in "${pids[@]}"; do wait "$p" || rc=1; done`.

</details>

## Validate

```bash
make verify
```

Solution and explanation: [EDUCATION.md](EDUCATION.md). Try the puzzle yourself first.
