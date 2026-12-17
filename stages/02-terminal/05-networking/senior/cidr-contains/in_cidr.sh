#!/usr/bin/env bash
# ip2int A.B.C.D — print the address as a 32-bit integer.
ip2int() {
	local a b c d
	IFS=. read -r a b c d <<<"$1"
	echo $(((10#$a << 24) | (10#$b << 16) | (10#$c << 8) | 10#$d))
}

# in_cidr IP NET/BITS — rc 0 if IP is inside the network.
in_cidr() {
	local ip net bits mask
	ip=$(ip2int "$1")
	net=$(ip2int "${2%/*}")
	bits=${2#*/}
	# CHANGE CODE BELOW THIS LINE
	mask=$(((1 << bits) - 1))
	# CHANGE CODE ABOVE THIS LINE
	(((ip & mask) == (net & mask)))
}
