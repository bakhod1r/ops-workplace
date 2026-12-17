#!/usr/bin/env bash
# to_octal MODE — MODE is a 10-char `ls -l` string (e.g. -rwxr-xr-x).
# Print the 4-digit octal mode (e.g. 0755).
to_octal() {
	local m=$1 special=0 out="" i r w x d
	for i in 0 1 2; do
		r=${m:1+i*3:1} w=${m:2+i*3:1} x=${m:3+i*3:1}
		d=0
		[[ $r == r ]] && d=$((d + 4))
		[[ $w == w ]] && d=$((d + 2))
		# CHANGE CODE BELOW THIS LINE
		[[ $x == x ]] && d=$((d + 1))
		# CHANGE CODE ABOVE THIS LINE
		out+=$d
	done
	echo "$special$out"
}
