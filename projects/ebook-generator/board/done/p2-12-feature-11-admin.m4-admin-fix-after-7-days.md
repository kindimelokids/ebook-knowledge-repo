---
id: p2-12-feature-11-admin.m4-admin-fix-after-7-days
title: "Feature 11: what a failed admin fix returns after the book's 7 days"
phase: 2
agent: spec-writer
reviewer: reviewer-spec
status: done
modules: []
depends_on: [p2-12-feature-11-admin]
repo: knowledge-repo
severity: Medium
source: p2-12-feature-11-admin review round 1, 2026-12-22 (finding 8)
created: 2026-12-22
---

# p2-12-feature-11-admin.m4-admin-fix-after-7-days — Feature 11: what a failed admin fix returns after the book's 7 days

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

AC26's "returned as F10 and F3 say" is ambiguous after the book's 7 days, where F10 returns open-window rewrite credits and not the book's price (R41, R50), while the owner's Q2 answer says "what was paid returns".

## Acceptance criteria

- [ ] AC1 — AC26 states, for an admin fix after the book's 7 days that ends unfixed, exactly what returns (the book's price, or rewrite credits), traced to Q2 and R41/R50 without contradiction.
- [ ] AC2 — Any choice with more than one real answer is asked of the owner (`spec-interview`), never guessed, and
      recorded on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are not edited here.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `specs/features/feature-11-admin.md` | the criterion to change |
| `specs/SPEC.md` (F11, and F9/F10 where named) | what it must agree with |
| `specs/TRACEABILITY.md` | the R-ids cited |
| `board/done/p2-12-feature-11-admin.md` | round 1 finding 8, and the owner answers |

## Out of scope

- Every other finding of `p2-12`'s round 1.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-spec.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending
- Round 2: pending

## Review — outcome: FOLDED into projects/ebook-generator/specs/features/known-issues-f11.md

Folded, not reviewed: its content is in projects/ebook-generator/specs/features/known-issues-f11.md.

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-6c0b6972: filed by `p2-12-feature-11-admin` (round 1, finding 8, Medium).
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: the owner settled X1 (2026-12-23). `p2-20` changed feature-11 AC26 so that, after every window has ended, a failed admin fix returns nothing automatically. Still open here: the case after the book's 7 days with a rewrite window still open, where AC26 reads "what was paid for it as F10 and F3 say" (p2-20 round 1 finding 6).
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: released to done/ as folded into projects/ebook-generator/specs/features/known-issues-f11.md. folded into known-issues-f11.md (p0f-55 AC4, rule from p0f-55; script p0f-56)
