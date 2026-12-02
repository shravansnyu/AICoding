---
name: checkpoint
description: After each implementation slice - run tests, summarize the change, assumptions and risks in a short status I can share with whoever I'm working with. Use after every slice.
argument-hint: [project-name]
---

Project: `workspace/$0/` (if not given, use the most recently modified folder in `workspace/`).

1. Run `make test` (and `make demo` if demo.py is implemented). Show the pass/fail line verbatim.
2. Run `git diff --stat` if git is tracking the workspace. Otherwise list the files changed this slice.
3. Output exactly this block, at most ~10 lines in total:

```
✅/❌ Tests: <passed>/<total>  (acceptance a/b, rule c/d, edge e/f, concurrency g/h)
Changed: <one line>
Assumptions: <bullets, max 3>
Risks / not handled yet: <bullets, max 3>
Next slice: <one line>
Status: "<one or two sentences I can paste into a PR or standup>"
```
4. Append a timestamped one-line entry to `NOTES.md` under Timeline.
5. If tests fail, do NOT fix them automatically. Show the failing assertion and your hypothesis, then wait.
