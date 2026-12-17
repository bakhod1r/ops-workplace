#!/usr/bin/env bash
# Checks for run_locked.sh. Run: make verify
set -u
cd "$(dirname "$0")" || exit 1
export LC_ALL=C
# shellcheck source=/dev/null
source ./run_locked.sh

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

L="$tmp/job.lock"
run_locked "$L" true
check "ok rc" "$?" 0
check "released after ok" "$([[ -e $L ]] && echo held || echo free)" free

run_locked "$L" sh -c 'exit 3'
check "fail rc" "$?" 3
check "released after fail" "$([[ -e $L ]] && echo held || echo free)" free

mkdir "$L"
ran=no
run_locked "$L" eval 'ran=yes'
check "held rc" "$?" 75
check "cmd skipped" "$ran" no
check "foreign lock kept" "$([[ -d $L ]] && echo held || echo free)" held
rmdir "$L"

run_locked "$L" sh -c 'test -d "$1"' _ "$L"
check "lock held during run" "$?" 0

if ((fail)); then
	echo "FAIL: some checks failed"
	exit 1
fi
echo "all checks passed"
