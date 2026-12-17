# Never build a regex from data

## Intuition

`sed "s/^$key=.*/$key=$value/"` pastes data into **code**. Every regex and
replacement metacharacter in the data changes the meaning:

- `.` in `log.level` matches any char, so `logXlevel=` is also rewritten.
- `/` in `/var/log` ends the `s` command early, and sed errors out.
- `&` in the value is replaced by the whole match; `\n` becomes a newline.

The fix is to compare strings, not patterns. Pass data through `ENVIRON`,
because `awk -v` processes backslash escapes.

## Approach

1. Build the literal prefix `k "="`.
2. Compare with `substr` (no regex).
3. Replace the first match, keep other lines, append in `END` if absent.
4. Write to `$file.tmp`, then `mv` for an atomic swap.

## Solution

```bash
#!/usr/bin/env bash
# set_key FILE KEY VALUE — set KEY=VALUE in a simple config file, in place.
set_key() {
	local file=$1 key=$2 value=$3
	K=$key V=$value awk '
		BEGIN { k = ENVIRON["K"]; v = ENVIRON["V"]; p = k "=" }
		substr($0, 1, length(p)) == p { print p v; done = 1; next }
		{ print }
		END { if (!done) print p v }
	' "$file" >"$file.tmp" && mv "$file.tmp" "$file"
}
```

## Walkthrough

`log.level=` equals the prefix of line 2 only, so `logXlevel` is untouched. `C:\new&x` goes through the environment byte for byte.

## Pitfalls

- `sed -i` differs between GNU (`-i`) and BSD/macOS (`-i ''`). The temp-file-plus-`mv` pattern is portable.
- `mv` over the file replaces the inode: hard links break, and owner and mode come from the new file. Use `cat tmp > file` if you must keep the inode.
- For this in Vim: `:%s/\V\^log.level=\.\*/.../` needs `\V` (very nomagic) for the same reason.
- Real config formats (YAML/TOML/JSON) deserve a real parser: `yq`, `jq`, `crudini`.
