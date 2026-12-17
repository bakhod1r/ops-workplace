#!/usr/bin/env bash
# mem_used_pct FILE — FILE is /proc/meminfo format. Print integer used percent.
mem_used_pct() {
	local file=$1 t a
	t=$(awk '$1 == "MemTotal:" { print $2 }' "$file")
	# CHANGE CODE BELOW THIS LINE
	a=$(awk '$1 == "MemFree:" { print $2 }' "$file")
	echo $(((t - a) / t * 100))
	# CHANGE CODE ABOVE THIS LINE
}
