#!/usr/bin/env bash
# Checks for list_tags.sh. Run: make verify
set -u
cd "$(dirname "$0")" || exit 1
export LC_ALL=C
# shellcheck source=/dev/null
source ./list_tags.sh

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

command -v jq >/dev/null || { echo "jq required"; exit 1; }
echo '{"items":[{"tag":"v2"},{"tag":"v1"},{"tag":"v2"}]}' >"$tmp/a.json"
check "raw unique sorted" "$(list_tags "$tmp/a.json")" $'v1\nv2'

echo '{"items":[{"name":"x"},{"tag":null},{"tag":""},{"tag":"v3"}]}' >"$tmp/b.json"
check "skip missing/null/empty" "$(list_tags "$tmp/b.json")" "v3"

echo '{"items":[]}' >"$tmp/c.json"
check "empty list" "$(list_tags "$tmp/c.json")" ""

if ((fail)); then
	echo "FAIL: some checks failed"
	exit 1
fi
echo "all checks passed"
