# SPEC: widget-ordering-system

_Last updated:_

## 1. Problem (one sentence)

## 2. Users and interface
- Caller(s):
- Interface: library API / CLI / HTTP

## 3. In scope (MVP), in priority order
1.
2.
3.

## 4. Out of scope (deliberately deferred)
-

## 5. Data model
| Entity | Fields | Identity | Notes |
|---|---|---|---|

**Class design** (who owns what; draw it before prompting):
```
ServiceClass ──owns──> Repo (Protocol) ──stores──> Entity
     └── uses ──> Clock, Policy/Strategy (Protocol)
```

## 6. State machine (if any)
```
STATE_A --op--> STATE_B
```
Invalid transitions raise: `InvalidTransition`

## 7. Operations
| Operation | Input | Output | Errors | Idempotent? | Complexity |
|---|---|---|---|---|---|

## 8. Rules and edge cases (each becomes a test)
- [ ] R1:
- [ ] R2:

## 9. Concurrency and consistency
-

## 10. Build plan (3–5 steps, said aloud before the first prompt)
1. Models + errors (entities, enums, invariants)
2. Core operation(s) on the service class
3. Second operation / state changes / validation
4. Interface (HTTP/CLI) + demo
5. (stretch) concurrency or the first extension

## 11. Extension points (likely follow-ups → where they plug in, without a rewrite)
| Likely follow-up | Plugs in at | Built now? |
|---|---|---|
|  |  | no: seam only |

## 12. Decisions (A/B and why)
| Decision | Options | Chosen | Why | Revisit if |
|---|---|---|---|---|

## 13. Open questions / assumptions
- ASSUMPTION:
- OPEN:

## 14. Production follow-ups (not needed for the MVP)
-
