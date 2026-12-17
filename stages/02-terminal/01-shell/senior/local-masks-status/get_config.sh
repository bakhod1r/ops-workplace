#!/usr/bin/env bash
# fetch KEY — helper stub; tests override it.
fetch() { echo "value-of-$1"; }

# get_config KEY — print fetch's value, or fail if fetch fails.
get_config() {
	# CHANGE CODE BELOW THIS LINE
	local val=$(fetch "$1")
	# CHANGE CODE ABOVE THIS LINE
	echo "$val"
}
