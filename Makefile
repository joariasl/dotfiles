SHELL := /usr/bin/env bash
.SHELLFLAGS := -eu -o pipefail -c

.PHONY: init install backup lint

init:
	git config core.hooksPath .githooks

install: init
	./install.sh

backup:
	./setup/backup.sh

lint:
	find . -path ./.git -prune -o -type f \( -name "*.sh" -o -path "./setup/*" \) -exec shellcheck --severity=warning {} +
