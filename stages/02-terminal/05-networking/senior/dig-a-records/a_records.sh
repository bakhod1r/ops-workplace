#!/usr/bin/env bash
# a_records FILE — FILE is `dig +noall +answer` output. Print unique A-record IPs.
a_records() {
	# CHANGE CODE BELOW THIS LINE
	awk '{ print $5 }' "$1"
	# CHANGE CODE ABOVE THIS LINE
}
