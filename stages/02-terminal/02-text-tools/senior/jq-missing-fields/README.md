# null Is a Tag Now

**Level:** senior
**Topic:** 02-terminal → 02-text-tools

## Context

`list_tags` prints unique deployment tags from an API response to feed a
cleanup loop. The loop tried to delete images named `"v1"` (with quotes) and
one called `null`.

## Task

Fix the jq call between the markers in [list_tags.sh](list_tags.sh). Print raw,
unique, sorted tags. Skip items with a missing or `null` tag, and skip empty strings too.

Do **not** change the function signature or the tests.

## Examples

**Example 1:**

```
Input:  [{"tag":"v2"},{"tag":"v1"}]
Output: v1 / v2
```

**Example 2:**

```
Input:  [{"name":"x"}]
Output: (nothing)
```

**Example 3:**

```
Input:  [{"tag":""},{"tag":null}]
Output: (nothing)
```

## Topics to Master

| # | Topic | What to understand |
|---|-------|--------------------|
| 1 | **`-r`** | Raw output, without JSON quoting. |
| 2 | **`//` alternative** | `.a // empty` yields nothing for null/false/missing. |
| 3 | **`select`** | Filter out values that are present but unwanted, like `""`. |

## Hint

<details><summary>Show hint</summary>

`jq -r '.items[] | .tag // empty | select(. != "")'`.

</details>

## Validate

```bash
make verify
```

Solution and explanation: [EDUCATION.md](EDUCATION.md). Try the puzzle yourself first.
