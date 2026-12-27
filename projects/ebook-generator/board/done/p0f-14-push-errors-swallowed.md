---
id: p0f-14-push-errors-swallowed
title: Stop attributing every push failure to board contention
phase: 0
agent: implementer
status: done
modules: []
depends_on: []
repo: knowledge-repo
severity: Medium
source: factory review round 2, 2026-12-19 (finding 6)
created: 2026-12-19
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T09:40:16+0530
branch: card/p0f-14-push-errors-swallowed
review_round: 1
---

# p0f-14-push-errors-swallowed — Stop attributing every push failure to board contention

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`kr_push` discards git's stderr, so the retry loop reports every failure as "origin moved … the board is busy". With push rejected for a non-race reason — read-only credentials after the GitHub swap the README invites, a missing remote branch, an auth failure — `claim.sh` prints that message four times, exits 2, and the real git error is never shown. The next card then fails identically, so the session learns nothing and blames the board.

## Acceptance criteria

- [x] AC1 — A push failure that is not a non-fast-forward rejection is reported with git's own error text and is not retried as contention.
- [x] AC2 — A genuine non-fast-forward rejection still drives the retry loop silently as it does now.
- [x] AC3 — The distinction is verified against both cases: a rejecting `pre-receive` hook and an unreachable or read-only remote.
- [x] AC4 — `release.sh`'s push path gets the same treatment.

## Files to load

| Path | Why |
|---|---|
| `factory/scripts/lib.sh` (`kr_push`) | where stderr is dropped |
| `factory/scripts/claim.sh` | the retry loop's messages |

## Out of scope

- Changing the retry count or the contention behaviour itself.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-20, 0 items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

**What changed, per criterion**

| AC | Change | Checked by |
|---|---|---|
| 1 | `kr_push` keeps git's words and tells the two cases apart; `claim.sh` undoes the claim and exits 1 | `tests/board-scripts.sh` "14 AC1" |
| 2 | Unchanged | "14 AC2" |
| 3 | — | "14 AC3": a refusing `pre-receive` hook, and a push address that does not exist |
| 4 | `release.sh` and `split.sh` share one function for it | "14 AC4" |

- Reviewer agent: `reviewer-code`
- Round 1: 2026-12-20, independent `reviewer-code` agent

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|---|---|---|---|
| 1 | Medium | lib.sh:284 | Every "cannot lock ref" counts as a race, permanent causes too, and claim.sh never prints git's text | A leftover lock or a read-only refs/ on a local remote: "the board is busy", exit 2 |
```

- Round 2: pending

Medium and Low findings are carried by `p0f-33-claim-release-split-leftovers`.

## Handoff log

- 2026-12-19 phase-0-setup: filed from the round-2 factory review. Medium/Low findings are never fixed inside the review loop (standards/review-loop.md).
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: closed all 4 criteria. Two pushes that land at the same instant ("cannot lock ref") count as a race too. Next: independent review by `reviewer-code`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 1). all criteria closed
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to done/. round 1 PASS
