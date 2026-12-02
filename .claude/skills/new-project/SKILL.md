---
name: new-project
description: Scaffold a new Python backend project in workspace/<name>/ - SPEC and NOTES templates, src/app with errors + injectable clock + demo, pytest markers, Makefile (test/check/demo/serve/concurrency). Optional FastAPI or CLI layer. Use when starting any new service, library or exercise.
argument-hint: <name> [--api|--cli] [prompt-file]
---

1. Pick the variant: `--api` if the work needs an HTTP interface, `--cli` for a command-line tool, neither for a library + tests.
   If unclear, default to the library and mention that the layer can be added later.
2. Run `.claude/skills/new-project/new-project.sh $ARGUMENTS`. It copies `project/` (plus `variants/<api|cli>/`) to
   `workspace/<name>/`, puts the name in SPEC.md, copies an optional prompt file to PROMPT.md, and checks the harness is green.
3. Report the tree (`find workspace/<name> -type f -not -path '*/.*'`) and the next step: fill in SPEC.md with `/spec <name>`.

Do not edit files under `.claude/skills/new-project/`. They are the template.
