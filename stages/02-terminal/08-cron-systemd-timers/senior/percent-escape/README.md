# The Backup Named Nothing

**Level:** senior
**Topic:** 02-terminal → 08-cron-systemd-timers

## Context

`cron_line SCHEDULE CMD` produces a crontab entry. Backups named with
`date +%F_%H` never appeared. cron treats an unescaped `%` as a newline and
feeds the rest to stdin, so the command was cut at the first `%`.

## Task

Fix the escaping between the markers in [cron_line.sh](cron_line.sh) so **every** `%` in
CMD becomes `\%`. Nothing else may change.

Do **not** change the function signature or the tests.

## Examples

**Example 1:**

```
Input:  date +%F
Output: date +\%F
```

**Example 2:**

```
Input:  date +%F_%H%M
Output: date +\%F_\%H\%M
```

**Example 3:**

```
Input:  echo 100
Output: echo 100
```

## Topics to Master

| # | Topic | What to understand |
|---|-------|--------------------|
| 1 | **cron and `%`** | An unescaped `%` ends the command, and the text after it becomes stdin. |
| 2 | **`${var/x/y}` vs `${var//x/y}`** | Single slash replaces the first match, double slash replaces all. |
| 3 | **Escaping in patterns** | `%` must be quoted in the pattern and `\\` in the replacement. |

## Hint

<details><summary>Show hint</summary>

`${cmd//%/\\%}`.

</details>

## Validate

```bash
make verify
```

Solution and explanation: [EDUCATION.md](EDUCATION.md). Try the puzzle yourself first.
