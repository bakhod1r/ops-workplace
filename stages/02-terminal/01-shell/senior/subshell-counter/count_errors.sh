#!/usr/bin/env bash
# count_errors FILE — print how many lines contain "ERROR".
count_errors() {
	local file=$1 n=0 line
	# CHANGE CODE BELOW THIS LINE
	cat "$file" | while IFS= read -r line; do
		[[ $line == *ERROR* ]] && n=$((n + 1))
	done
	# CHANGE CODE ABOVE THIS LINE
	echo "$n"
}
