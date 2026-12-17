# local Swallowed the Error

**Level:** senior
**Topic:** 02-terminal → 01-shell

## Context

`get_config` fetches a value with a helper and must fail when the helper
fails. Under `set -e` a deploy happily continued with an empty config, because
the function returned 0.

## Task

Fix the lines between the markers in [get_config.sh](get_config.sh) so a failing
`fetch` makes `get_config` return non-zero and print nothing.

Do **not** change the function signature or the tests.

## Examples

**Example 1:**

```
Input:  fetch ok -> `v1`
Output: prints v1, rc 0
```

**Example 2:**

```
Input:  fetch fails
Output: no output, rc != 0
```

**Example 3:**

```
Input:  under set -e
Output: caller stops
```

## Topics to Master

| # | Topic | What to understand |
|---|-------|--------------------|
| 1 | **`local` status** | `local x=$(cmd)` returns the status of `local` (0), not of `cmd`. |
| 2 | **Split declare/assign** | `local x; x=$(cmd)` keeps `cmd`'s status. |
| 3 | **Same for export/readonly/declare** | All builtins that take assignments mask the status. |

## Hint

<details><summary>Show hint</summary>

`local val` on one line, `val=$(fetch "$1") || return` on the next.

</details>

## Validate

```bash
make verify
```

Solution and explanation: [EDUCATION.md](EDUCATION.md). Try the puzzle yourself first.
