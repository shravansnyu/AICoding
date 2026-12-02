"""Thin CLI over the service: `python -m app.cli <command> ...`. Logic stays in service.py."""
from __future__ import annotations

import argparse
import json
import sys

from app.errors import DomainError


def build_parser() -> argparse.ArgumentParser:
    p = argparse.ArgumentParser(prog="app")
    sub = p.add_subparsers(dest="cmd", required=True)
    sub.add_parser("health")
    # TODO: one subparser per SPEC section 7 operation
    return p


def main(argv: list[str] | None = None) -> int:
    args = build_parser().parse_args(argv)
    try:
        if args.cmd == "health":
            print(json.dumps({"status": "ok"}))
        return 0
    except DomainError as e:
        print(json.dumps({"error": type(e).__name__, "detail": str(e)}), file=sys.stderr)
        return 2


if __name__ == "__main__":
    raise SystemExit(main())
