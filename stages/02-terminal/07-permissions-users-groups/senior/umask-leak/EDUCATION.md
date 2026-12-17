# Scope umask, don't leak it

## Intuition

`umask` is an attribute of the shell process. A function runs in the same
process, so `umask 077` inside it stays in force after it returns. Every later
`mkdir`, `>` and `cp` in the caller silently becomes private.

The opposite mistake, `printf > f; chmod 600 f`, creates the file with the default
mode (often 644). Another user can open it in that window and keep the file
descriptor after the `chmod`.

A subshell gives you a scoped umask. The file is born 600, and nothing
leaks. An existing file keeps its old mode (the umask applies only at creation),
so also `chmod` it.

## Approach

1. Run `umask 077` and the write inside `( ... )`.
2. `chmod 600` afterwards to handle a pre-existing file.

## Solution

```bash
#!/usr/bin/env bash
# write_secret FILE DATA — write DATA to FILE with mode 600.
write_secret() {
	local file=$1 data=$2
	(
		umask 077
		printf '%s' "$data" >"$file"
	) && chmod 600 "$file"
}
```

## Walkthrough

In the subshell the umask is 077, so the new file gets 666 & ~077 = 600. When the subshell exits, the caller's umask is still 022.

## Pitfalls

- An attacker could pre-create the path as a symlink. For hostile dirs use `mktemp` in the target dir + `mv`.
- `install -m 600 /dev/stdin file` is another creation-time option.
- systemd services: set `UMask=0077` in the unit rather than in scripts.
