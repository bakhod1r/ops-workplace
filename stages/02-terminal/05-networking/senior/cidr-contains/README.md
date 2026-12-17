# Everyone Is in the Allowlist

**Level:** senior
**Topic:** 02-terminal → 05-networking

## Context

An SSH allowlist check `in_cidr IP CIDR` let `8.8.8.8` through `10.0.0.0/8` and
rejected `10.1.2.3`. The netmask is built backwards.

## Task

Fix the mask expression between the markers in [in_cidr.sh](in_cidr.sh) so it keeps
the **top** `bits` bits of a 32-bit address. It must work for /0 through /32.

Do **not** change the function signature or the tests.

## Examples

**Example 1:**

```
Input:  10.1.2.3 in 10.0.0.0/8
Output: yes
```

**Example 2:**

```
Input:  8.8.8.8 in 10.0.0.0/8
Output: no
```

**Example 3:**

```
Input:  1.2.3.4 in 0.0.0.0/0
Output: yes
```

## Topics to Master

| # | Topic | What to understand |
|---|-------|--------------------|
| 1 | **Netmask** | /8 is 255.0.0.0: ones on the *left*. |
| 2 | **Shift width** | Bash ints are 64-bit, so mask the result back to 32 bits. |
| 3 | **Edges** | /0 matches everything, /32 matches one host. |

## Hint

<details><summary>Show hint</summary>

`mask=$(((0xFFFFFFFF << (32 - bits)) & 0xFFFFFFFF))`.

</details>

## Validate

```bash
make verify
```

Solution and explanation: [EDUCATION.md](EDUCATION.md). Try the puzzle yourself first.
