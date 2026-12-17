#!/usr/bin/env bash
# Checks for get_config.sh. Run: make verify
set -u
cd "$(dirname "$0")" || exit 1
export LC_ALL=C
# shellcheck source=/dev/null
source ./get_config.sh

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

check "ok path" "$(get_config db)" "value-of-db"

fetch() { return 4; }
out=$(get_config db)
rc=$?
check "failure propagates" "$rc" 4
check "no output on failure" "$out" ""

check "set -e stops caller" "$(bash -c 'source ./get_config.sh; fetch() { return 1; }; set -e; x=$(get_config a); echo reached' 2>/dev/null)" ""

if ((fail)); then
	echo "FAIL: some checks failed"
	exit 1
fi
echo "all checks passed"
