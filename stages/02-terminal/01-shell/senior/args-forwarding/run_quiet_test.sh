#!/usr/bin/env bash
# Checks for run_quiet.sh. Run: make verify
set -u
cd "$(dirname "$0")" || exit 1
export LC_ALL=C
# shellcheck source=/dev/null
source ./run_quiet.sh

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

argc() { printf '%s\n' "$#" >"$tmp/argc"; printf '%s\n' "$@" >"$tmp/argv"; }
cd "$tmp" || exit 1
touch x y

run_quiet argc 'a b' c
check "space kept" "$(cat argc)|$(cat argv)" $'2|a b\nc'

run_quiet argc ''
check "empty arg kept" "$(cat argc)" 1

run_quiet argc '*'
check "no glob" "$(cat argv)" '*'

run_quiet false
check "status kept" "$?" 1

if ((fail)); then
	echo "FAIL: some checks failed"
	exit 1
fi
echo "all checks passed"
