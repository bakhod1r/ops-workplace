# uniq needs sorted input; sort needs explicit keys

## Intuition

`uniq -c` is a streaming tool: it compares each line only with the line
before it. `a b a` gives `1 a / 1 b / 1 a`, never `2 a`. Real logs are ordered
by time, not by IP, so counts get split into many small groups.

`sort -rn` then sorts by the leading number. For equal numbers GNU and BSD sort
fall back to comparing the whole line, and `-r` reverses that too. So ties come
out in *descending* IP order. Only explicit keys make the order deterministic.

## Approach

1. Group first: `sort | uniq -c`.
2. Order by count, numeric, descending: `-k1,1nr`.
3. Tie-break on IP ascending: `-k2,2`.
4. Then `head -n "$n"`.

## Solution

```bash
#!/usr/bin/env bash
# top_ips FILE N — print "count ip" for the N most frequent client IPs (field 1).
top_ips() {
	local file=$1 n=$2
	{
		awk '{ print $1 }' "$file" | sort | uniq -c | sort -k1,1nr -k2,2 | head -n "$n"
	} | awk '{ print $1, $2 }'
}
```

## Walkthrough

`sort` puts all `10.0.0.1` lines together, `uniq -c` gives `3 10.0.0.1`, and the keyed sort puts it first. On ties, `1 10.0.0.5` comes before `1 10.0.0.7`.

## Pitfalls

- Set `LC_ALL=C` when you need byte-order sorting. Locale collation changes the order, and `sort` gets faster too.
- `sort -u` is not `uniq -c`: it drops the counts.
- IP order is textual here: `10.0.0.10` sorts before `10.0.0.9`. For numeric IP order use `sort -t. -k1,1n -k2,2n -k3,3n -k4,4n`.
- For huge logs one `awk '{c[$1]++} END{for(k in c) print c[k], k}'` pass avoids the first sort.
