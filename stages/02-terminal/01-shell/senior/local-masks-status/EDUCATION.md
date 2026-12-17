# Declaration builtins mask exit codes

## Intuition

`local`, `export`, `declare` and `readonly` are commands. `local val=$(fetch)`
runs `fetch` in a command substitution and then runs `local`. The status
of the whole line is `local`'s own: 0, because declaring a variable
succeeded. `set -e` never sees the failure.

ShellCheck flags this as SC2155.

## Approach

1. Declare first: `local val`.
2. Assign separately: `val=$(fetch "$1")`, a plain assignment whose status is the substitution's.
3. Propagate with `|| return` (returns the last status).

## Solution

```bash
#!/usr/bin/env bash
# fetch KEY — helper stub; tests override it.
fetch() { echo "value-of-$1"; }

# get_config KEY — print fetch's value, or fail if fetch fails.
get_config() {
	local val
	val=$(fetch "$1") || return
	echo "$val"
}
```

## Walkthrough

With `fetch` returning 4, `val=$(fetch db)` has status 4, `|| return` returns 4, and `echo` never runs.

## Pitfalls

- `set -e` is also ignored inside functions called from `if`, `&&` and `||` contexts. Don't rely on it for control flow.
- `$(...)` inherits `set -e` only with `shopt -s inherit_errexit` (bash 4.4+).
- Same trap: `export PATH=$(compute_path)`.
