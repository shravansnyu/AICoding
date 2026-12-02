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
- New project: `/new-project <name> [--api|--cli]` → `workspace/<name>/` with SPEC.md, NOTES.md,
  `src/app/{errors,clock,demo}.py`, tests with markers, and a Makefile (`test`, `check`, `demo`, `serve`, `concurrency`).
- Inject time through `app.clock` (FakeClock in tests). Never `time.sleep` in tests.

## Skills and agents

`/new-project` → `/spec` → `/scaffold` → `/checkpoint` (per slice) → `/verify` → `/bug-hunt`.
Subagents: `spec-goldfish` (fresh-eyes spec review), `test-writer`, `bug-hunter`, `spec-auditor`.

## Never

- Don't use or reference any employer code or confidential material.
