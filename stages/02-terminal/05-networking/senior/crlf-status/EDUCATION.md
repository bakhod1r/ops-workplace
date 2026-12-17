# Parsing HTTP headers from the shell

## Intuition

Two independent bugs hide here.

1. **CRLF.** Every header line ends in `\r\n`. `HTTP/1.1 200 OK\r` happens to
   work because the `\r` sticks to `OK`. HTTP/2 prints just `HTTP/2 200\r`, so
   `$2` is `200\r` and `== 2[0-9][0-9]` fails.
2. **Redirects.** `curl -L` prints each hop. Line 1 describes the *first*
   response (`302`), not the page you actually got (`500`).

## Approach

1. Strip `\r` before parsing.
2. Match every status line `^HTTP/`, remember the last `$2`.
3. Test the final code.

## Solution

```bash
#!/usr/bin/env bash
# http_ok FILE — FILE holds `curl -sIL` output. Return 0 if the final status is 2xx.
http_ok() {
	local file=$1 code
	code=$(tr -d '\r' <"$file" | awk '/^HTTP\// { c = $2 } END { print c }')
	[[ $code == 2[0-9][0-9] ]]
}
```

## Walkthrough

For file `d`: the status lines are `302` then `500`. After stripping CR, awk keeps `500`, and the pattern fails as it should.

## Pitfalls

- Simplest in production: `curl -s -o /dev/null -w '%{http_code}' -L URL`.
- `curl -f` makes curl itself exit 22 on >=400. Combine it with `--retry` and `--retry-all-errors`.
- `100 Continue` interim responses also start with `HTTP/`. Taking the last status line handles them.
- `$'\r'` sneaks into variables read from Windows files too. `${var%$'\r'}` strips it.
