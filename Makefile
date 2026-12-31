.PHONY: help setup install-hooks test coverage lint format fix typecheck lock-check check tickets

help: ## List the targets
	@grep -hE '^[a-zA-Z_-]+:.*?## ' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  %-14s %s\n", $$1, $$2}'

# --- Setup -------------------------------------------------------------------

setup: ## Fresh clone: dependencies + git hooks (needs uv)
	@uv sync
	@$(MAKE) install-hooks

install-hooks: ## pre-commit (ruff, hygiene, main guard) + commit-msg (gitlint)
	@uv run pre-commit install
	@uv run pre-commit install-hooks

# --- Quality gates (the same commands CI runs) -------------------------------

test: ## Run the test suite
	@uv run pytest

coverage: ## Tests with branch coverage; fails under fail_under in pyproject.toml
	@uv run pytest --cov --cov-report=term

lint: ## ruff check + format check, no changes
	@uv run ruff check .
	@uv run ruff format --check .

format: ## ruff format
	@uv run ruff format .

fix: ## ruff check --fix + ruff format
	@uv run ruff check --fix .
	@uv run ruff format .

typecheck: ## ty check
	@uv run ty check

lock-check: ## Fail if uv.lock is out of date with pyproject.toml
	@uv lock --check

check: lock-check lint typecheck coverage ## Everything CI checks, locally

# --- Local tickets -----------------------------------------------------------

tickets: ## Local tickets in .scratch/ as a table; FEATURE=<slug> for one feature
	@scripts/tickets.sh $(FEATURE)
