---
name: verify
description: Verify the solution against SPEC - run the full suite, build a spec-rule to test traceability table, probe edge cases and run concurrency tests repeatedly. Use after the MVP or before calling a change done.
argument-hint: [project-name]
---

Project: `workspace/$0/` (default: the most recently modified folder in `workspace/`).

1. `make test` → record results. If any test is marked `concurrency`, run `make concurrency` (3×).
   **Supplied codebase (no Makefile)?** Use the `Run tests:` command from `ORIENTATION.md`, and the repo's own lint/type
   tools if it has them. Don't impose my ruff/mypy rules on code I didn't write; match its conventions.
2. Traceability: a table of SPEC §3 operations + §8 rules (or, for a supplied codebase, the task's requirements) → test name(s) → status. Flag **uncovered** rows.
3. Probe: write a throwaway script in the scratchpad (not the repo) that calls the public API with nasty inputs
   (empty, zero, negative, None, huge, duplicate ids, unknown ids, repeated ops, out-of-order calls). Report anything
   that doesn't raise a domain error or that corrupts state.
4. Check invariants stated in SPEC §9 hold after a random sequence of 1,000 operations (seeded).
5. Output: coverage gaps, probe failures, and a ranked list of tests to add. Don't change the source code. Offer to
   add the missing tests.
