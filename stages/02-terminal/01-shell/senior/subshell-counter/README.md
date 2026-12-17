# The Counter That Stays Zero

**Level:** senior
**Topic:** 02-terminal → 01-shell

## Context

`count_errors` reads a log and counts lines containing `ERROR`. On a real log
it always prints `0`. When someone "fixes" that, the last line of files
without a trailing newline goes uncounted.

## Task

Fix the loop between the `CHANGE CODE` markers in [count_errors.sh](count_errors.sh)
so the count is correct for every file, including one whose last line has no `\n`.

Do **not** change the function signature or the tests.

## Examples

**Example 1:**

```
Input:  3 lines, 2 contain ERROR
Output: 2
```

**Example 2:**

```
Input:  last line `ERROR x` without newline
Output: counted
```

**Example 3:**

```
Input:  empty file
Output: 0
```

## Topics to Master

| # | Topic | What to understand |
|---|-------|--------------------|
| 1 | **Pipeline subshell** | Each part of `a | b` runs in a subshell; variables set there vanish. |
| 2 | **Redirection vs pipe** | `done < file` keeps the loop in the current shell. |
| 3 | **`read` and EOF** | `read` returns 1 on a final line without `\n`, even though it filled the variable. |

## Hint

<details><summary>Show hint</summary>

Replace `cat file |` with `< "$file"` on `done`, and add `|| [[ -n $line ]]` to the loop condition.

</details>

## Validate

```bash
make verify
```

Solution and explanation: [EDUCATION.md](EDUCATION.md). Try the puzzle yourself first.
