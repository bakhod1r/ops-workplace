# Read DNS answers by record type

## Intuition

`dig +answer` returns the **whole resolution chain**: CNAME hops first, then
the A (or AAAA) records of the final name. Column 5 is "record data", which is
a hostname for CNAME, an IPv6 address for AAAA and an IPv4 address only for A.

Filter on column 4, the type. Resolvers may repeat records across hops, so
dedupe without re-sorting (order can matter for weighted clients).

## Approach

1. Keep rows where `$4 == "A"`.
2. `!seen[$5]++` drops duplicates.
3. Print `$5`.

## Solution

```bash
#!/usr/bin/env bash
# a_records FILE — FILE is `dig +noall +answer` output. Print unique A-record IPs.
a_records() {
	awk '$4 == "A" && !seen[$5]++ { print $5 }' "$1"
}
```

## Walkthrough

The CNAME row is skipped, the IP ending `.7` is printed once, and the AAAA row is skipped.

## Pitfalls

- `dig +short` also mixes CNAME targets with IPs.
- Resolving once at config time freezes the TTL. Nginx `resolver` + variables, or a service mesh, re-resolves.
- `getent ahostsv4` follows `/etc/hosts` and nsswitch, the way the app itself would.
