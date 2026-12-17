#!/usr/bin/env bash
# write_secret FILE DATA — write DATA to FILE with mode 600.
write_secret() {
	local file=$1 data=$2
	# CHANGE CODE BELOW THIS LINE
	umask 077
	printf '%s' "$data" >"$file"
	# CHANGE CODE ABOVE THIS LINE
}
