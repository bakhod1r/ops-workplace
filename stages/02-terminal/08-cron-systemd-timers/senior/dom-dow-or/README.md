# The 1st OR Monday

**Level:** senior
**Topic:** 02-terminal → 08-cron-systemd-timers

## Context

A scheduler clone decides whether a crontab line fires at a given minute. The
field matcher is correct. The billing job `0 9 1 * 1` ("9:00 on the 1st and on
Mondays") never ran on ordinary Mondays.

## Task

Fix the day logic between the markers in [cron_due.sh](cron_due.sh) to follow Vixie
cron: when **both** day-of-month and day-of-week are restricted, match if **either** matches.
If either field is `*`, both must match.

Do **not** change the function signature or the tests.

## Examples

**Example 1:**

```
Input:  `0 9 1 * 1` on Mon the 5th
Output: fires
```

**Example 2:**

```
Input:  `0 9 1 * 1` on Wed the 5th
Output: no
```

**Example 3:**

```
Input:  `0 9 * * 1` on Wed the 1st
Output: no
```

## Topics to Master

| # | Topic | What to understand |
|---|-------|--------------------|
| 1 | **DOM/DOW rule** | It is an OR when both are restricted, the most famous cron gotcha. |
| 2 | **`*` detection** | The rule keys off whether a field *starts with* `*`, not its value. |
| 3 | **Step ranges** | `*/2` in DOM starts at 1, not 0. |

## Hint

<details><summary>Show hint</summary>

`if [[ $f_dom == \** || $f_dow == \** ]]; then AND; else OR; fi`.

</details>

## Validate

```bash
make verify
```

Solution and explanation: [EDUCATION.md](EDUCATION.md). Try the puzzle yourself first.
