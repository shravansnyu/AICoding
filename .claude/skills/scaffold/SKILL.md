---
name: scaffold
description: From an agreed SPEC.md, create the package skeleton, domain model stubs and a failing acceptance/rule test harness. Use right after the spec is agreed.
argument-hint: <project-name>
---

Project: `workspace/$0/`. Read `SPEC.md` first. If it has unresolved `OPEN:` items, list them and stop.

1. Create modules under `src/app/` following **Code structure** in the root `CLAUDE.md` (rename the package only if the
   spec names one):
   - `models.py`: `@dataclass` entities and `Enum` states; for a state machine, an `_ALLOWED` transition table.
   - `service.py`: **one class** (e.g. `OrderService`) whose `__init__` takes injected `clock` and `repo`, and creates a
     `threading.Lock` if the spec has concurrency. Follow the class design in SPEC §5 and leave the §11 extension seams in place (e.g. a `Protocol` parameter with a default). Public methods with signatures exactly as in SPEC §7, a one-line
     docstring each (what it does + which domain errors), and bodies `raise NotImplementedError`.
   - `repo.py` only if storage is involved: an in-memory store behind a small `Protocol`.
   - Named constants for spec limits at module top. Reuse `errors.py` (add domain errors there) and `clock.py`.
2. Write tests in `tests/`:
   - `test_acceptance.py`: one `@pytest.mark.acceptance` test per MVP operation (happy path).
   - `test_rules.py`: one `@pytest.mark.rule` test per SPEC §8 rule, named after the rule.
     When several rules share a shape (a table of input → expected result or error), use one
     `@pytest.mark.parametrize` test with readable `ids=` instead of copy-pasted tests.
   - Leave edge and concurrency tests to the `test-writer` agent.
3. Delete `tests/test_smoke.py`. Update `demo.py` to call the (not yet implemented) happy path.
4. Run `make test`. It should **collect** cleanly and fail with NotImplementedError, not with import errors.
5. Run `make lint types` too: the skeleton must already pass the readability rules.

**Existing codebase** (there's an `ORIENTATION.md`): don't create a skeleton or new modules. Instead:
- Add a test file next to the existing tests, **in their style and with their fixtures**, with one failing test per spec rule
  for the change, plus a test pinning the current behaviour the change must not break.
- Run the repo's test command from `ORIENTATION.md`: the new tests fail for the right reason, and the old ones keep their
  arrival status.
- Point out where in the existing code each test will be made to pass (file:function), reusing the listed helpers.
6. Report: file tree, test count by marker, and a suggested slice order for implementation.
