# The CNAME Is Not an IP

**Level:** senior
**Topic:** 02-terminal → 05-networking

## Context

A config generator resolves a hostname with `dig +noall +answer` and writes every
answer into an nginx `upstream`. When the host became a CNAME, nginx got
`server lb.cdn.example.;` and refused to start.

## Task

Fix the parse between the markers in [a_records.sh](a_records.sh). Print only the IPv4
addresses of `A` records, unique and in input order.

Do **not** change the function signature or the tests.

## Examples

**Example 1:**

```
Input:  2 A records
Output: both IPs
```

**Example 2:**

```
Input:  CNAME + 2 A
Output: only the IPs
```

**Example 3:**

```
Input:  duplicate A
Output: printed once
```

## Topics to Master

| # | Topic | What to understand |
|---|-------|--------------------|
| 1 | **dig answer columns** | `name TTL class TYPE data`. |
| 2 | **Filtering by type** | `$4 == "A"`, not by column position alone. |
| 3 | **Order-preserving dedup** | `!seen[$5]++` keeps the first occurrence. |

## Hint

<details><summary>Show hint</summary>

`awk '$4 == "A" && !seen[$5]++ { print $5 }'`.

</details>

## Validate

```bash
make verify
```

Solution and explanation: [EDUCATION.md](EDUCATION.md). Try the puzzle yourself first.
