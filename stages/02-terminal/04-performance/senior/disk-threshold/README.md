# 100% Is Less Than 80%

**Level:** senior
**Topic:** 02-terminal → 04-performance

## Context

A disk alert parses `df -P` and prints mounts at or above a threshold. It paged
for a volume at 9% and stayed silent when `/var` hit 100%. It also cut
`/Volumes/Backup Disk` in half.

## Task

Fix the awk program between the markers in [over_threshold.sh](over_threshold.sh). Print
every mount point (full path, spaces included) whose `Capacity` >= PCT.

Do **not** change the function signature or the tests.

## Examples

**Example 1:**

```
Input:  PCT=80, 95% /
Output: /
```

**Example 2:**

```
Input:  PCT=80, 9% /boot
Output: (nothing)
```

**Example 3:**

```
Input:  PCT=80, 100% /Volumes/Backup Disk
Output: /Volumes/Backup Disk
```

## Topics to Master

| # | Topic | What to understand |
|---|-------|--------------------|
| 1 | **awk comparison rules** | A field like `95%` is a string, so `>=` compares lexically. |
| 2 | **Forcing numbers** | `x + 0` converts, and `sub(/%/, "", x)` strips the suffix first. |
| 3 | **Field splitting** | Mount points can contain spaces, so join fields 6..NF. |

## Hint

<details><summary>Show hint</summary>

`u = $5; sub(/%/, "", u); if (u + 0 >= t + 0)`, then rebuild the mount from `$6` to `$NF`.

</details>

## Validate

```bash
make verify
```

Solution and explanation: [EDUCATION.md](EDUCATION.md). Try the puzzle yourself first.
