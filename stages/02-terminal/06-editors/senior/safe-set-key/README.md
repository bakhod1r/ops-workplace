# sed -i Ate My Config

**Level:** senior
**Topic:** 02-terminal → 06-editors

## Context

Config management calls `set_key app.conf KEY VALUE` to edit `KEY=VALUE` files
non-interactively. It rewrote the wrong key (`log.level` also matched
`logXlevel`), crashed on a path value, and mangled a Windows path.

## Task

Fix the body between the markers in [set_key.sh](set_key.sh). Replace the exact
`KEY=` line (the first `=` separates the key), or append if missing. Treat KEY and VALUE as literal text.

Do **not** change the function signature or the tests.

## Examples

**Example 1:**

```
Input:  key exists
Output: line replaced
```

**Example 2:**

```
Input:  key missing
Output: appended
```

**Example 3:**

```
Input:  VALUE `/var/log/app` or `C:\new`
Output: stored verbatim
```

## Topics to Master

| # | Topic | What to understand |
|---|-------|--------------------|
| 1 | **Regex injection** | `.` in a key matches any char; `/` or `&` in a value breaks `sed s///`. |
| 2 | **`awk -v` escapes** | `-v v='C:\new'` turns `\n` into a newline; `ENVIRON` passes bytes as-is. |
| 3 | **Atomic rewrite** | Write a temp file, then `mv` it over the original. |

## Hint

<details><summary>Show hint</summary>

Pass key and value via environment, compare `substr($0, 1, length(k) + 1) == k "="`.

</details>

## Validate

```bash
make verify
```

Solution and explanation: [EDUCATION.md](EDUCATION.md). Try the puzzle yourself first.
