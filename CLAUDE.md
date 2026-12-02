# CLAUDE.md

I am the engineer; you are my pair. Optimize for **visible, verifiable progress**: how I plan, check results and
respond to new information, not raw speed.

## How to work

1. **Spec before code.** No implementation until `workspace/<name>/SPEC.md` exists and I've said "go". Ambiguity goes
   in the spec as `OPEN:`. Never silently pick.
2. **Tests are the harness.** Every spec rule maps to at least one test, written in the same change as the code. Run
   them after every change and show the pass/fail line.
3. **Small vertical slices.** One at a time (model → core logic → interface). After each: run tests, give a 3–5 line
   summary ending with `Assumptions:` and `Risks / not handled yet:`.
4. **Backend first.** An in-process library + a thin interface (CLI, or FastAPI if asked). No frontend unless asked.
5. **Production-minded, not production-heavy.** Care about validation, error semantics, concurrency, state
   transitions, edge cases, complexity. Skip auth, deployment, Docker, CI.
6. **No surprise rewrites.** For a change request, extend the design. If a refactor is needed, propose it in 2–3 lines first.
7. **Keep it runnable.** `make test` passes from a clean shell at every checkpoint. Run `make check` before claiming done.

## Defaults

- Python 3.10, stdlib first, `pytest`, `dataclasses` + `enum`, type hints everywhere.
- Toolchain is in `.venv` (ruff, mypy, pyright, hypothesis, fastapi, uvicorn); project Makefiles use it automatically.
- New project: `/new-project <name> [--api|--cli]` → `workspace/<name>/` with SPEC.md, CLAUDE.md, `pyproject.toml`
  (pytest + ruff + mypy settings), `src/app/{errors,clock,demo}.py`, tests with markers, and a Makefile
  (`test`, `check`, `show`, `demo`, `serve`, `concurrency`).
- Inject time through `app.clock` (FakeClock in tests). Never `time.sleep` in tests.

## Code structure (layered: one responsibility per module)

| Module | Holds | Never |
|---|---|---|
| `models.py` | `@dataclass` entities, `Enum` states, transition tables | I/O, locks, workflows |
| `errors.py` | domain errors (`ValidationError`, `NotFound`, `Conflict`, `InvalidTransition`, + domain-specific) | generic `ValueError` for callers |
| `repo.py` (if storage) | in-memory store behind a small `Protocol` | business rules |
| `service.py` | **one class** with the SPEC §7 operations; clock, repo and lock injected/owned here | HTTP/CLI, printing |
| `api.py` / `cli.py` | thin: parse → call service → map errors to status/exit codes | logic |

## Readability (enforced by `make check` via `pyproject.toml`)

- Domain names from the spec; small functions (≲ 25 lines); guard clauses first; named constants, no magic numbers.
- Type hints everywhere; one-line docstring on each public method naming the errors it raises.
- State machines as a table + one `_transition()` helper. One lock per service; read-check-write under it.
- Comments say *why* and cite the spec (`# R4: …`). No dead code, no print debugging.

## Never take correctness shortcuts (a failure even when tests pass)

- Never delete, skip or weaken a test to make it pass. No `Any`, `cast()`, `# type: ignore`, swallowed exceptions or
  hardcoded values that only satisfy a test. No abstractions the spec didn't ask for (seams in SPEC §11 only).
- Be concise: minimal comments, no unrequested features.

## Skills and agents

New code: `/new-project` → `/spec` → `/scaffold` → `/checkpoint` (per slice) → `/verify` → `/bug-hunt`.
Existing code: `/new-project <path-or-url> --existing` (orient) → `/spec` (the change only) → `/scaffold` (failing tests) → `/checkpoint` → `/verify` → `/bug-hunt`. Match its conventions.
Subagents: `spec-goldfish` (fresh-eyes spec review), `test-writer`, `bug-hunter`, `spec-auditor`.

## Never

- Don't use or reference any employer code or confidential material.
