---
id: p1-30-index-card-scope
title: Suggested Phase 4 cards that cover every question given to them
phase: 1
agent: researcher
status: review
modules: []
depends_on: [p1-29-index-leftovers]
repo: knowledge-repo
severity: Medium
source: review of p1-29-index-leftovers round 1, 2026-12-21
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-21T05:39:51+0530
branch: 
created: 2026-12-21
review_round: 1
review_lines: 1
---

# p1-30-index-card-scope — Suggested Phase 4 cards that cover every question given to them

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

A Phase 4 planner who scopes a card from its "What it does" in `research/INDEX.md` covers every question the
table gives that card.

Source: review of p1-29-index-leftovers round 1.

## Acceptance criteria

- [x] AC1 (Medium) — P4-d's "What it does" covers the seed questions (rows 15 and 16) and restyling uploads that
      carry facts (row 17); P4-c's covers counting judge failures on 30 chapters (row 11).
- [x] AC2 — Every suggested card P4-a to P4-g covers each row given to it, checked row by row.
- [x] AC3 (Low, round 2 of `p1-29`) — Row 34 (one real foreign payment) says it waits on row 31, the business
      type, since it needs a Razorpay account approved for international payments (`payments-india` C1.3).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/researcher.md` | role |
| `research/INDEX.md` | §What still needs a measurement or an answer |

## Out of scope

- Any claim or verdict.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-research.md`'s checklist on 2026-12-21, 0 items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

**What changed, per criterion**

| AC | Change | Checked by |
|---|---|---|
| 1 | P4-d now adds the seed tests (rows 15, 16), restyling 10 real uploads that carry facts (row 17) and the rivals' books (row 18); P4-c adds the judge on 30 chapters (row 11), thinking tokens (9), the JSON share (10) and the GPT-Image-2.6 picture (12) | Each row read against the "How to settle" of its source file's Open questions |
| 2 | Row by row: P4-a rows 1-3 (adds 20 cold calls and 25-page parts merged with `pdf-lib`, for row 3); P4-b row 7; P4-c rows 8-12; P4-d rows 13-18; P4-e rows 19-20; P4-f row 21; P4-g rows 4-6 | All 21 card rows read against their card; the script from `p1-29` lists no row without a card, *ask* or *desk* |
| 3 | Row 34: "*Desk*, after row 31", and it needs a Razorpay account whose international payments the banks have approved (C1.3, in its safe form "bank approval") | `git diff`; `cleanup.sh` findings 0 |

- Reviewer agent: `reviewer-research`
- Round 1: pending
- Round 2: pending

## Handoff log

- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: filed from round 1 of `p1-29` (one Medium).
- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: AC3 added from round 2 of `p1-29` (one Low).
- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: evidence per criterion recorded. Next: independent review by `reviewer-research`.
- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 1). evidence per criterion
