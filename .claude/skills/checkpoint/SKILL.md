---
name: checkpoint
description: After each implementation slice - run tests, summarize the change, assumptions and risks in a short status I can share with whoever I'm working with. Use after every slice.
argument-hint: [project-name]
---

Project: `workspace/$0/` (if not given, use the most recently modified folder in `workspace/`).

1. Run `make check` (lint + types + tests) and `make demo` if demo.py is implemented. Show the pass/fail line verbatim.
   A lint or type failure counts as red: readability rules (`pyproject.toml`) are part of done. For lint-only
   failures, run `make fmt` once (auto-fixes import order and formatting) and re-check before stopping.
   **Supplied codebase (no Makefile)?** Use the `Run tests:` command from `ORIENTATION.md`, and the repo's own lint/type
   tools if it has them. Don't impose my ruff/mypy rules on code I didn't write; match its conventions.
2. Run `git diff --stat -- workspace/$0` (this project's changes since the last commit). Then **scan the diff for correctness shortcuts** and report
   any as red, even if tests pass: deleted or weakened tests/asserts, new `skip`/`xfail`, `# type: ignore`, `Any`,
   `cast(`, broad `except` that swallows, hardcoded values that only satisfy a test, unrequested abstractions
   (base classes, factories, strategies the spec didn't ask for). Command:
   `git diff -U0 -- workspace/$0 | grep -nE '^[-+].*(assert|def test_|pytest.mark.(skip|xfail)|type: ignore|\bAny\b|cast\(|except)'`
3. Output exactly this block, at most ~10 lines in total:

```
✅/❌ Tests: <passed>/<total>  (acceptance a/b, rule c/d, edge e/f, concurrency g/h)
Changed: <one line>
Assumptions: <bullets, max 3>
Risks / not handled yet: <bullets, max 3>
Next slice: <one line>
Status: "<one or two sentences I can paste into a PR or standup>"
```
4. If green, give the commit command for this slice, scoped to the project:
   `git add workspace/$0 && git commit -qm "$0: <slice> (<tests passed>)" -- workspace/$0`. The commits are the log.
5. If tests fail, do NOT fix them automatically. Show the failing assertion and **one hypothesis** ("I think it fails
   because …") with the line it points to, then wait.
