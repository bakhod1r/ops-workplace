# Where Did $remote_addr Go?

**Level:** senior
**Topic:** 02-terminal → 06-editors

## Context

`render_nginx PORT` writes an nginx server block from a heredoc. The deployed
config logged `-` for every client, and `$host` was empty in redirects. The
shell ate nginx's variables.

## Task

Fix the heredoc between the markers in [render_nginx.sh](render_nginx.sh) so `${PORT}`
is substituted by the shell but `$remote_addr`, `$host` and `$request_uri` reach nginx literally.

Do **not** change the function signature or the tests.

## Examples

**Example 1:**

```
Input:  PORT=8080
Output: `listen 8080;`
```

**Example 2:**

```
Input:  log line
Output: contains `$remote_addr`
```

**Example 3:**

```
Input:  return line
Output: `https://$host$request_uri`
```

## Topics to Master

| # | Topic | What to understand |
|---|-------|--------------------|
| 1 | **Heredoc quoting** | `<<EOF` expands, `<<'EOF'` is fully literal. |
| 2 | **Selective escape** | `\$` inside an unquoted heredoc keeps one `$`. |
| 3 | **Alternatives** | `envsubst '${PORT}'` substitutes only the listed variables. |

## Hint

<details><summary>Show hint</summary>

Keep `<<EOF` and write `\$remote_addr`, `\$host`, `\$request_uri`.

</details>

## Validate

```bash
make verify
```

Solution and explanation: [EDUCATION.md](EDUCATION.md). Try the puzzle yourself first.
