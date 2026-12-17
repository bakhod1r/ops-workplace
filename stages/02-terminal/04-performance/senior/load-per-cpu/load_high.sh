#!/usr/bin/env bash
# load_high LOADAVG_FILE NCPU [RATIO] — rc 0 if 1-min load per CPU > RATIO (default 1.5).
load_high() {
	local file=$1 ncpu=$2 ratio=${3:-1.5} load
	read -r load _ <"$file"
	# CHANGE CODE BELOW THIS LINE
	((${load%.*} / ncpu > ${ratio%.*}))
	# CHANGE CODE ABOVE THIS LINE
}
