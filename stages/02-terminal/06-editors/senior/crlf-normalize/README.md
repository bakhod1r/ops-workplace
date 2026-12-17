# sed Deleted Every r

**Level:** senior
**Topic:** 02-terminal → 06-editors

## Context

A pre-commit hook normalizes text files: CRLF becomes LF, trailing whitespace is
stripped, and the file ends with exactly one newline. On a Mac it turned
`error` into `eror` and left the `\r` in place.

## Task

Fix the pipeline between the markers in [normalize.sh](normalize.sh). It must behave
the same on BSD (macOS) and GNU tools and print the normalized content to stdout.

Do **not** change the function signature or the tests.

## Examples

**Example 1:**

```
Input:  `error\r\n`
Output: `error\n`
```

**Example 2:**

```
Input:  `a  \t\nb` (no final newline)
Output: `a\nb\n`
```

**Example 3:**

```
Input:  empty file
Output: empty
```

## Topics to Master

| # | Topic | What to understand |
|---|-------|--------------------|
| 1 | **sed escapes** | `\r`, `\t` and `\n` in sed regexes are GNU extensions; BSD reads `\r` as `r`. |
| 2 | **Portable tools** | `tr -d '\r'` and awk regexes behave the same everywhere. |
| 3 | **Final newline** | awk's `print` always terminates each record. |

## Hint

<details><summary>Show hint</summary>

`tr -d '\r' <"$1" | awk '{ sub(/[ \t]+$/, ""); print }'`.

</details>

## Validate

```bash
make verify
```

Solution and explanation: [EDUCATION.md](EDUCATION.md). Try the puzzle yourself first.
