---
name: spec
description: Turn requirements and clarifications into workspace/<name>/SPEC.md (MVP cut line, data model + class design, state machine, rules-as-tests, 3-5 step build plan, extension points, A/B decisions, open questions), run a fresh-eyes spec-goldfish review, and print the plan to say aloud. Use before writing any code on a new feature or service.
argument-hint: <project-name> [notes]
---

Create or update `workspace/$0/SPEC.md` (create the project first with `/new-project $0` if the folder
does not exist).

Inputs: the problem prompt (`workspace/$0/PROMPT.md` or `README.md` if present) and the clarifications in this
conversation. Extra notes: $ARGUMENTS

Rules:
1. Fill the structure of `.claude/skills/new-project/project/SPEC.md`. Keep it to roughly one screen so a reviewer can read it in two minutes.
2. MVP: at most 4 operations, in priority order. Put everything else under Out of scope.
3. Every rule or edge case in §8 is phrased so it can become one test (`R1: cancel after SHIPPED raises InvalidTransition`).
4. Anything not confirmed by the requester is marked `ASSUMPTION:` or `OPEN:`. Never silently decide.
5. **Class design (§5)**: a small diagram of which class owns what. One service class with injected collaborators
   (clock, repo, and any policy that a follow-up is likely to vary, behind a `Protocol`). Prefer composition and
   open/closed seams over inheritance unless the domain is naturally a hierarchy.
6. **Build plan (§10)**: 3–5 steps, each one testable slice, in dependency order (models → core logic → edge cases →
   interface). Not "build everything" and not "write the constructor".
7. **Extension points (§11)**: 2–3 follow-ups an interviewer would likely add (more instances, configurable limits,
   pluggable storage or strategy, a new operation) and the seam each plugs into. Name the seam; **don't build** the follow-up.
8. Add at least 2 A/B decisions in §12 (e.g. algorithm, locking granularity, storage interface) with a "revisit if".
9. Write the public interface as Python signatures in §7.

Then launch the `spec-goldfish` subagent on the SPEC path (fresh context, sees only the document) and fold its
findings into §13 as OPEN items. Say "Elephant-Goldfish check" so it's clear why.

Then print, in this order:
- the **plan, in one breath** for me to say aloud (≈10 s): *"First X, then Y, then Z; the class design is A owns B; if you
  later want C, it plugs in at D."*;
- the OPEN questions to ask next;
- one question to ask the interviewer: *"Do you want me to sketch the class design myself, or is it fine to use the AI to
  draft the plan and I'll vet it?"* Do NOT write implementation code.
