#!/usr/bin/env bash
# Checks for normalize.sh. Run: make verify
set -u
cd "$(dirname "$0")" || exit 1
export LC_ALL=C
# shellcheck source=/dev/null
source ./normalize.sh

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

hex() { od -An -c | tr -s ' ' | sed 's/^ //'; }

printf 'error\r\nterror\r\n' >"$tmp/a"
check "crlf, r kept" "$(normalize "$tmp/a" | hex)" "$(printf 'error\nterror\n' | hex)"

printf 'a  \t\nbar' >"$tmp/b"
check "trailing ws + final nl" "$(normalize "$tmp/b" | hex)" "$(printf 'a\nbar\n' | hex)"

printf 'x t\n' >"$tmp/c"
check "letter t kept" "$(normalize "$tmp/c" | hex)" "$(printf 'x t\n' | hex)"

: >"$tmp/d"
check "empty" "$(normalize "$tmp/d" | wc -c | tr -d ' ')" 0

if ((fail)); then
	echo "FAIL: some checks failed"
	exit 1
fi
echo "all checks passed"
