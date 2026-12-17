# Strings, strnums and awk comparisons

## Intuition

awk compares two values numerically only if **both** look numeric. `$5` is
`95%`, and the `%` makes it a plain string, so `$5 >= t` becomes a
string comparison: `"9%" >= "80"` is true (because `9` > `8`) and
`"100%" >= "80"` is false (because `1` < `8`). The alert is inverted exactly where
it matters.

`$6` is only the first word of the mount point. `df -P` puts the mount last,
and it may contain spaces.

## Approach

1. Copy `$5` and strip `%`.
2. Force numeric context on both sides: `u + 0 >= t + 0`.
3. Rebuild the mount point from `$6` through `$NF`.

## Solution

```bash
#!/usr/bin/env bash
# over_threshold FILE PCT — FILE is `df -P` output. Print each mount point whose
# capacity is >= PCT percent, one per line, in input order.
over_threshold() {
	local file=$1 pct=$2
	awk -v t="$pct" 'NR > 1 {
		u = $5
		sub(/%/, "", u)
		if (u + 0 >= t + 0) {
			m = $6
			for (i = 7; i <= NF; i++) m = m " " $i
			print m
		}
	}' "$file"
}
```

## Walkthrough

`95` >= `80` gives `/`; `9` < `80` is skipped; `100` >= `80` gives `/var`; `80` >= `80` gives the full `/Volumes/Backup Disk`.

## Pitfalls

- Always use `df -P` (POSIX). Without it long device names wrap onto two lines and shift the fields.
- Rebuilding with `" "` squashes repeated spaces. For exact paths use `df --output=pcent,target` (GNU) or `findmnt`.
- Also alert on inodes (`df -i`): a disk can be "full" at 40% usage.
- Prefer percentages of *available* space for reserved-block filesystems like ext4 with 5% root reserve.
