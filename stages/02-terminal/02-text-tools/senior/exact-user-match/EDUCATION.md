# Match fields, not lines

## Intuition

`grep bob` answers "does `bob` appear anywhere?" `bobby`, `jbob` and a
GECOS comment `bob backup` all qualify. Even `grep '^bob'` still matches
`bobby`, and `grep '^bob:'` breaks again on `a.b`, because `.` is a regex wildcard.

Structured text needs structural matching: split on `:` and compare field 1
as a string.

## Approach

1. Split with `-F:`.
2. Pass the user with `-v` (fine here, since usernames have no backslashes).
3. Compare `$1 == u`, print `$7`.
4. Exit 1 if nothing matched.

## Solution

```bash
#!/usr/bin/env bash
# user_shell USER FILE — print USER's login shell from passwd-format FILE; rc 1 if absent.
user_shell() {
	local user=$1 file=$2
	awk -F: -v u="$user" '$1 == u { print $7; f = 1 } END { exit !f }' "$file"
}
```

## Walkthrough

Only the line whose first field is exactly `bob` matches, so the output is `/bin/bash`.

## Pitfalls

- Real systems: use `getent passwd bob`. It also covers LDAP/SSSD users that aren't in `/etc/passwd`.
- `grep -Fx` needs the whole *line*, and `grep -w` still matches `bob` in `bob backup`.
- For regex-free grep use `-F`, but field boundaries still need awk/cut logic.
