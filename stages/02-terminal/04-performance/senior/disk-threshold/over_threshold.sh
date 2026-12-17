#!/usr/bin/env bash
# over_threshold FILE PCT — FILE is `df -P` output. Print each mount point whose
# capacity is >= PCT percent, one per line, in input order.
over_threshold() {
	local file=$1 pct=$2
	# CHANGE CODE BELOW THIS LINE
	awk -v t="$pct" 'NR > 1 && $5 >= t { print $6 }' "$file"
	# CHANGE CODE ABOVE THIS LINE
}
