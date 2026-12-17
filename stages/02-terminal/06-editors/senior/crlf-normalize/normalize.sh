#!/usr/bin/env bash
# normalize FILE — print FILE with LF endings, no trailing blanks, one final newline.
normalize() {
	# CHANGE CODE BELOW THIS LINE
	sed -e 's/\r$//' -e 's/[ \t]*$//' "$1"
	# CHANGE CODE ABOVE THIS LINE
}
