#!/usr/bin/env bash
# in_group USER GROUP PASSWD GROUPFILE — rc 0 if USER belongs to GROUP.
in_group() {
	local user=$1 group=$2 pw=$3 gr=$4 gid members ugid
	# CHANGE CODE BELOW THIS LINE
	grep "^$group" "$gr" | grep -q "$user"
	# CHANGE CODE ABOVE THIS LINE
}
