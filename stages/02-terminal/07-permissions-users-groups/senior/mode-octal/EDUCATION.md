# The fourth octal digit

## Intuition

A mode has 12 permission bits, not 9. The top three are **setuid** (4),
**setgid** (2) and **sticky** (1). `ls -l` does not give them their own column.
It overloads the *execute* position of each triplet:

| triplet | x set | x unset |
|---------|-------|---------|
| user    | `s` = setuid + x | `S` = setuid only |
| group   | `s` = setgid + x | `S` = setgid only |
| other   | `t` = sticky + x | `T` = sticky only |

Checking only for a literal `x` loses both the special bit **and** the
execute bit whenever it is `s`/`t`.

## Approach

1. For each triplet `i` (0..2), look at the x column.
2. `x`: +1.
3. `s`/`t`: +1 and add `4 >> i` to the special digit.
4. `S`/`T`: add `4 >> i` only.

## Solution

```bash
#!/usr/bin/env bash
# to_octal MODE — MODE is a 10-char `ls -l` string (e.g. -rwxr-xr-x).
# Print the 4-digit octal mode (e.g. 0755).
to_octal() {
	local m=$1 special=0 out="" i r w x d
	for i in 0 1 2; do
		r=${m:1+i*3:1} w=${m:2+i*3:1} x=${m:3+i*3:1}
		d=0
		[[ $r == r ]] && d=$((d + 4))
		[[ $w == w ]] && d=$((d + 2))
		case $x in
		x) d=$((d + 1)) ;;
		s | t) d=$((d + 1)) special=$((special + (4 >> i))) ;;
		S | T) special=$((special + (4 >> i))) ;;
		esac
		out+=$d
	done
	echo "$special$out"
}
```

## Walkthrough

`-rwsr-xr-x`: user `rws` gives 7 and special +4; group 5; other 5, which makes `4755`. `drwxrwxrwt`: 7 7 7 with sticky +1, which makes `1777`.

## Pitfalls

- Capital `S` on a file usually means a misconfiguration: setuid without execute does nothing useful.
- Better sources than parsing `ls`: `stat -c %a` (GNU) or `stat -f %Lp` (BSD) for the mode, and `find / -perm -4000` to hunt setuid binaries.
- `chmod 755` on a directory does **not** clear setgid on GNU coreutils. You need `chmod 0755` or `g-s`.
- An ACL adds a `+` as the 11th char. Keep the parser to the first 10.
