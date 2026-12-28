---
id: risk-001-provider-refund-outside-tx.m2-gathered
title: "Refunds: 6-month 400 row, owner-fix on a pending read, AC9 list, late-capture age mark"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: done
modules: [projects/ebook-generator/architecture/provider-calls.md, projects/ebook-generator/architecture/deletion-payments.md]
depends_on: [risk-001-provider-refund-outside-tx.m1-gathered]
repo: knowledge-repo
claimed_by:
claimed_at:
branch:
created: 2026-12-27
---

# risk-001-provider-refund-outside-tx.m2-gathered — Refunds: 6-month 400 row, owner-fix on a pending read, AC9 list, late-capture age mark

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered per speed-up (b). Source: `risk-001…m1-gathered` round 1 findings 2-5 (verbatim on that card's §Review).

## Acceptance criteria

- [ ] AC1 — Finding 2 (Medium): errors.md's 6-month 400 has its own row again, ending in the stop, consistent with the stop section.
- [ ] AC2 — Finding 3 (Medium): an `owner-fix` answer to the daily read of a `pending` row cannot leave the owner closing a refund Razorpay still holds.
- [ ] AC3 — Finding 4 (Low): `p4-06` AC9 (or the doc's pointer to it) lists the `:restored:` key, `owner-fix` rows in the sweep, and the daily read of `pending` rows.
- [ ] AC4 — Finding 5 (Low): the age mark's 14-day premise agrees with deletion-payments.md's late renewal capture (RQ7 (f)).
- [ ] AC5 — The suite on `risk-001…m1-gathered` passes; every file ≤300 lines with an exact INDEX.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `projects/ebook-generator/board/done/risk-001-provider-refund-outside-tx.m1-gathered.md` | §Review, the findings; the suite |
| `projects/ebook-generator/architecture/provider-calls.md` | §What each provider answer does, §The stop |

## Out of scope

- Owner answers.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-architecture.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture` (scoped follow-up review)
- Round 1: pending

## Review — outcome: FOLDED into projects/ebook-generator/architecture/known-issues-architecture.md

Folded, not reviewed: its content is in projects/ebook-generator/architecture/known-issues-architecture.md.

## Handoff log

- 2026-12-27 s-Prashants-MacBook-Pro-312bee73: filed from `risk-001…m1-gathered` round 1 findings 2-5.
- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: released to done/ as folded into projects/ebook-generator/architecture/known-issues-architecture.md. folded into known-issues-architecture.md (owner D9, Phase 4 gate 2026-12-29)
