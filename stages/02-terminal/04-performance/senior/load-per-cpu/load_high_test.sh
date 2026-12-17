#!/usr/bin/env bash
# Checks for load_high.sh. Run: make verify
set -u
cd "$(dirname "$0")" || exit 1
export LC_ALL=C
# shellcheck source=/dev/null
source ./load_high.sh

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

lh() { echo "$1 0.50 0.40 1/200 999" >"$tmp/la"; load_high "$tmp/la" "$2" "${3:-}" && echo high || echo ok; }
check "7.9 on 4" "$(lh 7.9 4)" high
check "6.0 on 4 equal" "$(lh 6.00 4)" ok
check "1.2 on 1" "$(lh 1.20 1)" ok
check "1.6 on 1" "$(lh 1.60 1)" high
check "custom ratio" "$(lh 3.0 4 0.7)" high

if ((fail)); then
	echo "FAIL: some checks failed"
	exit 1
fi
echo "all checks passed"
