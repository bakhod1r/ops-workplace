#!/usr/bin/env bash
# with_tmpdir CMD [ARGS...] — run CMD with WORKDIR set to a fresh temp dir,
# remove the dir afterwards, and return CMD's exit status.
with_tmpdir() (
	local dir
	# CHANGE CODE BELOW THIS LINE
	trap "rm -rf $dir" EXIT
	dir=$(mktemp -d)
	# CHANGE CODE ABOVE THIS LINE
	WORKDIR=$dir "$@"
)
