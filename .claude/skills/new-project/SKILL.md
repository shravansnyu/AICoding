---
name: new-project
description: Start any project in workspace/. New code - scaffold a minimal Python backend project (SPEC + CLAUDE.md templates, pyproject.toml, Makefile, src/app with errors + injectable clock + demo, tests; optional FastAPI or CLI layer), committed in this repo with a <name>-baseline tag. Existing code (--existing) - bring a supplied codebase in, baseline it in git, run its tests and orient (entry points, core logic, data model, conventions, state) into a one-screen ORIENTATION.md. Use first, whenever starting work.
argument-hint: <name> [--api|--cli] [prompt-file]  |  <path-or-git-url> --existing [task]
---

## A · New code: `<name> [--api|--cli] [prompt-file]`

1. Pick the variant: `--api` if the work needs an HTTP interface, `--cli` for a command-line tool, neither for a library + tests.
   If unclear, default to the library and mention that the layer can be added later.
2. Run `.claude/skills/new-project/new-project.sh $ARGUMENTS`. It copies `project/` (plus `variants/<api|cli>/`) to
   `workspace/<name>/`, puts the name in SPEC.md, copies an optional prompt file to PROMPT.md, and checks the harness is green.
3. Report the tree (`find workspace/<name> -type f -not -path '*/.*'`) and the next step: fill in SPEC.md with `/spec <name>`.

Do not edit files under `.claude/skills/new-project/`. They are the template.

## B · Existing code: `<path-or-git-url> --existing [task]`

**Read-only orientation: change no code.** Budget 5–10 minutes. Breadth first, then depth only where the task lands.

1. **Bring it in.** Copy the files into `workspace/<repo-name>/` **without their `.git`** (a nested repo would hide the
   files from this repo). For a URL: clone to a temp dir, then copy the files over.
2. **Baseline.** `git add workspace/<repo-name> && git commit -qm "<repo-name>: as supplied" -- workspace/<repo-name> &&
   git tag <repo-name>-baseline`. Every later change is then a reviewable diff.
3. **Run the existing tests first.** Find the command (Makefile, pyproject.toml/pytest.ini, package.json, pom.xml, README).
   Record the result verbatim. **Tests failing on arrival may be part of the task.** Note them; don't fix them.
4. **Map, in this order.** Cite `file:line` for every claim. Open the files; don't guess from names.
   1. Entry points: where execution starts (main, CLI, routes, the class the tests build) → trace one request end to end.
   2. The hard core: the 1–3 functions that do the real work.
   3. Data model: classes, fields, identity, relationships. Most later bugs trace back here.
   4. Architecture: layers and module boundaries, and which module owns what.
   5. Public interfaces vs private helpers. **Existing helpers to reuse**, not re-implement.
   6. State: where it lives, who mutates it, locking and shared mutable state.
   7. Conventions to match: naming, error handling (exceptions vs return codes), logging, test style and fixtures.
   8. Constraints: config and limits, TODO/FIXME comments, suspicious code (note it, don't fix it).
5. **Write `ORIENTATION.md`** at the codebase root, at most ~40 lines:
   `Run tests:` (exact command + current result) · `Entry points` · `Core logic` · `Data model` (small table) ·
   `Flow of one request` (arrow chain) · `Reuse these helpers` · `Conventions to match` · `Suspicious / likely bugs` ·
   `Where the change lands` (files + functions) · `Questions for the interviewer`.
6. **Print** a 5-line summary I can say aloud (*"It's a … The core is … Data lives in … Tests: N pass, M fail. The change
   lands in …"*), then the questions, then the next step: `/spec <repo-name>` for **the change only**.

If my reading and the code disagree, the code wins. When changing this code later, match its conventions, even where they
differ from my template rules.
