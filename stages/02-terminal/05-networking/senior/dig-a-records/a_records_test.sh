#!/usr/bin/env bash
# Checks for a_records.sh. Run: make verify
set -u
cd "$(dirname "$0")" || exit 1
export LC_ALL=C
# shellcheck source=/dev/null
source ./a_records.sh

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

cat >"$tmp/plain" <<'EOF'
api.example.com.	60	IN	A	203.0.113.10
api.example.com.	60	IN	A	203.0.113.11
EOF
check "plain A" "$(a_records "$tmp/plain")" $'203.0.113.10\n203.0.113.11'

cat >"$tmp/cname" <<'EOF'
www.example.com.	300	IN	CNAME	lb.cdn.example.
lb.cdn.example.	20	IN	A	198.51.100.7
lb.cdn.example.	20	IN	A	198.51.100.8
lb.cdn.example.	20	IN	A	198.51.100.7
lb.cdn.example.	20	IN	AAAA	2001:db8::1
EOF
check "cname, dup, aaaa skipped" "$(a_records "$tmp/cname")" $'198.51.100.7\n198.51.100.8'

if ((fail)); then
	echo "FAIL: some checks failed"
	exit 1
fi
echo "all checks passed"
