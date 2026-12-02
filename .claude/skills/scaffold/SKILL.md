---
name: scaffold
description: From an agreed SPEC.md, create the package skeleton, domain model stubs and a failing acceptance/rule test harness. Use right after the spec is agreed.
argument-hint: <project-name>
---

Project: `workspace/$0/`. Read `SPEC.md` first. If it has unresolved `OPEN:` items, list them and stop.

1. Create modules under `src/app/` (rename the package only if the spec names one): `models.py` (dataclasses, enums for
   states), `service.py` (public operations, with signatures exactly as in SPEC §7 and bodies `raise NotImplementedError`),
   plus `repo.py` if storage is involved. Reuse `errors.py` and `clock.py`.
2. Write tests in `tests/`:
   - `test_acceptance.py`: one `@pytest.mark.acceptance` test per MVP operation (happy path).
   - `test_rules.py`: one `@pytest.mark.rule` test per SPEC §8 rule, named after the rule.
   - Leave edge and concurrency tests to the `test-writer` agent.
3. Delete `tests/test_smoke.py`. Update `demo.py` to call the (not yet implemented) happy path.
4. Run `make test`. It should **collect** cleanly and fail with NotImplementedError, not with import errors.
5. Report: file tree, test count by marker, and a suggested slice order for implementation.
