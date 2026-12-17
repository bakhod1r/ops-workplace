# Load 7.9 on 4 CPUs Looks Fine

**Level:** senior
**Topic:** 02-terminal → 04-performance

## Context

`load_high` should fire when the 1-minute load average per CPU exceeds a float
ratio (default 1.5). It truncates decimals, so on a 4-core box it stayed quiet
at 7.9 and fired at 1.2 on a 1-core box with ratio 1.5.

## Task

Fix the comparison between the markers in [load_high.sh](load_high.sh). Return 0 when
`load1 / ncpu > ratio`, using real decimal math.

Do **not** change the function signature or the tests.

## Examples

**Example 1:**

```
Input:  load 7.9, 4 cpu, 1.5
Output: high (1.975)
```

**Example 2:**

```
Input:  load 6.0, 4 cpu, 1.5
Output: ok (1.5 not >)
```

**Example 3:**

```
Input:  load 1.2, 1 cpu, 1.5
Output: ok
```

## Topics to Master

| # | Topic | What to understand |
|---|-------|--------------------|
| 1 | **Bash has no floats** | `${x%.*}` truncates, and `((1.5))` is a syntax error. |
| 2 | **Delegate math** | Use awk (or bc) for decimals, and exit with the boolean. |
| 3 | **loadavg format** | `/proc/loadavg`: `1m 5m 15m running/total lastpid`. |

## Hint

<details><summary>Show hint</summary>

`awk -v l="$load" -v n="$ncpu" -v r="$ratio" 'BEGIN { exit !(l / n > r) }'`.

</details>

## Validate

```bash
make verify
```

Solution and explanation: [EDUCATION.md](EDUCATION.md). Try the puzzle yourself first.
