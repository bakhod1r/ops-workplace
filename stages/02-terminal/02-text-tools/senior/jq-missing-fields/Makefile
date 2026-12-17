.PHONY: all test lint verify

all: verify

## test: run checks
test:
	bash ./list_tags_test.sh

## lint: shellcheck if installed, else skip
lint:
	@if command -v shellcheck >/dev/null 2>&1; then \
		shellcheck -x list_tags.sh list_tags_test.sh; \
	else \
		echo "shellcheck not installed, skipping"; \
	fi

## verify: full gate — lint + test
verify: lint test
	@echo "PASS: challenge validated"
