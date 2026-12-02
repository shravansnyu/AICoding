#!/usr/bin/env bash
# Creates .venv with the full dev toolchain and checks everything works.
# Usage: scripts/setup-env.sh   then: source .venv/bin/activate
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
cd "$root"
[[ -d .venv ]] || python3 -m venv .venv
.venv/bin/python -m pip install -q --upgrade pip
.venv/bin/python -m pip install -q -r requirements-dev.txt
.venv/bin/python - <<'PY'
import importlib.util
mods = ["pytest", "pytest_timeout", "xdist", "pytest_cov", "hypothesis", "fastapi", "uvicorn", "httpx", "pydantic"]
missing = [m for m in mods if importlib.util.find_spec(m) is None]
print("python libs:", "OK" if not missing else f"MISSING {missing}")
PY
for t in ruff mypy pyright; do .venv/bin/$t --version >/dev/null 2>&1 && echo "$t: OK" || echo "$t: MISSING"; done
echo "Activate with: source .venv/bin/activate"
