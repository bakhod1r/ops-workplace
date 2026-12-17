#!/usr/bin/env bash
# Checks for run_parallel.sh. Run: make verify
set -u
cd "$(dirname "$0")" || exit 1
export LC_ALL=C
# shellcheck source=/dev/null
source ./run_parallel.sh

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

run_parallel true true
check "all ok" "$?" 0
run_parallel true false true
check "one fails" "$?" 1
run_parallel 'sleep 0.3; exit 3' true
check "slow failure" "$?" 1
run_parallel
check "no jobs" "$?" 0

if ((fail)); then
	echo "FAIL: some checks failed"
	exit 1
fi
echo "all checks passed"
