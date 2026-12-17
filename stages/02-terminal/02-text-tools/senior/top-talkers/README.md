# Top Talkers That Lie

**Level:** senior
**Topic:** 02-terminal → 02-text-tools

## Context

An on-call runbook uses `top_ips` to find the noisiest clients in an access log.
During an incident it named the wrong IP as #1. The log was not sorted by IP,
and ties came out in random order.

## Task

Fix the pipeline between the markers in [top_ips.sh](top_ips.sh). Output
`count ip`, highest count first, ties broken by IP ascending (byte order).

Do **not** change the function signature or the tests.

## Examples

**Example 1:**

```
Input:  a b a c a b
Output: 3 a / 2 b / 1 c
```

**Example 2:**

```
Input:  b a (tie, N=2)
Output: 1 a / 1 b
```

**Example 3:**

```
Input:  N=1
Output: only the top line
```

## Topics to Master

| # | Topic | What to understand |
|---|-------|--------------------|
| 1 | **`uniq` is adjacent-only** | It collapses only neighbouring duplicates, so input must be sorted first. |
| 2 | **Sort keys** | `-k1,1nr -k2,2` sorts numeric descending on field 1, then by field 2. |
| 3 | **Last-resort compare** | With `-r`, ties fall back to a *reversed* whole-line compare. |

## Hint

<details><summary>Show hint</summary>

`sort | uniq -c | sort -k1,1nr -k2,2`.

</details>

## Validate

```bash
make verify
```

Solution and explanation: [EDUCATION.md](EDUCATION.md). Try the puzzle yourself first.
