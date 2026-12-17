# HTTP/2 200 Is Not OK

**Level:** senior
**Topic:** 02-terminal → 05-networking

## Context

A deploy smoke test saves `curl -sIL` headers and calls `http_ok`. It passed
while the site returned 500 behind a redirect, and it failed on a healthy
HTTP/2 endpoint.

## Task

Fix the extraction between the markers in [http_ok.sh](http_ok.sh). Succeed only
if the **final** response (after redirects) has a 2xx status. Headers use CRLF.

Do **not** change the function signature or the tests.

## Examples

**Example 1:**

```
Input:  HTTP/1.1 200 OK
Output: ok
```

**Example 2:**

```
Input:  301 then HTTP/2 200
Output: ok
```

**Example 3:**

```
Input:  HTTP/1.1 302 then HTTP/1.1 500
Output: fail
```

## Topics to Master

| # | Topic | What to understand |
|---|-------|--------------------|
| 1 | **CRLF** | HTTP headers end in `\r\n`, so `$2` of `HTTP/2 200\r` is `200\r`. |
| 2 | **Redirect chains** | `curl -L` prints one header block per hop, and the last one counts. |
| 3 | **Status line shapes** | HTTP/2 and HTTP/3 status lines have no reason phrase. |

## Hint

<details><summary>Show hint</summary>

`tr -d '\r' <"$file" | awk '/^HTTP\// { c = $2 } END { print c }'`.

</details>

## Validate

```bash
make verify
```

Solution and explanation: [EDUCATION.md](EDUCATION.md). Try the puzzle yourself first.
