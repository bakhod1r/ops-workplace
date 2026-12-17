#!/usr/bin/env bash
# run_locked LOCKDIR CMD [ARGS...] — run CMD unless another run holds LOCKDIR.
run_locked() {
	local lock=$1
	shift
	# CHANGE CODE BELOW THIS LINE
	[[ -e $lock ]] && return 75
	touch "$lock"
	"$@" || return
	rmdir "$lock" 2>/dev/null || unlink "$lock"
	# CHANGE CODE ABOVE THIS LINE
}
