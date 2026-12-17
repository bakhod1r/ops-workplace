#!/usr/bin/env bash
# run_parallel CMD... — run each CMD string with `bash -c` in parallel.
# Return 0 only if all succeed.
run_parallel() {
	local c rc=0
	local -a pids=()
	for c in "$@"; do
		bash -c "$c" &
		pids+=("$!")
	done
	# CHANGE CODE BELOW THIS LINE
	wait
	# CHANGE CODE ABOVE THIS LINE
	return "$rc"
}
