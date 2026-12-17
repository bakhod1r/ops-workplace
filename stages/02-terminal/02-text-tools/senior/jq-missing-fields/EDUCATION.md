# jq output is JSON unless you say otherwise

## Intuition

By default jq prints **JSON values**: a string `v1` comes out as `"v1"`, and a
missing field comes out as `null`. Both are valid JSON, and both are wrong as
shell input.

`-r` prints strings raw. `.tag // empty` swaps `null`/`false`/missing for *no
output at all*, so nothing reaches `sort`. `//` does not treat `""` as
false, so empty strings need their own `select`.

## Approach

1. `-r` for raw strings.
2. `.tag // empty` to drop null/missing.
3. `select(. != "")` to drop empties.
4. `sort -u` for unique and sorted.

## Solution

```bash
#!/usr/bin/env bash
# list_tags FILE — FILE is JSON {"items":[{"tag":...}, ...]}. Print unique tags, sorted.
list_tags() {
	jq -r '.items[] | .tag // empty | select(. != "")' "$1" | sort -u
}
```

## Walkthrough

Items `x` (no tag), `null` and `""` produce no output, and `v3` is printed raw.

## Pitfalls

- `// empty` also drops `false`. Use `select(.tag != null)` when false is meaningful.
- Strings containing newlines break line-based loops. Use `-j` / `@sh` or `--raw-output0` (jq 1.7).
- Pipe into `while IFS= read -r tag`, not `for tag in $(...)`.
