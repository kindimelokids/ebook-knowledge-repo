---
id: p2-09-feature-08-library.f1-print-interior-covers.m1-feature-12-print-covers
title: "Feature 12: the print-ready PDF no longer holds the front and back covers (D3)"
phase: 2
agent: spec-writer
status: done
modules: []
depends_on: [p2-09-feature-08-library.f1-print-interior-covers]
repo: knowledge-repo
severity: Medium
source: review of p2-09-feature-08-library.f1-print-interior-covers round 1, 2026-12-22 (finding 1, Medium)
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-23T08:45:11+0530
branch: 
created: 2026-12-22
review_round: 1
review_lines: 2
---

# p2-09-feature-08-library.f1-print-interior-covers.m1-feature-12-print-covers — Feature 12: the print-ready PDF no longer holds the front and back covers (D3)

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Under feature-08's D3 the print interior has a title page and a blank page where the screen PDF has the front and back covers; the covers are only on the wrap cover. Feature-12 AC14 still names "front cover, back cover" among the print-ready PDF's pages that must be in the book's language, and the f1 card's note for p2-15 named feature-12 only for the side of the Urdu wrap cover's front.

## Acceptance criteria

- [x] AC1 — Feature-12's language criteria name the print wrap cover (front, spine, back) and the print interior's title page instead of covers inside the print-ready PDF, or the need is recorded for `p2-15` with the exact change.
- [x] AC2 — Which side of the wrap cover the front is on for Urdu (binding on the right) is stated, from an owner answer or "owner-delegated".

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `specs/features/feature-08-library.md` AC15, AC18, Open questions D3 | the rule |
| `specs/features/feature-12-languages.md` AC14, AC17 | the file to change |

## Out of scope

- Anything else in the f1 card's review; each finding has its own card. SPEC.md itself (`p2-15` carries answers in).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-23 as part of `p2-20-spec-reconcile`, 0 items fixed here.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: opened before the card reached review/; graded below
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)
- Round 1: PASS, reviewer-spec, graded inside `p2-20-spec-reconcile`'s rounds 1 and 2 (2026-12-23, pinned 6dc74f8 and ea78130)
  ```
  VERDICT: PASS
  SETTLED by p2-20-spec-reconcile: feature-12 AC14 puts the covers on the wrap and the title page in the interior (X7); an Urdu wrap runs front, spine, back from left to right, from owner answer 1.
  Both p2-20 reviewers judged this card SETTLED; see board/done/p2-20-spec-reconcile.md.
  ```

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-5d7be287: filed from `p2-09-feature-08-library.f1-print-interior-covers` round 1 (finding 1). No card waits for it.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: closed as settled by `p2-20-spec-reconcile`, whose reviewers graded it SETTLED in both rounds. No edit was made on this card.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). settled by p2-20
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS: settled by p2-20-spec-reconcile
