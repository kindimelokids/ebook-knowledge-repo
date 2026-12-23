---
id: p2-12-feature-11-admin.m7-n4-refunded-fix
title: "Feature 11: N4 and a fix of an already-refunded book"
phase: 2
agent: spec-writer
reviewer: reviewer-spec
status: done
modules: []
depends_on: [p2-12-feature-11-admin]
repo: knowledge-repo
severity: Medium
source: p2-12-feature-11-admin review round 2, 2026-12-22 (finding 2)
created: 2026-12-22
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-23T08:45:18+0530
branch: 
review_round: 1
review_lines: 2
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

- [x] AC1 — N4 and AC25 agree on what "ended" means for a fix of an already-refunded book, recorded for `p2-15` to carry into SPEC.md N4 (SPEC.md is not edited here unless this card is taken after `p2-15`).
- [x] AC2 — Any choice with more than one real answer is asked of the owner (`spec-interview`), never guessed, and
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

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-23 as part of `p2-20-spec-reconcile`, 0 items fixed here.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: opened before the card reached review/; graded below
- Round 2: pending
- Round 1: PASS, reviewer-spec, graded inside `p2-20-spec-reconcile`'s rounds 1 and 2 (2026-12-23, pinned 6dc74f8 and ea78130)
  ```
  VERDICT: PASS
  SETTLED by p2-20-spec-reconcile: SPEC N4 and feature-10 AC32 count a failed fix of an already-refunded book as ended, matching feature-11 AC25.
  Both p2-20 reviewers judged this card SETTLED; see board/done/p2-20-spec-reconcile.md.
  ```

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-6c0b6972: filed by `p2-12-feature-11-admin` (round 2, finding 2, Medium).
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: closed as settled by `p2-20-spec-reconcile`, whose reviewers graded it SETTLED in both rounds. No edit was made on this card.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). settled by p2-20
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS: settled by p2-20-spec-reconcile
