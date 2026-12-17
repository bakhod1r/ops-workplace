#!/usr/bin/env bash
# field_match SPEC VALUE MIN — does VALUE match a cron field (*, */n, a-b, a-b/n, lists)?
field_match() {
	local spec=$1 v=$2 min=$3 part range step lo hi
	local -a parts
	IFS=, read -ra parts <<<"$spec"
	for part in "${parts[@]}"; do
		step=1 range=$part
		if [[ $part == */* ]]; then step=${part#*/} range=${part%/*}; fi
		if [[ $range == "*" ]]; then lo=$min hi=99
		elif [[ $range == *-* ]]; then lo=${range%-*} hi=${range#*-}
		else lo=$range hi=$range
		fi
		((v >= lo && v <= hi && (v - lo) % step == 0)) && return 0
	done
	return 1
}

# cron_due "MIN HOUR DOM MON DOW" "min hour dom mon dow" — return 0 if the job fires.
cron_due() {
	local f_min f_hour f_dom f_mon f_dow min hour dom mon dow
	read -r f_min f_hour f_dom f_mon f_dow <<<"$1"
	read -r min hour dom mon dow <<<"$2"
	field_match "$f_min" "$min" 0 || return 1
	field_match "$f_hour" "$hour" 0 || return 1
	field_match "$f_mon" "$mon" 1 || return 1
	# CHANGE CODE BELOW THIS LINE
	field_match "$f_dom" "$dom" 1 && field_match "$f_dow" "$dow" 0
	# CHANGE CODE ABOVE THIS LINE
}
