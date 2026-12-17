#!/usr/bin/env bash
# user_shell USER FILE — print USER's login shell from passwd-format FILE; rc 1 if absent.
user_shell() {
	local user=$1 file=$2
	# CHANGE CODE BELOW THIS LINE
	grep "$user" "$file" | cut -d: -f7
	# CHANGE CODE ABOVE THIS LINE
}
