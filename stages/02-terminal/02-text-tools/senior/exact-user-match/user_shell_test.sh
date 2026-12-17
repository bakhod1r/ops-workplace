#!/usr/bin/env bash
# Checks for user_shell.sh. Run: make verify
set -u
cd "$(dirname "$0")" || exit 1
export LC_ALL=C
# shellcheck source=/dev/null
source ./user_shell.sh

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

cat >"$tmp/passwd" <<'EOF'
bobby:x:1001:1001::/home/bobby:/bin/zsh
bob:x:1002:1002::/home/bob:/bin/bash
jbob:x:1003:1003:bob backup:/home/jbob:/bin/sh
axb:x:1004:1004::/home/axb:/bin/fish
a.b:x:1005:1005::/home/a.b:/bin/dash
EOF
check "exact bob" "$(user_shell bob "$tmp/passwd")" /bin/bash
check "dot literal" "$(user_shell a.b "$tmp/passwd")" /bin/dash
user_shell nobody "$tmp/passwd" >/dev/null
check "missing rc" "$?" 1

if ((fail)); then
	echo "FAIL: some checks failed"
	exit 1
fi
echo "all checks passed"
