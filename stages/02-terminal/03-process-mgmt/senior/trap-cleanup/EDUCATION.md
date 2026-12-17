# When a trap string is evaluated

## Intuition

`trap ARG SIG` stores ARG as a string and `eval`s it when the signal arrives.
With double quotes the shell expands `$dir` **now**. At that moment `dir` is
empty, so the stored command is `rm -rf ` and it deletes nothing.

Even with the order fixed, `"rm -rf $dir"` bakes in an unquoted path. When the
trap runs, the path is word-split, and `/tmp/has space/tmp.X` becomes two
arguments, neither of which exists.

## Approach

1. Create the resource first; bail out if `mktemp` fails.
2. Single-quote the trap so `$dir` is expanded when the trap fires.
3. Quote `"$dir"` inside the trap for word-splitting safety.

## Solution

```bash
#!/usr/bin/env bash
# with_tmpdir CMD [ARGS...] — run CMD with WORKDIR set to a fresh temp dir,
# remove the dir afterwards, and return CMD's exit status.
with_tmpdir() (
	local dir
	dir=$(mktemp -d) || return
	trap 'rm -rf "$dir"' EXIT
	WORKDIR=$dir "$@"
)
```

## Walkthrough

`mktemp -d` returns the path, and the trap stores the literal `rm -rf "$dir"`. When the subshell exits (success or failure), the trap expands `$dir` and removes it. The exit status of the last command survives, because an EXIT trap does not change `$?`.

## Pitfalls

- EXIT covers normal exit and `set -e` aborts. In bash, SIGINT/SIGTERM also run the EXIT trap once the shell is terminated by them, but add `trap 'exit 130' INT` if you want a clean status.
- A `{ }` function body would install the trap in the *caller's* shell and override its traps. The `( )` body isolates it.
- Never `rm -rf "$dir/"*` with a possibly empty `dir`. Use `${dir:?}`.
- `kill -9` runs no traps, so long-lived jobs also need a periodic sweeper (`systemd-tmpfiles`).
