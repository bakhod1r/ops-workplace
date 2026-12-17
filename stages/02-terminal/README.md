# Terminal Knowledge

## Topics

- [ ] [Shell: bash, zsh](01-shell/README.md)
- [ ] [Text tools: grep, awk, sed, sort, uniq, cut, jq](02-text-tools/README.md)
- [ ] [Process mgmt: ps, top, htop, kill, nice, systemd](03-process-mgmt/README.md)
- [ ] [Performance: vmstat, iostat, sar, free, df, du](04-performance/README.md)
- [ ] [Networking: ping, dig, curl, ss, netstat, traceroute, tcpdump, nmap](05-networking/README.md)
- [ ] [Editors: Vim, Nano](06-editors/README.md)
- [ ] [Permissions, users, groups](07-permissions-users-groups/README.md)
- [ ] [Cron, systemd timers](08-cron-systemd-timers/README.md)

## Lab

Write a bash health-check script: disk, memory, load, failed systemd units.

## Senior Puzzles

Each puzzle ships a buggy script. Fix only the lines between the `CHANGE CODE` markers, then run `make verify` in the puzzle dir. Solutions are in each `EDUCATION.md`.

| # | Puzzle | Topic |
|---|--------|-------|
| 1 | [The Wrapper That Splits Filenames](01-shell/senior/args-forwarding/README.md) | shell |
| 2 | [local Swallowed the Error](01-shell/senior/local-masks-status/README.md) | shell |
| 3 | [The Counter That Stays Zero](01-shell/senior/subshell-counter/README.md) | shell |
| 4 | [bob Is Not bobby](02-text-tools/senior/exact-user-match/README.md) | text-tools |
| 5 | [null Is a Tag Now](02-text-tools/senior/jq-missing-fields/README.md) | text-tools |
| 6 | [Top Talkers That Lie](02-text-tools/senior/top-talkers/README.md) | text-tools |
| 7 | [The Daemon That Never Restarts](03-process-mgmt/senior/stale-pidfile/README.md) | process-mgmt |
| 8 | [The Cleanup That Cleans Nothing](03-process-mgmt/senior/trap-cleanup/README.md) | process-mgmt |
| 9 | [Parallel Jobs Always Succeed](03-process-mgmt/senior/wait-all-status/README.md) | process-mgmt |
| 10 | [100% Is Less Than 80%](04-performance/senior/disk-threshold/README.md) | performance |
| 11 | [Load 7.9 on 4 CPUs Looks Fine](04-performance/senior/load-per-cpu/README.md) | performance |
| 12 | [Memory Is Always 0% or 99%](04-performance/senior/mem-available/README.md) | performance |
| 13 | [Everyone Is in the Allowlist](05-networking/senior/cidr-contains/README.md) | networking |
| 14 | [HTTP/2 200 Is Not OK](05-networking/senior/crlf-status/README.md) | networking |
| 15 | [The CNAME Is Not an IP](05-networking/senior/dig-a-records/README.md) | networking |
| 16 | [sed Deleted Every r](06-editors/senior/crlf-normalize/README.md) | editors |
| 17 | [Where Did $remote_addr Go?](06-editors/senior/heredoc-vars/README.md) | editors |
| 18 | [sed -i Ate My Config](06-editors/senior/safe-set-key/README.md) | editors |
| 19 | [The Admin Who Wasn't](07-permissions-users-groups/senior/group-member/README.md) | permissions-users-groups |
| 20 | [Where Did setuid Go?](07-permissions-users-groups/senior/mode-octal/README.md) | permissions-users-groups |
| 21 | [The Function That Changed My umask](07-permissions-users-groups/senior/umask-leak/README.md) | permissions-users-groups |
| 22 | [The 1st OR Monday](08-cron-systemd-timers/senior/dom-dow-or/README.md) | cron-systemd-timers |
| 23 | [Two Backups at Once, Then None](08-cron-systemd-timers/senior/overlap-lock/README.md) | cron-systemd-timers |
| 24 | [The Backup Named Nothing](08-cron-systemd-timers/senior/percent-escape/README.md) | cron-systemd-timers |

Run all checks from this dir:

```bash
for d in */senior/*/; do (cd "$d" && make -s verify >/dev/null 2>&1 && echo "PASS $d" || echo "FAIL $d"); done
```
