# Memory Is Always 0% or 99%

**Level:** senior
**Topic:** 02-terminal → 04-performance

## Context

A dashboard shows memory use from `/proc/meminfo`. On every server it showed
either 0% or 99% used. On-call learned to ignore it, and then a real OOM
happened.

## Task

Fix the calculation between the markers in [mem_used_pct.sh](mem_used_pct.sh). Used% =
`(MemTotal - MemAvailable) * 100 / MemTotal`, as an integer rounded down.

Do **not** change the function signature or the tests.

## Examples

**Example 1:**

```
Input:  Total 1000, Available 250, Free 50
Output: 75
```

**Example 2:**

```
Input:  Total 8000, Available 8000
Output: 0
```

**Example 3:**

```
Input:  Total 3, Available 1
Output: 66
```

## Topics to Master

| # | Topic | What to understand |
|---|-------|--------------------|
| 1 | **MemFree vs MemAvailable** | Page cache is reclaimable. `MemAvailable` counts it as free. |
| 2 | **Integer arithmetic** | `x / y * 100` in bash is 0 whenever x < y. Multiply first. |
| 3 | **Parsing /proc** | Match the key exactly; `MemTotal:` values are in kB. |

## Hint

<details><summary>Show hint</summary>

Pick `MemAvailable`, then `(t - a) * 100 / t`.

</details>

## Validate

```bash
make verify
```

Solution and explanation: [EDUCATION.md](EDUCATION.md). Try the puzzle yourself first.
