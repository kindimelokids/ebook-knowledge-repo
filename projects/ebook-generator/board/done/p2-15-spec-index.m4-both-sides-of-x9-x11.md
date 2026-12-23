---
id: p2-15-spec-index.m4-both-sides-of-x9-x11
title: "p2-15: SIGN-OFF.md §3 names only one side's edits for X5, X9 and X11"
phase: 2
agent: spec-writer
reviewer: reviewer-spec
status: done
modules: []
depends_on: [p2-15-spec-index]
repo: knowledge-repo
severity: Medium
source: p2-15-spec-index review round 2, 2026-12-23 (finding 1)
created: 2026-12-23
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-23T08:45:24+0530
branch: 
review_round: 1
review_lines: 2
---

# p2-15-spec-index.m4-both-sides-of-x9-x11 — p2-15: SIGN-OFF.md §3 names only one side's edits for X5, X9 and X11

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

For X9 and X11 (and X5), SIGN-OFF.md §3 lists the feature-file edits only for the recommended option: X9 names feature-04 AC7 and D3 but not feature-02 AC23 or feature-03 AC10; X11 names feature-10 AC13 but not feature-04 AC2, AC3 or D4; X5 names feature-04 AC3 but not feature-10 AC13 or D1. X1 and X2 name both sides. p2-20 AC3 allows no other criterion to change, so a non-recommended pick would leave the contradiction in place. p2-20 must read this card before it starts.

## Acceptance criteria

- [x] AC1 — §3 names the criteria on both sides of X5, X9 and X11, each "as X<n> settles".
- [x] AC2 — Every other §2 row is checked the same way.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `specs/SIGN-OFF.md` | named in the goal |
| `board/todo/p2-20-spec-reconcile.md` | named in the goal |
| `board/done/p2-15-spec-index.md` | round 2 finding 1 |

## Out of scope

- Every other finding of `p2-15`'s reviews. Behaviour in SPEC.md and feature-file criteria (that is `p2-20`).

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
  SETTLED by p2-20-spec-reconcile: moot: the owner took the recommended option on every §2 row (2026-12-23), so §3 already names the edits for the side chosen.
  Both p2-20 reviewers judged this card SETTLED; see board/done/p2-20-spec-reconcile.md.
  ```

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed from `p2-15-spec-index` round 2 (finding 1, Medium).
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: moot once the owner took the recommended option on every §2 row (2026-12-23); `p2-20` no longer depends on it. Close it with a pointer to `p2-20`.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: closed as settled by `p2-20-spec-reconcile`, whose reviewers graded it SETTLED in both rounds. No edit was made on this card.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). settled by p2-20
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS: settled by p2-20-spec-reconcile
