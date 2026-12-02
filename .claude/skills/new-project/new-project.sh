#!/usr/bin/env bash
# Usage: .claude/skills/new-project/new-project.sh <name> [--api|--cli] [prompt-file]
#   default  : library + tests (fastest, fits most backend problems)
#   --api    : + FastAPI layer (domain errors -> 400/404/409), `make serve`
#   --cli    : + argparse CLI (`python -m app.cli ...`)
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
root="$(cd "$here/../../.." && pwd)"
name="${1:?usage: new-project.sh <name> [--api|--cli] [prompt-file]}"; shift
variant=""; problem=""
for a in "$@"; do
  case "$a" in
    --api) variant=api ;;
    --cli) variant=cli ;;
    --existing) echo "--existing is handled by the /new-project skill (orientation), not this script" >&2; exit 2 ;;
    *) problem="$a" ;;
  esac
done
dest="$root/workspace/$name"
[[ -e "$dest" ]] && { echo "exists: $dest" >&2; exit 1; }
cp -R "$here/project" "$dest"
[[ -n "$variant" ]] && cp -R "$here/variants/$variant/." "$dest/"
for f in SPEC.md CLAUDE.md; do  # fill in the project name (BSD and GNU sed)
  sed -i '' -e "s/<problem name>/$name/" -e "s/<project name>/$name/" "$dest/$f" 2>/dev/null \
    || sed -i -e "s/<problem name>/$name/" -e "s/<project name>/$name/" "$dest/$f"
done
[[ -n "$problem" ]] && cp "$problem" "$dest/PROMPT.md"
(cd "$dest" && make -s test >/dev/null && echo "created $dest (${variant:-library}, harness green)")
# Baseline commit in the workbench repo (only this folder) + a tag reviewers can diff against:
#   git diff $name-baseline -- workspace/$name
cd "$root" && git add "workspace/$name" && git commit -q -m "$name: project skeleton" -- "workspace/$name" \
  && git tag -f "$name-baseline" >/dev/null && echo "baseline commit: $(git log --oneline -1)  (tag: $name-baseline)"
