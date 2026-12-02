# Workspace

```
/new-project <name> --api   # scaffold workspace/<name>/  (or: .claude/skills/new-project/new-project.sh)
cd workspace/<name>
make test | make check | make demo | make serve
```

- `.claude/skills/`: new-project → spec → scaffold → checkpoint → verify → bug-hunt
- `workspace/`: one folder per project
- `CLAUDE.md`: how the AI pair works here: spec first, tests as the harness, small slices
