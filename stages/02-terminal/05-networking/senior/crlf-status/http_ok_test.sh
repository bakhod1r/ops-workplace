#!/usr/bin/env bash
# Checks for http_ok.sh. Run: make verify
set -u
cd "$(dirname "$0")" || exit 1
export LC_ALL=C
# shellcheck source=/dev/null
source ./http_ok.sh

fail=0
check() { # name got want
	if [[ $2 == "$3" ]]; then
		echo "ok   $1"
	else
		printf 'FAIL %s\n     got:  %q\n     want: %q\n' "$1" "$2" "$3"
		fail=1
	fi
}
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

res() { http_ok "$1" && echo ok || echo fail; }

printf 'HTTP/1.1 200 OK\r\nContent-Type: text/html\r\n\r\n' >"$tmp/a"
check "http/1.1 200" "$(res "$tmp/a")" ok

printf 'HTTP/2 200\r\ncontent-type: text/html\r\n\r\n' >"$tmp/b"
check "http/2 200 with CR" "$(res "$tmp/b")" ok

printf 'HTTP/1.1 301 Moved\r\nLocation: /x\r\n\r\nHTTP/2 204\r\n\r\n' >"$tmp/c"
check "redirect then 204" "$(res "$tmp/c")" ok

printf 'HTTP/1.1 302 Found\r\nLocation: /y\r\n\r\nHTTP/1.1 500 Internal Server Error\r\n\r\n' >"$tmp/d"
check "redirect then 500" "$(res "$tmp/d")" fail

printf 'HTTP/2 404\r\n\r\n' >"$tmp/e"
check "404" "$(res "$tmp/e")" fail

if ((fail)); then
	echo "FAIL: some checks failed"
	exit 1
fi
echo "all checks passed"
