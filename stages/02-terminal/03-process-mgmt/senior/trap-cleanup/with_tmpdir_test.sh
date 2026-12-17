#!/usr/bin/env bash
# Checks for with_tmpdir.sh. Run: make verify
set -u
cd "$(dirname "$0")" || exit 1
export LC_ALL=C
# shellcheck source=/dev/null
source ./with_tmpdir.sh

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

rec() { printf '%s' "$WORKDIR" >"$tmp/path"; [[ -d $WORKDIR ]] && echo yes >"$tmp/existed"; }

with_tmpdir rec
check "rc 0 kept" "$?" 0
check "dir existed during run" "$(cat "$tmp/existed" 2>/dev/null)" yes
check "dir removed on success" "$([[ -e $(cat "$tmp/path") ]] && echo exists || echo gone)" gone

fails() { rec; return 3; }
with_tmpdir fails
check "rc 3 kept" "$?" 3
check "dir removed on failure" "$([[ -e $(cat "$tmp/path") ]] && echo exists || echo gone)" gone

mkdir "$tmp/has space"
TMPDIR="$tmp/has space" with_tmpdir rec
check "space in TMPDIR" "$([[ -e $(cat "$tmp/path") ]] && echo exists || echo gone)" gone

if ((fail)); then
	echo "FAIL: some checks failed"
	exit 1
fi
echo "all checks passed"
