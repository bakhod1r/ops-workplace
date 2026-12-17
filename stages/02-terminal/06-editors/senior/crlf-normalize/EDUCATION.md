# Portable text normalization

## Intuition

POSIX sed knows no `\r` or `\t` escapes. GNU sed adds them, while BSD sed (macOS)
treats `\r` as the letter `r` and `\t` as `t`. So `s/\r$//` deletes a
trailing `r`, and `[ \t]` strips trailing `t`s. The bug only shows up on half of
your team's laptops.

`tr -d '\r'` is byte-level and portable, and awk regexes support `\t`
everywhere. awk also emits a newline after each record, which fixes the
missing final newline for free.

## Approach

1. Delete CRs with `tr`.
2. Strip trailing blanks with awk `sub`.
3. Let `print` add the final `\n`.

## Solution

```bash
#!/usr/bin/env bash
# normalize FILE — print FILE with LF endings, no trailing blanks, one final newline.
normalize() {
	tr -d '\r' <"$1" | awk '{ sub(/[ \t]+$/, ""); print }'
}
```

## Walkthrough

`error\r` becomes `error` after `tr`, and awk prints `error\n`. `bar` without a newline comes out as `bar\n`.

## Pitfalls

- `sed -i` differs as well: GNU `-i`, BSD `-i ''`. Write to a temp file and `mv` instead.
- `$'\r'` (ANSI-C quoting) is a portable way to pass a literal CR to sed.
- Set `.editorconfig` + `.gitattributes` (`* text=auto eol=lf`) so the problem never reaches the repo.
