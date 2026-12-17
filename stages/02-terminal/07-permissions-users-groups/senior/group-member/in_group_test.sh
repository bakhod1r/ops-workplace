#!/usr/bin/env bash
# Checks for in_group.sh. Run: make verify
set -u
cd "$(dirname "$0")" || exit 1
export LC_ALL=C
# shellcheck source=/dev/null
source ./in_group.sh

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
alice:x:1001:50::/home/alice:/bin/bash
bob:x:1002:1002::/home/bob:/bin/bash
carol:x:1003:1003::/home/carol:/bin/bash
carolyn:x:1004:1004::/home/carolyn:/bin/bash
EOF
cat >"$tmp/group" <<'EOF'
admins:x:60:bob
admin:x:50:carol
dev:x:70:carolyn,bob
EOF
ig() { in_group "$1" "$2" "$tmp/passwd" "$tmp/group" && echo yes || echo no; }
check "primary gid"        "$(ig alice admin)" yes
check "admins != admin"    "$(ig bob admin)" no
check "listed member"      "$(ig carol admin)" yes
check "substring user"     "$(ig carol dev)" no
check "list member later"  "$(ig bob dev)" yes
check "missing group"      "$(ig bob nope)" no

if ((fail)); then
	echo "FAIL: some checks failed"
	exit 1
fi
echo "all checks passed"
