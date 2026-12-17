# Why % breaks crontab commands

## Intuition

From `crontab(5)`: in the command field, a `%` that is not escaped becomes a
newline, and everything after the first one is sent to the command's stdin.
`date +%F` turns into `date +` with `F` on stdin, and the backup file gets an
empty name.

The shell side: `${v/pat/rep}` replaces the **first** match only, and
`${v//pat/rep}` replaces all of them. In the replacement a literal backslash has to be
written `\\`.

## Approach

1. Use `//` to replace all.
2. Pattern `%`, replacement `\\%` (one literal backslash plus `%`).

## Solution

```bash
#!/usr/bin/env bash
# cron_line SCHEDULE CMD — print a crontab line with every % in CMD escaped.
cron_line() {
	local sched=$1 cmd=$2
	cmd=${cmd//%/\\%}
	printf '%s %s\n' "$sched" "$cmd"
}
```

## Walkthrough

`date +%F_%H%M` has three `%` and all three become `\%`. The old code escaped only the first.

## Pitfalls

- Simplest fix: move the logic into a script and keep the crontab line trivial.
- systemd timers have no `%` rule for `ExecStart` newlines, but `%` *is* a specifier there. Escape it as `%%`.
- cron's `PATH` is minimal (`/usr/bin:/bin`), so use absolute paths.
