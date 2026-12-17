# The Wrapper That Splits Filenames

**Level:** senior
**Topic:** 02-terminal → 01-shell

## Context

`run_quiet` wraps any command, hides its stdout and returns its status. Every
caller that passed a filename with a space, or an empty argument, got
`No such file` errors.

## Task

Fix the call between the markers in [run_quiet.sh](run_quiet.sh) so every argument
reaches the command exactly as given: spaces, globs and empty strings included.

Do **not** change the function signature or the tests.

## Examples

**Example 1:**

```
Input:  run_quiet touch 'a b'
Output: one file `a b`
```

**Example 2:**

```
Input:  run_quiet cmd ''
Output: argc 1
```

**Example 3:**

```
Input:  run_quiet cmd '*'
Output: literal `*`
```

## Topics to Master

| # | Topic | What to understand |
|---|-------|--------------------|
| 1 | **`$*` vs `$@`** | Only quoted `"$@"` keeps the original argument boundaries. |
| 2 | **Word splitting** | Unquoted expansions are split on IFS and then globbed. |
| 3 | **Empty args** | `$@` unquoted drops empty strings entirely. |

## Hint

<details><summary>Show hint</summary>

`"$@"` — quoted, with `@`.

</details>

## Validate

```bash
make verify
```

Solution and explanation: [EDUCATION.md](EDUCATION.md). Try the puzzle yourself first.
