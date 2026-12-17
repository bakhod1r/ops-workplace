#!/usr/bin/env bash
# Checks for mem_used_pct.sh. Run: make verify
set -u
cd "$(dirname "$0")" || exit 1
export LC_ALL=C
# shellcheck source=/dev/null
source ./mem_used_pct.sh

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

mk() { printf 'MemTotal:       %s kB\nMemFree:        %s kB\nMemAvailable:   %s kB\nBuffers:        0 kB\n' "$1" "$2" "$3" >"$tmp/mi"; }
mk 1000 50 250
check "uses MemAvailable" "$(mem_used_pct "$tmp/mi")" 75
mk 8000 8000 8000
check "idle" "$(mem_used_pct "$tmp/mi")" 0
mk 3 0 1
check "rounds down" "$(mem_used_pct "$tmp/mi")" 66
mk 16384000 200000 12000000
check "big numbers" "$(mem_used_pct "$tmp/mi")" 26

if ((fail)); then
	echo "FAIL: some checks failed"
	exit 1
fi
echo "all checks passed"
