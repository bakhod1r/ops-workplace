# Free memory is wasted memory

## Intuition

Linux fills idle RAM with page cache, so `MemFree` stays near zero on a healthy
box. `MemAvailable` (kernel 3.14+) estimates how much memory can be given to
new allocations **without swapping**. It includes reclaimable cache and slab.

Bash arithmetic is integer only. `(t - a) / t` is 0 whenever `a > 0`, and it only
becomes 1 when `a` is 0, so the result is always 0 or 100. Scale before you
divide.

## Approach

1. Read `MemAvailable:` instead of `MemFree:`.
2. Compute `(t - a) * 100 / t`.

## Solution

```bash
#!/usr/bin/env bash
# mem_used_pct FILE — FILE is /proc/meminfo format. Print integer used percent.
mem_used_pct() {
	local file=$1 t a
	t=$(awk '$1 == "MemTotal:" { print $2 }' "$file")
	a=$(awk '$1 == "MemAvailable:" { print $2 }' "$file")
	echo $(((t - a) * 100 / t))
}
```

## Walkthrough

t=1000, a=250: `750 * 100 / 1000 = 75`. The bug gave `950 / 1000 * 100 = 0`.

## Pitfalls

- `free -m` shows the same thing in its `available` column. Graph that, not `free`.
- Watch `PSI` (`/proc/pressure/memory`) for real memory stress. It beats a percentage.
- Containers: `/proc/meminfo` shows the *host*. Read the cgroup's `memory.current` / `memory.max`.
