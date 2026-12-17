#!/usr/bin/env bash
# set_key FILE KEY VALUE — set KEY=VALUE in a simple config file, in place.
set_key() {
	local file=$1 key=$2 value=$3
	# CHANGE CODE BELOW THIS LINE
	if grep -q "^$key=" "$file"; then
		sed "s/^$key=.*/$key=$value/" "$file" >"$file.tmp" && mv "$file.tmp" "$file"
	else
		echo "$key=$value" >>"$file"
	fi
	# CHANGE CODE ABOVE THIS LINE
}
