#!/usr/bin/env bash
# Checks for set_key.sh. Run: make verify
set -u
cd "$(dirname "$0")" || exit 1
export LC_ALL=C
# shellcheck source=/dev/null
source ./set_key.sh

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

printf 'logXlevel=debug\nlog.level=info\nport=80\n' >"$tmp/app.conf"
set_key "$tmp/app.conf" log.level warn 2>/dev/null
check "exact key only" "$(cat "$tmp/app.conf")" $'logXlevel=debug\nlog.level=warn\nport=80'

set_key "$tmp/app.conf" log_dir /var/log/app 2>/dev/null
check "append missing key" "$(tail -n 1 "$tmp/app.conf")" "log_dir=/var/log/app"

set_key "$tmp/app.conf" log_dir /srv/log 2>/dev/null
check "slash in value" "$(grep '^log_dir=' "$tmp/app.conf")" "log_dir=/srv/log"

set_key "$tmp/app.conf" path 'C:\new&x' 2>/dev/null
check "backslash and & verbatim" "$(grep '^path=' "$tmp/app.conf")" 'path=C:\new&x'

check "no temp file left" "$([[ -e $tmp/app.conf.tmp ]] && echo left || echo clean)" clean

if ((fail)); then
	echo "FAIL: some checks failed"
	exit 1
fi
echo "all checks passed"
