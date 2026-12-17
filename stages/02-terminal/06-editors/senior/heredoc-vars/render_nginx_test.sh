#!/usr/bin/env bash
# Checks for render_nginx.sh. Run: make verify
set -u
cd "$(dirname "$0")" || exit 1
export LC_ALL=C
# shellcheck source=/dev/null
source ./render_nginx.sh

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

out=$(host=EVIL remote_addr=EVIL request_uri=EVIL render_nginx 8080)
check "port substituted" "$(grep listen <<<"$out")" "    listen 8080;"
check "log vars literal" "$(grep log_format <<<"$out")" "    log_format edge '\$remote_addr \$host';"
check "return literal" "$(grep return <<<"$out")" '    return 301 https://$host$request_uri;'

if ((fail)); then
	echo "FAIL: some checks failed"
	exit 1
fi
echo "all checks passed"
