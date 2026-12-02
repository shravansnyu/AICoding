#!/usr/bin/env bash
# PostToolUse hook (Edit|Write): ruff-format the edited .py file and surface lint errors to Claude.
# Fast (<1s). Only real breakage (syntax errors, undefined names) goes to stderr with exit 2 so Claude fixes it;
# style issues like unused imports are left to `make check` so mid-edit states don't cause noise.
root="$(cd "$(dirname "$0")/../.." && pwd)"
ruff="$root/.venv/bin/ruff"; [[ -x "$ruff" ]] || exit 0
file="$(python3 -c 'import json,sys; print(json.load(sys.stdin).get("tool_input",{}).get("file_path",""))')"
[[ "$file" == *.py && -f "$file" ]] || exit 0
"$ruff" format -q "$file"
out="$("$ruff" check --quiet --select E9,F63,F7,F82 "$file" 2>&1)" || { echo "ruff: $out" >&2; exit 2; }
exit 0
