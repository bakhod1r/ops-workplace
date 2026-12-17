#!/usr/bin/env bash
# Checks for write_secret.sh. Run: make verify
set -u
cd "$(dirname "$0")" || exit 1
export LC_ALL=C
# shellcheck source=/dev/null
source ./write_secret.sh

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

mode() { ls -l "$1" | cut -c1-10; }
umask 022
write_secret "$tmp/t1" abc
check "mode 600" "$(mode "$tmp/t1")" "-rw-------"
check "content" "$(cat "$tmp/t1")" abc
check "caller umask kept" "$(umask)" 0022

touch "$tmp/t2"; chmod 644 "$tmp/t2"
write_secret "$tmp/t2" xyz
check "existing file tightened" "$(mode "$tmp/t2")" "-rw-------"

if ((fail)); then
	echo "FAIL: some checks failed"
	exit 1
fi
echo "all checks passed"
