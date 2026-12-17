#!/usr/bin/env bash
# top_ips FILE N — print "count ip" for the N most frequent client IPs (field 1).
top_ips() {
	local file=$1 n=$2
	{
		# CHANGE CODE BELOW THIS LINE
		awk '{ print $1 }' "$file" | uniq -c | sort -rn | head -n "$n"
		# CHANGE CODE ABOVE THIS LINE
	} | awk '{ print $1, $2 }'
}
