#!/usr/bin/env bash
# Checks for count_errors.sh. Run: make verify
set -u
cd "$(dirname "$0")" || exit 1
export LC_ALL=C
# shellcheck source=/dev/null
source ./count_errors.sh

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

printf 'INFO a\nERROR b\nERROR c\n' >"$tmp/a.log"
check "counts errors" "$(count_errors "$tmp/a.log")" 2

printf 'ERROR a\nINFO b\nERROR last' >"$tmp/b.log"
check "last line without newline" "$(count_errors "$tmp/b.log")" 2

: >"$tmp/empty.log"
check "empty file" "$(count_errors "$tmp/empty.log")" 0

printf '  ERROR indented\n\\ERROR backslash\n' >"$tmp/c.log"
check "whitespace and backslash kept" "$(count_errors "$tmp/c.log")" 2

if ((fail)); then
	echo "FAIL: some checks failed"
	exit 1
fi
echo "all checks passed"
