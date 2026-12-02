"""Domain errors. The interface layer maps these to exit codes / HTTP statuses."""


class DomainError(Exception):
    """Base class for all expected, caller-facing errors."""


class ValidationError(DomainError):
    """Bad input (maps to 400)."""


class NotFound(DomainError):
    """Unknown id (maps to 404)."""


class Conflict(DomainError):
    """Valid request that conflicts with current state, e.g. duplicate id (maps to 409)."""


class InvalidTransition(Conflict):
    """State machine does not allow this operation from the current state."""
