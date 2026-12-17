# Where Did setuid Go?

**Level:** senior
**Topic:** 02-terminal → 07-permissions-users-groups

## Context

An audit script turns `ls -l` mode strings into octal to diff against a baseline.
It reported `/usr/bin/passwd` as `0655` and `/tmp` as `0776`, so the
special bits vanished and even the execute bits went wrong.

## Task

Fix the execute-column handling between the markers in [to_octal.sh](to_octal.sh)
so setuid, setgid and sticky (`s S t T`) map to the 4-digit octal mode.

Do **not** change the function signature or the tests.

## Examples

**Example 1:**

```
Input:  -rwsr-xr-x
Output: 4755
```

**Example 2:**

```
Input:  drwxrwxrwt
Output: 1777
```

**Example 3:**

```
Input:  -rw-r-Sr--
Output: 2644
```

## Topics to Master

| # | Topic | What to understand |
|---|-------|--------------------|
| 1 | **Special bits** | setuid=4000, setgid=2000, sticky=1000. |
| 2 | **Lower vs upper case** | `s`/`t` means special + x; `S`/`T` means special without x. |
| 3 | **Column position** | The special bit belongs to the triplet: user=setuid, group=setgid, other=sticky. |

## Hint

<details><summary>Show hint</summary>

`case $x in x) ... ;; s|t) +1 and special ;; S|T) special only ;; esac` with special `4 >> i`.

</details>

## Validate

```bash
make verify
```

Solution and explanation: [EDUCATION.md](EDUCATION.md). Try the puzzle yourself first.
