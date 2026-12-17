#!/usr/bin/env bash
# Checks for over_threshold.sh. Run: make verify
set -u
cd "$(dirname "$0")" || exit 1
export LC_ALL=C
# shellcheck source=/dev/null
source ./over_threshold.sh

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

cat >"$tmp/df.txt" <<'EOF'
Filesystem     1024-blocks      Used Available Capacity Mounted on
/dev/sda1         10000000   9500000    500000      95% /
/dev/sda2           100000      9000     91000       9% /boot
/dev/sdb1         20000000  20000000         0     100% /var
/dev/sdc1          5000000   4000000   1000000      80% /Volumes/Backup Disk
/dev/sdd1          5000000   3950000   1050000      79% /data
EOF
check "numeric compare + spaces" "$(over_threshold "$tmp/df.txt" 80)" $'/\n/var\n/Volumes/Backup Disk'
check "threshold 100" "$(over_threshold "$tmp/df.txt" 100)" "/var"
check "threshold 5" "$(over_threshold "$tmp/df.txt" 5 | wc -l | tr -d ' ')" 5

if ((fail)); then
	echo "FAIL: some checks failed"
	exit 1
fi
echo "all checks passed"
