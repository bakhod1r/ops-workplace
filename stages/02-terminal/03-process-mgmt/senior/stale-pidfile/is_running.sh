#!/usr/bin/env bash
# is_running PIDFILE — return 0 if PIDFILE names a live process.
is_running() {
	local pf=$1 pid
	# CHANGE CODE BELOW THIS LINE
	[[ -f $pf ]]
	# CHANGE CODE ABOVE THIS LINE
}
