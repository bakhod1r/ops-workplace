# Cron's day-of-month / day-of-week OR

## Intuition

Every cron field is ANDed, **except** the two day fields. From `crontab(5)`:
if both DOM and DOW are restricted (not starting with `*`), the job runs when
**either** matches. `0 9 1 * 1` means 9:00 on the 1st of every month *and*
9:00 every Monday, not "Mondays that are the 1st".

Vixie cron decides "restricted" by looking at whether the field text starts
with `*`. So `*/2` counts as unrestricted and ANDs, which surprises people.

## Approach

1. Minute, hour and month are always ANDed (done above the markers).
2. If DOM or DOW starts with `*`, AND the two day checks.
3. Otherwise OR them.

## Solution

```bash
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
	if [[ $f_dom == \** || $f_dow == \** ]]; then
		field_match "$f_dom" "$dom" 1 && field_match "$f_dow" "$dow" 0
	else
		field_match "$f_dom" "$dom" 1 || field_match "$f_dow" "$dow" 0
	fi
}
```

## Walkthrough

`0 9 1 * 1` on Mon the 5th: DOM fails, DOW matches, and with OR it fires. `0 9 * * 1` on Wed the 1st: DOM is `*`, so the check is an AND, and DOW fails.

## Pitfalls

- "First Monday of the month" cannot be written in pure cron. Use `0 9 1-7 * *` plus `[ "$(date +\%u)" = 1 ] && job` (escape `%` in crontab!).
- `7` is also Sunday in most crons. Normalize DOW 7 to 0.
- systemd `OnCalendar=Mon *-*-01..07 09:00` expresses "first Monday" natively. Check it with `systemd-analyze calendar`.
- Cron runs in the system timezone with a minimal `PATH`. Always use absolute paths and log stderr.
