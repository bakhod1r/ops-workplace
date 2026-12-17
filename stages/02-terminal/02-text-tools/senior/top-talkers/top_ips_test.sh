#!/usr/bin/env bash
# Checks for top_ips.sh. Run: make verify
set -u
cd "$(dirname "$0")" || exit 1
export LC_ALL=C
# shellcheck source=/dev/null
source ./top_ips.sh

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

cat >"$tmp/access.log" <<'EOF'
10.0.0.1 - - "GET /"
10.0.0.2 - - "GET /"
10.0.0.1 - - "GET /a"
10.0.0.3 - - "GET /"
10.0.0.1 - - "GET /b"
10.0.0.2 - - "GET /c"
EOF
check "interleaved counts" "$(top_ips "$tmp/access.log" 3)" $'3 10.0.0.1\n2 10.0.0.2\n1 10.0.0.3'
check "limit N" "$(top_ips "$tmp/access.log" 1)" "3 10.0.0.1"

printf '10.0.0.9 x\n10.0.0.5 x\n10.0.0.7 x\n' >"$tmp/tie.log"
check "ties by ip ascending" "$(top_ips "$tmp/tie.log" 2)" $'1 10.0.0.5\n1 10.0.0.7'

if ((fail)); then
	echo "FAIL: some checks failed"
	exit 1
fi
echo "all checks passed"
