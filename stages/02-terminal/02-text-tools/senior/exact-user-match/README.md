# bob Is Not bobby

**Level:** senior
**Topic:** 02-terminal → 02-text-tools

## Context

An offboarding script asks `user_shell` for a user's login shell before locking
the account. For `bob` it returned two lines, `bobby`'s and `jbob`'s. For
`a.b` it matched `axb`.

## Task

Fix the lookup between the markers in [user_shell.sh](user_shell.sh). Print the shell
(field 7) of the passwd line whose **username field** equals USER literally.

Do **not** change the function signature or the tests.

## Examples

**Example 1:**

```
Input:  bob
Output: /bin/bash
```

**Example 2:**

```
Input:  a.b (axb exists)
Output: shell of a.b only
```

**Example 3:**

```
Input:  missing user
Output: (nothing), rc 1
```

## Topics to Master

| # | Topic | What to understand |
|---|-------|--------------------|
| 1 | **Substring vs field** | `grep bob` matches anywhere in the line. |
| 2 | **Regex metachars** | `.` in a username is a wildcard to grep. |
| 3 | **Field equality** | `awk -F: '$1 == u'` compares the whole field as a string. |

## Hint

<details><summary>Show hint</summary>

`awk -F: -v u="$user" '$1 == u { print $7; f = 1 } END { exit !f }'`.

</details>

## Validate

```bash
make verify
```

Solution and explanation: [EDUCATION.md](EDUCATION.md). Try the puzzle yourself first.
