# "$@" is the only correct forwarder

## Intuition

`$*` and unquoted `$@` both expand to the arguments, then **re-split** the
result on IFS and run pathname expansion. `'a b'` becomes two words, `'*'` turns
into the files in the directory, and `''` disappears.

`"$*"` goes the other way and joins everything into **one** word. Only
`"$@"` expands to exactly one word per original argument.

## Approach

1. Replace `$*` with `"$@"`.
2. Do not add `eval` or string building. Pass the argument array untouched.

## Solution

```bash
#!/usr/bin/env bash
# run_quiet CMD [ARGS...] — run CMD with stdout discarded; return its status.
run_quiet() {
	"$@" >/dev/null
}
```

## Walkthrough

`run_quiet argc 'a b' c` expands `"$@"` to `argc` `a b` `c`, so the callee sees 2 args.

## Pitfalls

- Same rule for arrays: `"${arr[@]}"`.
- Storing a command in a string (`cmd="ls -l"; $cmd`) has the same bug. Store it in an array.
- `ssh host "$@"` still re-splits on the remote side. Quote with `printf '%q '` there.
