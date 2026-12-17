.PHONY: all test lint verify

all: verify

## test: run checks
test:
	bash ./with_tmpdir_test.sh

## lint: shellcheck if installed, else skip
lint:
	@if command -v shellcheck >/dev/null 2>&1; then \
		shellcheck -x with_tmpdir.sh with_tmpdir_test.sh; \
	else \
		echo "shellcheck not installed, skipping"; \
	fi

## verify: full gate — lint + test
verify: lint test
	@echo "PASS: challenge validated"
