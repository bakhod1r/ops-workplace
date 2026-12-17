# How Unix group membership really works

## Intuition

A user belongs to a group in two ways:

1. **Primary**: passwd field 4 holds a GID. That membership is *not* written
   into `/etc/group`.
2. **Supplementary**: listed by name in group field 4.

`grep "^admin"` also matches `admins`, and `grep bob` also matches `bobcat`. Both
lists are structured, so compare fields and whole list items.

## Approach

1. Find the exact group line and take GID and members.
2. Find the user's primary GID.
3. Match if the GIDs are equal or `,user,` appears in `,members,`.

## Solution

```bash
#!/usr/bin/env bash
# in_group USER GROUP PASSWD GROUPFILE — rc 0 if USER belongs to GROUP.
in_group() {
	local user=$1 group=$2 pw=$3 gr=$4 gid members ugid
	IFS=: read -r gid members < <(awk -F: -v g="$group" '$1 == g { print $3 ":" $4; exit }' "$gr")
	[[ -n $gid ]] || return 1
	ugid=$(awk -F: -v u="$user" '$1 == u { print $4; exit }' "$pw")
	[[ $ugid == "$gid" || ",$members," == *",$user,"* ]]
}
```

## Walkthrough

alice's GID 50 equals admin's GID, so yes. bob: the admin line lists only carol and his GID is 1002, so no. carol vs dev: `,carolyn,bob,` has no `,carol,`, so no.

## Pitfalls

- On real systems use `id -nG USER` or `getent group`. They include LDAP/SSSD and the primary group.
- Group changes apply on the next login. Running processes keep their old supplementary groups.
- `newgrp`/`sg` switch the primary group for one session.
