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
    *) problem="$a" ;;
  esac
done
dest="$root/workspace/$name"
[[ -e "$dest" ]] && { echo "exists: $dest" >&2; exit 1; }
cp -R "$here/project" "$dest"
[[ -n "$variant" ]] && cp -R "$here/variants/$variant/." "$dest/"
sed -i '' "s/<problem name>/$name/" "$dest/SPEC.md" 2>/dev/null || sed -i "s/<problem name>/$name/" "$dest/SPEC.md"
[[ -n "$problem" ]] && cp "$problem" "$dest/PROMPT.md"
(cd "$dest" && make -s test >/dev/null && echo "created $dest (${variant:-library}, harness green)")
