#!/usr/bin/env bash
# Checks for cron_due.sh. Run: make verify
set -u
cd "$(dirname "$0")" || exit 1
export LC_ALL=C
# shellcheck source=/dev/null
source ./cron_due.sh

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

due() { cron_due "$1" "$2" && echo yes || echo no; }
#                  crontab       min hour dom mon dow
check "1st, Wed"    "$(due '0 9 1 * 1'   '0 9 1 5 3')" yes
check "5th, Mon"    "$(due '0 9 1 * 1'   '0 9 5 5 1')" yes
check "5th, Wed"    "$(due '0 9 1 * 1'   '0 9 5 5 3')" no
check "dow only"    "$(due '0 9 * * 1'   '0 9 1 5 3')" no
check "dow only ok" "$(due '0 9 * * 1'   '0 9 8 5 1')" yes
check "dom only"    "$(due '0 9 15 * *'  '0 9 14 5 2')" no
check "*/15"        "$(due '*/15 * * * *' '30 4 2 5 6')" yes
check "*/15 miss"   "$(due '*/15 * * * *' '31 4 2 5 6')" no
check "dom */2"     "$(due '0 0 */2 * *' '0 0 3 5 1')" yes
check "dom */2 miss" "$(due '0 0 */2 * *' '0 0 2 5 1')" no
check "ranges+list" "$(due '0 8-18/2 * * 1-5' '0 14 9 5 4')" yes

if ((fail)); then
	echo "FAIL: some checks failed"
	exit 1
fi
echo "all checks passed"
