# The Function That Changed My umask

**Level:** senior
**Topic:** 02-terminal → 07-permissions-users-groups

## Context

`write_secret FILE DATA` creates a token file readable only by the owner. It
works, but every file the *caller* creates afterwards is private as well, and
a shared upload dir broke.

## Task

Fix the body between the markers in [write_secret.sh](write_secret.sh). The file must
be created with mode `600` from the start (never world-readable, not even for an instant),
and the caller's umask must be unchanged.

Do **not** change the function signature or the tests.

## Examples

**Example 1:**

```
Input:  write_secret t.txt abc
Output: `-rw-------`, content abc
```

**Example 2:**

```
Input:  caller umask 022 before
Output: 022 after
```

**Example 3:**

```
Input:  existing file
Output: overwritten, still 600
```

## Topics to Master

| # | Topic | What to understand |
|---|-------|--------------------|
| 1 | **umask is process state** | Changing it in a function changes it for the whole shell. |
| 2 | **Create-time mode** | `chmod` after `>` leaves a window where the file is readable. |
| 3 | **Subshell scoping** | `( umask 077; ... )` confines the change. |

## Hint

<details><summary>Show hint</summary>

`( umask 077; printf '%s' "$data" >"$file" )`, plus `chmod 600` for a pre-existing file.

</details>

## Validate

```bash
make verify
```

Solution and explanation: [EDUCATION.md](EDUCATION.md). Try the puzzle yourself first.
