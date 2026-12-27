---
id: p2-08-feature-07-editor.m6-disclaimer-wording-version
title: "Feature 07: whose disclaimer wording an edited version carries"
phase: 2
agent: spec-writer
status: done
modules: []
depends_on: [p2-08-feature-07-editor]
repo: knowledge-repo
severity: Medium
source: review of p2-08-feature-07-editor round 2, 2026-12-22 (finding 2, Medium)
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-23T08:45:04+0530
branch: 
created: 2026-12-22
review_round: 1
review_lines: 2
---

# p2-08-feature-07-editor.m6-disclaimer-wording-version — Feature 07: whose disclaimer wording an edited version carries

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

AC15 says the new version keeps the disclaimer page "with the admin's wording", which is ambiguous once the admin has changed it (R13): V's wording, or the wording at save time. Example from the review: the admin corrects the medical disclaimer, then a user saves an edit to an older version.

## Acceptance criteria

- [x] AC1 — The owner chooses (spec-interview, or "owner-delegated" if the owner has delegated) which wording an edited or rewritten version carries; AC15 states it, traced to that answer, and the answer is recorded on this card for `p2-15`.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `specs/features/feature-07-editor.md` | the file to change |
| `specs/SPEC.md` F7 | the flow |
| `specs/TRACEABILITY.md` | the requirements |

## Out of scope

- Anything else in `p2-08`'s review; each finding has its own card. SPEC.md itself (`p2-15` carries answers in).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-23 as part of `p2-20-spec-reconcile`, 0 items fixed here.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: opened before the card reached review/; graded below
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)
- Round 1: PASS, reviewer-spec, graded inside `p2-20-spec-reconcile`'s rounds 1 and 2 (2026-12-23, pinned 6dc74f8 and ea78130)
  ```
  VERDICT: PASS
  SETTLED by p2-20-spec-reconcile: feature-07 AC15 now says the wording in force when the book was ordered, traced to feature-04 D2 (kept by the owner 2026-12-23).
  Both p2-20 reviewers judged this card SETTLED; see board/done/p2-20-spec-reconcile.md.
  ```

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-2e1539d7: filed from `p2-08` round 2 (finding 2). No card waits for it.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: closed as settled by `p2-20-spec-reconcile`, whose reviewers graded it SETTLED in both rounds. No edit was made on this card.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). settled by p2-20
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS: settled by p2-20-spec-reconcile
