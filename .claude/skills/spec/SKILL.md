---
name: spec
description: Turn requirements and clarifications into workspace/<name>/SPEC.md (MVP cut line, data model, state machine, rules-as-tests, A/B decisions, open questions). Use before writing any code on a new feature or service.
argument-hint: <project-name> [notes]
---

Create or update `workspace/$0/SPEC.md` (create the project first with `/new-project $0` if the folder
does not exist).

Inputs: the problem prompt (`workspace/$0/PROMPT.md` if present), the clarifications in this conversation, and
`workspace/$0/NOTES.md`. Extra notes: $ARGUMENTS

Rules:
1. Fill the structure of `.claude/skills/new-project/project/SPEC.md`. Keep it to roughly one screen so a reviewer can read it in two minutes.
2. MVP: at most 4 operations, in priority order. Put everything else under Out of scope.
3. Every rule or edge case in §8 is phrased so it can become one test (`R1: cancel after SHIPPED raises InvalidTransition`).
4. Anything not confirmed by the requester is marked `ASSUMPTION:` or `OPEN:`. Never silently decide.
5. Add at least 2 A/B decisions in §10 (e.g. algorithm, locking granularity, storage interface) with a "revisit if".
6. Write the public interface as Python signatures in §7.

Then launch the `spec-goldfish` subagent on the SPEC path (fresh context, sees only the document) and fold its
findings into §11 as OPEN items. Say "Elephant-Goldfish check" so it's clear why.

Then print: the MVP list, the OPEN questions to ask next, and one sentence I can use to get the
spec confirmed. Do NOT write implementation code.
