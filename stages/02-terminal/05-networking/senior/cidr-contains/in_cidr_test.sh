#!/usr/bin/env bash
# Checks for in_cidr.sh. Run: make verify
set -u
cd "$(dirname "$0")" || exit 1
export LC_ALL=C
# shellcheck source=/dev/null
source ./in_cidr.sh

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

ic() { in_cidr "$1" "$2" && echo yes || echo no; }
check "inside /8"     "$(ic 10.1.2.3 10.0.0.0/8)" yes
check "outside /8"    "$(ic 8.8.8.8 10.0.0.0/8)" no
check "/0 matches"    "$(ic 1.2.3.4 0.0.0.0/0)" yes
check "/32 exact"     "$(ic 192.168.1.10 192.168.1.10/32)" yes
check "/32 other"     "$(ic 192.168.1.11 192.168.1.10/32)" no
check "/20 edge in"   "$(ic 172.16.15.255 172.16.0.0/20)" yes
check "/20 edge out"  "$(ic 172.16.16.0 172.16.0.0/20)" no
check "leading zero"  "$(ic 10.0.0.08 10.0.0.0/24)" yes

if ((fail)); then
	echo "FAIL: some checks failed"
	exit 1
fi
echo "all checks passed"
