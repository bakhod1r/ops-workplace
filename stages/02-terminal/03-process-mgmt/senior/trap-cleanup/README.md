# The Cleanup That Cleans Nothing

**Level:** senior
**Topic:** 02-terminal → 03-process-mgmt

## Context

`with_tmpdir` runs a command with a private scratch dir in `$WORKDIR` and must
delete it afterwards, whatever happens. CI disks slowly filled with `tmp.*`
dirs. On one runner `TMPDIR` contained a space.

## Task

Fix the lines between the markers in [with_tmpdir.sh](with_tmpdir.sh) so the dir is
always removed, the command's exit code is kept, and paths with spaces work.

Do **not** change the function signature or the tests.

## Examples

**Example 1:**

```
Input:  command exits 0
Output: dir removed, rc 0
```

**Example 2:**

```
Input:  command exits 3
Output: dir removed, rc 3
```

**Example 3:**

```
Input:  TMPDIR has a space
Output: dir removed
```

## Topics to Master

| # | Topic | What to understand |
|---|-------|--------------------|
| 1 | **Trap string expansion** | Double quotes expand variables when `trap` is *set*, not when it fires. |
| 2 | **Ordering** | Register cleanup only after the resource exists. |
| 3 | **EXIT trap in subshell** | A `( ... )` function body gets its own EXIT trap and does not leak it to the caller. |

## Hint

<details><summary>Show hint</summary>

Create the dir first, then `trap 'rm -rf "$dir"' EXIT` with single outer quotes.

</details>

## Validate

```bash
make verify
```

Solution and explanation: [EDUCATION.md](EDUCATION.md). Try the puzzle yourself first.
