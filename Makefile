# SPDX-License-Identifier: CC-BY-4.0 OR MIT OR Apache-2.0

.PHONY: help setup check check-links check-spdx check-adr check-format lint

help: ## Show this help message
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-20s\033[0m %s\n", $$1, $$2}'

setup: ## Install development dependencies
	@./scripts/setup.sh

check: check-format check-links check-spdx ## Run all checks (local quality gate)

check-format: ## Run markdownlint on all Markdown files
	@echo "Running markdownlint..."
	@pnpm exec markdownlint-cli2 "**/*.md" --ignore "node_modules" || (echo "Markdown linting failed"; exit 1)

check-links: ## Check all external links with lychee
	@echo "Checking links..."
	@LYCHEE=$$(command -v lychee 2>/dev/null || test -x "$$HOME/.cargo/bin/lychee" && echo "$$HOME/.cargo/bin/lychee"); \
	if [ -n "$$LYCHEE" ]; then \
		$$LYCHEE --no-progress "**/*.md"; \
	else \
		echo "lychee not installed, skipping link check"; \
	fi

check-spdx: ## Verify SPDX headers on all Markdown files
	@echo "Checking SPDX headers..."
	@missing=0; \
	for file in $$(find . -type f -name '*.md' -not -path './.git/*' -not -path './LICENSES/*' -not -path './node_modules/*'); do \
		if ! head -20 "$$file" | grep -qF 'SPDX-License-Identifier:'; then \
			echo "Missing SPDX header: $$file"; \
			missing=$$((missing + 1)); \
		fi; \
	done; \
	if [ $$missing -gt 0 ]; then \
		echo "Found $$missing file(s) without SPDX headers"; \
		exit 1; \
	else \
		echo "All files have SPDX headers"; \
	fi

check-adr: ## Validate ADR format
	@echo "Checking ADR format..."
	@./scripts/adr-lint.sh docs/adr/

lint: check ## Alias for 'make check'
