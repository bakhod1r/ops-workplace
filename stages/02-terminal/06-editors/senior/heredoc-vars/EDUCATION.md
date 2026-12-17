# Heredocs are double-quoted strings

## Intuition

An unquoted heredoc delimiter (`<<EOF`) behaves like a double-quoted string:
`$var`, `$(cmd)` and backticks are all expanded. nginx, systemd, Makefiles,
awk and PHP all use `$` for their own variables, so the shell replaces them with
empty strings (or worse, with whatever happens to be in the environment).

Quoting the delimiter (`<<'EOF'`) switches *all* expansion off, and then
`${PORT}` would stay literal too. Mixing the two needs escapes.

## Approach

1. Keep `<<EOF` so `${PORT}` expands.
2. Escape each foreign variable: `\$host`.

## Solution

```bash
#!/usr/bin/env bash
# render_nginx PORT — print an nginx server block listening on PORT.
render_nginx() {
	local PORT=$1
	cat <<EOF
server {
    listen ${PORT};
    log_format edge '\$remote_addr \$host';
    return 301 https://\$host\$request_uri;
}
EOF
}
```

## Walkthrough

The shell turns `${PORT}` into 8080 and `\$host` into a literal `$host`, which nginx then resolves per request.

## Pitfalls

- For large templates, prefer `<<'EOF'` plus `envsubst '${PORT}'`, which substitutes only a whitelist.
- Check the rendered file with `nginx -t` before reload, every time.
- `<<-EOF` strips leading *tabs* only, never spaces.
