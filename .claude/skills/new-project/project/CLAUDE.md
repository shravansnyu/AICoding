# Project rules (inherits ../../CLAUDE.md)

- Source of truth: `SPEC.md`. Code to it; if it is wrong or silent, ask me and update it.
- Package lives in `src/app/` (rename only if I ask). Tests in `tests/`, tagged with pytest markers
  (`acceptance`, `rule`, `edge`, `concurrency`, `followup`).
- Use the domain errors in `src/app/errors.py` and the injectable clock in `src/app/clock.py`.
- Verify with `make test` after every change and `make demo` once the happy path exists.
- Log notable bugs and decisions in `NOTES.md` as you go.
