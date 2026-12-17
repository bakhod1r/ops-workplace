# Floating point in shell scripts

## Intuition

Bash arithmetic is 64-bit integer only. `${load%.*}` chops `7.9` to `7`, and
`7 / 4` is `1`, and so is `${ratio%.*}` (1). So `1 > 1` is false, and every
decimal is quietly lost.

awk uses doubles. Run the comparison in a `BEGIN` block and turn the boolean
into an exit code: `exit !(cond)` gives 0 when true, which is what the shell wants.

## Approach

1. Pass the values with `-v`.
2. Compare in `BEGIN` (no input needed).
3. `exit !(l / n > r)`.

## Solution

```bash
#!/usr/bin/env bash
# load_high LOADAVG_FILE NCPU [RATIO] — rc 0 if 1-min load per CPU > RATIO (default 1.5).
load_high() {
	local file=$1 ncpu=$2 ratio=${3:-1.5} load
	read -r load _ <"$file"
	awk -v l="$load" -v n="$ncpu" -v r="$ratio" 'BEGIN { exit !(l / n > r) }'
}
```

## Walkthrough

7.9/4 = 1.975 > 1.5, so exit 0 and the result is high. 6/4 = 1.5 is not > 1.5, so exit 1 and the result is ok.

## Pitfalls

- Get the CPU count from `nproc` (respects cgroups/affinity), not `grep -c processor /proc/cpuinfo`.
- Linux load counts D-state (I/O wait) tasks too. High load with idle CPU means disk or NFS stalls.
- `[[ 7.9 > 1.5 ]]` compares *strings* and happens to work until `10.0 > 9.0` is false.
