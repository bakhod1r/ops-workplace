#!/usr/bin/env bash
# cron_line SCHEDULE CMD — print a crontab line with every % in CMD escaped.
cron_line() {
	local sched=$1 cmd=$2
	# CHANGE CODE BELOW THIS LINE
	cmd=${cmd/\%/\\%}
	# CHANGE CODE ABOVE THIS LINE
	printf '%s %s\n' "$sched" "$cmd"
}
