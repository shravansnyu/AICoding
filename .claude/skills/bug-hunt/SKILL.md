---
name: bug-hunt
description: Launch bug-hunter and spec-auditor subagents in parallel on the current workspace project and return one ranked, deduplicated bug list to triage. Use once the MVP works, or after any big diff.
argument-hint: [project-name]
---

Project: `workspace/$0/` (default: the most recently modified folder in `workspace/`).

1. In a single message, launch **both** subagents in parallel:
   - `bug-hunter`: correctness, concurrency, error handling, edge cases in `src/`.
   - `spec-auditor`: compares `SPEC.md` with the implementation and tests, looking for missing rules and divergence.
   For a supplied codebase, pass both agents `ORIENTATION.md` and the task statement in place of SPEC.md, and point
   bug-hunter at `git diff <repo-name>-baseline -- workspace/<repo-name>` first, then the code it touches.
2. Merge and dedupe. For each finding: severity (P0 wrong result / data loss, P1 crash / bad error, P2 quality),
   file:line, a one-line failure scenario, and **a failing test that would prove it** (test name + 3–6 lines).
3. Present it as a table sorted by severity, then stop. I'll triage each one (fix / defer / not-a-bug). Only after I
   choose: add the failing test first, then fix, then run the full suite.
