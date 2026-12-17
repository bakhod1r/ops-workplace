#!/usr/bin/env bash
# Checks for cron_line.sh. Run: make verify
set -u
cd "$(dirname "$0")" || exit 1
export LC_ALL=C
# shellcheck source=/dev/null
source ./cron_line.sh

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

check "single" "$(cron_line '0 3 * * *' 'date +%F')" '0 3 * * * date +\%F'
check "many" "$(cron_line '0 3 * * *' 'tar czf /b/$(date +%F_%H%M).tgz /d')" '0 3 * * * tar czf /b/$(date +\%F_\%H\%M).tgz /d'
check "none" "$(cron_line '@daily' 'echo 100')" '@daily echo 100'
check "already odd" "$(cron_line '* * * * *' 'printf "%s%%"')" '* * * * * printf "\%s\%\%"'

if ((fail)); then
	echo "FAIL: some checks failed"
	exit 1
fi
echo "all checks passed"
