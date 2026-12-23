---
id: p2-12-feature-11-admin.m7-n4-refunded-fix
title: "Feature 11: N4 and a fix of an already-refunded book"
phase: 2
agent: spec-writer
reviewer: reviewer-spec
status: in-progress
modules: []
depends_on: [p2-12-feature-11-admin]
repo: knowledge-repo
severity: Medium
source: p2-12-feature-11-admin review round 2, 2026-12-22 (finding 2)
created: 2026-12-22
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-23T08:45:18+0530
branch: 
---

# p2-12-feature-11-admin.m7-n4-refunded-fix — Feature 11: N4 and a fix of an already-refunded book

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

AC25 says a fix of an already-refunded book that ends unfixed returns nothing. N4 still says "100% of accepted orders and fixes end delivered, or refunded (credits returned, or the per-book refund issued)". When p2-15 carries Q13 into SPEC, N4 needs to say that this case also counts as ended.

## Acceptance criteria

- [ ] AC1 — N4 and AC25 agree on what "ended" means for a fix of an already-refunded book, recorded for `p2-15` to carry into SPEC.md N4 (SPEC.md is not edited here unless this card is taken after `p2-15`).
- [ ] AC2 — Any choice with more than one real answer is asked of the owner (`spec-interview`), never guessed, and
      recorded on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are not edited here.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `specs/features/feature-11-admin.md` | the criterion to change |
| `specs/SPEC.md` (F11, and F9/F10 where named) | what it must agree with |
| `specs/TRACEABILITY.md` | the R-ids cited |
| `board/done/p2-12-feature-11-admin.md` | round 2 finding 2, and the owner answers |

## Out of scope

- Every other finding of `p2-12`'s rounds 1 and 2.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-spec.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending
- Round 2: pending

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-6c0b6972: filed by `p2-12-feature-11-admin` (round 2, finding 2, Medium).
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: claimed.
