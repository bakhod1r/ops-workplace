# Pipelines run in subshells

## Intuition

In bash every stage of a pipeline runs in its own subshell (unless
`shopt -s lastpipe` is set in a non-interactive shell). The `while` loop in
`cat file | while ...` increments its **own copy** of `n`; when the pipeline
ends that copy is thrown away, and the parent still sees `n=0`.

The second trap: `read` returns non-zero when it hits EOF **before** a newline,
even though it did store the partial line. Files written by `printf`, many
editors and APIs often lack the final `\n`, so the last record silently
disappears.

## Approach

1. Keep the loop in the current shell: feed it with `done <"$file"`.
2. Keep `IFS=` and `-r` so leading spaces and backslashes survive.
3. Accept the unterminated last line with `|| [[ -n $line ]]`.

## Solution

```bash
#!/usr/bin/env bash
# count_errors FILE — print how many lines contain "ERROR".
count_errors() {
	local file=$1 n=0 line
	while IFS= read -r line || [[ -n $line ]]; do
		[[ $line == *ERROR* ]] && n=$((n + 1))
	done <"$file"
	echo "$n"
}
```

## Walkthrough

With the pipe, `n` changes only inside the subshell and `echo "$n"` prints 0. With redirection the loop shares the function's `n`; the extra condition runs the body once more for the dangling line.

## Pitfalls

- `shopt -s lastpipe` also works, but only when job control is off. It is fragile, so don't rely on it.
- Process substitution `done < <(cmd)` is the tool when the input is a command, not a file.
- For plain counting, `grep -c ERROR file` is faster. The loop matters when each line needs logic.
