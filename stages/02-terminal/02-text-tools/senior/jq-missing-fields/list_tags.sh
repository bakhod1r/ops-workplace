#!/usr/bin/env bash
# list_tags FILE — FILE is JSON {"items":[{"tag":...}, ...]}. Print unique tags, sorted.
list_tags() {
	# CHANGE CODE BELOW THIS LINE
	jq '.items[].tag' "$1" | sort -u
	# CHANGE CODE ABOVE THIS LINE
}
