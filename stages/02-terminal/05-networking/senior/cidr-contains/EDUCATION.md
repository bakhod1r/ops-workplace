# Building netmasks with shifts

## Intuition

A prefix length says how many **leading** bits are network bits. `/20` means
`11111111.11111111.11110000.00000000`. `(1 << bits) - 1` produces `bits` ones
on the **right**, so it compares host bits instead of network bits, and
`10.0.0.0/8` checks the last octet.

Shift a full 32-bit block left by the host-bit count, then AND with `0xFFFFFFFF`,
because bash is 64-bit and the bits that spill above bit 31 must be dropped.

## Approach

1. Host bits = `32 - bits`.
2. `0xFFFFFFFF << host` puts ones on the left.
3. `& 0xFFFFFFFF` trims to 32 bits.
4. Compare the masked IP and network.

## Solution

```bash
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
	mask=$(((0xFFFFFFFF << (32 - bits)) & 0xFFFFFFFF))
	(((ip & mask) == (net & mask)))
}
```

## Walkthrough

/8: mask `0xFF000000`. 10.1.2.3 & mask = 10.0.0.0, which equals the net, so yes. /0: shift by 32 gives 0 after the trim, so every IP matches.

## Pitfalls

- `10#$a` stops bash from reading `08` as invalid octal. It's already in `ip2int`, and the leading-zero test covers it.
- IPv6 needs 128-bit math. Use `python3 -c 'import ipaddress…'` or `sipcalc`.
- In production, let the firewall (nftables sets, security groups) do this instead of shell.
