#!/usr/bin/env bash
# Checks for is_running.sh. Run: make verify
set -u
cd "$(dirname "$0")" || exit 1
export LC_ALL=C
# shellcheck source=/dev/null
source ./is_running.sh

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

st() { is_running "$1" && echo up || echo down; }

sleep 5 &
live=$!
echo "$live" >"$tmp/live.pid"
check "live pid" "$(st "$tmp/live.pid")" up
kill "$live"; wait "$live" 2>/dev/null

sh -c 'exit 0' &
dead=$!
wait "$dead"
echo "$dead" >"$tmp/dead.pid"
check "dead pid" "$(st "$tmp/dead.pid")" down

: >"$tmp/empty.pid"
check "empty file" "$(st "$tmp/empty.pid")" down
echo abc >"$tmp/bad.pid"
check "garbage" "$(st "$tmp/bad.pid")" down
echo -1 >"$tmp/neg.pid"
check "negative pid" "$(st "$tmp/neg.pid")" down
check "missing" "$(st "$tmp/nope.pid")" down

if ((fail)); then
	echo "FAIL: some checks failed"
	exit 1
fi
echo "all checks passed"
