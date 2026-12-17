#!/usr/bin/env bash
# run_quiet CMD [ARGS...] — run CMD with stdout discarded; return its status.
run_quiet() {
	# CHANGE CODE BELOW THIS LINE
	$* >/dev/null
	# CHANGE CODE ABOVE THIS LINE
}
