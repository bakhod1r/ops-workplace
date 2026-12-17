# The Admin Who Wasn't

**Level:** senior
**Topic:** 02-terminal → 07-permissions-users-groups

## Context

`in_group USER GROUP` gates a sudo-like wrapper using copies of `/etc/passwd` and
`/etc/group`. It denied `alice`, whose *primary* group is `admin`, and allowed
`bob`, who is only in `admins`.

## Task

Fix the membership logic between the markers in [in_group.sh](in_group.sh). A user is in
GROUP if GROUP's GID is the user's primary GID (passwd field 4) **or** the user is in
GROUP's member list (group field 4, comma-separated, exact names).

Do **not** change the function signature or the tests.

## Examples

**Example 1:**

```
Input:  alice primary admin
Output: yes
```

**Example 2:**

```
Input:  bob in `admins` only
Output: no for admin
```

**Example 3:**

```
Input:  carol listed in admin
Output: yes
```

## Topics to Master

| # | Topic | What to understand |
|---|-------|--------------------|
| 1 | **Primary vs supplementary** | Primary membership is not listed in `/etc/group`. |
| 2 | **Exact list match** | Search `,admin,` inside `,list,` to avoid substrings. |
| 3 | **GID join** | Resolve the group name to a GID, then compare it with the passwd GID. |

## Hint

<details><summary>Show hint</summary>

Read the gid and members for the exact group name, then check `",$members," == *",$user,"*`.

</details>

## Validate

```bash
make verify
```

Solution and explanation: [EDUCATION.md](EDUCATION.md). Try the puzzle yourself first.
