"""Thin HTTP layer over the service. Keep logic in service.py; this file only maps HTTP <-> domain."""
from __future__ import annotations

from fastapi import FastAPI, Request
from fastapi.responses import JSONResponse

from app.errors import Conflict, DomainError, NotFound, ValidationError

app = FastAPI(title="service")

_STATUS = {ValidationError: 400, NotFound: 404, Conflict: 409}


@app.exception_handler(DomainError)
async def domain_error_handler(_: Request, exc: DomainError) -> JSONResponse:
    status = next((code for cls, code in _STATUS.items() if isinstance(exc, cls)), 400)
    return JSONResponse(status_code=status, content={"error": type(exc).__name__, "detail": str(exc)})


@app.get("/health")
def health() -> dict[str, str]:
    return {"status": "ok"}


# TODO: construct the service once (with SystemClock) and add one route per SPEC section 7 operation.
