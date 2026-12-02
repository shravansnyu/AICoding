# Run from inside the project folder (workspace/<name>/)
# Uses the repo's .venv (scripts/setup-env.sh) when present, else system python3.
PY ?= $(shell [ -x ../../.venv/bin/python ] && echo ../../.venv/bin/python || echo python3)
export PYTHONPATH := src

.PHONY: test test-fast show concurrency cov lint fmt types check demo serve clean

test:            ## full suite
	$(PY) -m pytest -q

test-fast:       ## stop on first failure, failed-first
	$(PY) -m pytest -x -q --ff

show:            ## every test by name, grouped by marker (readable report)
	@for m in acceptance rule edge concurrency followup; do \
	  echo; echo "==================== $$m ===================="; \
	  $(PY) -m pytest -m $$m -v --no-header -p no:cacheprovider -rN 2>&1 | grep -E "PASSED|FAILED|ERROR|passed|failed|deselected" | sed "s|^tests/||"; \
	done

concurrency:     ## run concurrency tests 3x to catch flakiness
	for i in 1 2 3; do $(PY) -m pytest -q -m concurrency; rc=$$?; [ $$rc -eq 0 -o $$rc -eq 5 ] || exit 1; done

cov:             ## coverage report
	$(PY) -m pytest -q --cov=src --cov-report=term-missing

lint:            ## ruff lint
	$(PY) -m ruff check src tests

fmt:             ## ruff format + autofix
	$(PY) -m ruff format src tests && $(PY) -m ruff check --fix src tests

types:           ## mypy type check
	$(PY) -m mypy src --ignore-missing-imports

check: lint types test   ## lint + types + tests: run before calling anything done

demo:            ## scripted happy path end to end
	$(PY) -m app.demo

serve:           ## (api variant) run the HTTP server on :8000
	$(PY) -m uvicorn app.api:app --reload --port 8000

clean:
	rm -rf .pytest_cache .mypy_cache .ruff_cache .coverage
