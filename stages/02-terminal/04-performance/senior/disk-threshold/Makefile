.PHONY: all test lint verify

all: verify

## test: run checks
test:
	bash ./over_threshold_test.sh

## lint: shellcheck if installed, else skip
lint:
	@if command -v shellcheck >/dev/null 2>&1; then \
		shellcheck -x over_threshold.sh over_threshold_test.sh; \
	else \
		echo "shellcheck not installed, skipping"; \
	fi

## verify: full gate — lint + test
verify: lint test
	@echo "PASS: challenge validated"
