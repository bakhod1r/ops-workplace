#!/usr/bin/env bash
# http_ok FILE — FILE holds `curl -sIL` output. Return 0 if the final status is 2xx.
http_ok() {
	local file=$1 code
	# CHANGE CODE BELOW THIS LINE
	code=$(awk 'NR == 1 { print $2 }' "$file")
	# CHANGE CODE ABOVE THIS LINE
	[[ $code == 2[0-9][0-9] ]]
}
