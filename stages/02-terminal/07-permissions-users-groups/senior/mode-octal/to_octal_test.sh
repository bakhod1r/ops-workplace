#!/usr/bin/env bash
# Checks for to_octal.sh. Run: make verify
set -u
cd "$(dirname "$0")" || exit 1
export LC_ALL=C
# shellcheck source=/dev/null
source ./to_octal.sh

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

check "plain 755" "$(to_octal -rwxr-xr-x)" 0755
check "plain 640" "$(to_octal -rw-r-----)" 0640
check "setuid" "$(to_octal -rwsr-xr-x)" 4755
check "setgid no x" "$(to_octal -rw-r-Sr--)" 2644
check "sticky dir" "$(to_octal drwxrwxrwt)" 1777
check "sticky no x" "$(to_octal drwxr-xr-T)" 1754
check "all specials" "$(to_octal -rwsrwsrwt)" 7777

if ((fail)); then
	echo "FAIL: some checks failed"
	exit 1
fi
echo "all checks passed"
