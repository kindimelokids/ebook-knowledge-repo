---
id: p0f-17-nonnumeric-claim-attempts
title: Bound the claim retry loop against a non-numeric attempt limit
phase: 0
agent: implementer
status: done
modules: []
depends_on: []
repo: knowledge-repo
severity: Low
source: factory review round 2, 2026-12-19 (finding 9)
created: 2026-12-19
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T09:40:44+0530
branch: card/p0f-17-nonnumeric-claim-attempts
review_round: 1
---

# p0f-17-nonnumeric-claim-attempts — Bound the claim retry loop against a non-numeric attempt limit

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`[ "$attempt" -ge "$ATTEMPTS" ]` returns 2 rather than false when `FACTORY_CLAIM_ATTEMPTS` is non-numeric, and `set -e` is suppressed inside an `if` condition — so the retry loop has no exit. `FACTORY_CLAIM_ATTEMPTS=4x claim.sh p1-01` against a rejecting remote loops indefinitely, doing `git mv` + commit + push + rewind on every pass.

## Acceptance criteria

- [x] AC1 — A non-numeric or empty `FACTORY_CLAIM_ATTEMPTS` is rejected at startup with a usage error, or coerced to the default with a warning.
- [x] AC2 — The retry loop cannot iterate more than the resolved limit under any input.
- [x] AC3 — A test runs the script with a non-numeric value against a rejecting remote and asserts it terminates.
- [x] AC4 — Any other numeric comparison on an environment variable gets the same validation; `FACTORY_STALE_HOURS` is checked too.

## Files to load

| Path | Why |
|---|---|
| `factory/scripts/claim.sh` | the loop and the comparison |
| `factory/scripts/cleanup.sh` | `FACTORY_STALE_HOURS` arithmetic |

## Out of scope

- Changing the default attempt count.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-20, 0 items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

**What changed, per criterion**

| AC | Change | Checked by |
|---|---|---|
| 1 | Checked at the start: a whole number from 1 up, or a refusal that names the variable | `tests/board-scripts.sh` "17 AC1": 4x, empty, 0, -1, 1.5 and a number too long |
| 2 | — | "17 AC2": limit 2 against a remote that always rejects gives exactly 2 attempts |
| 3 | The old script loops until it is killed; the check gives up after 10 seconds | "17 AC3" |
| 4 | `FACTORY_STALE_HOURS` and `FACTORY_MAX_SPLIT_DEPTH` use the same function | "17 AC4" |

- Reviewer agent: `reviewer-code`
- Round 1: 2026-12-20, independent `reviewer-code` agent

```
VERDICT: PASS

No findings.
```

- Round 2: pending

## Handoff log

- 2026-12-19 phase-0-setup: filed from the round-2 factory review. Medium/Low findings are never fixed inside the review loop (standards/review-loop.md).
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: closed all 4 criteria. Next: independent review by `reviewer-code`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 1). all criteria closed
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to done/. round 1 PASS
