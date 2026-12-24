---
id: p4-17-adr-sign-in.m2-gathered
title: "Sign-in ADR: gathered Lows and the markPaid hand-back"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: done
modules: [projects/ebook-generator/adr/0007-sign-in.md, projects/ebook-generator/adr/INDEX.md]
depends_on: [p4-17-adr-sign-in.m1-round-1-mediums]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-25T01:21:39+0530
branch: 
created: 2026-12-24
review_round: 1
review_lines: 1
---

# p4-17-adr-sign-in.m2-gathered — Sign-in ADR: gathered Lows and the markPaid hand-back

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered per speed-up (b). Source: `p4-17-adr-sign-in.m1-round-1-mediums` round 1 (quoted on its card).

## Acceptance criteria

- [x] AC1 — Findings 2-4 of `p4-17-adr-sign-in.m1-round-1-mediums`'s round 1 are closed: 0007's Follow-ups hand 'billing calls markPaid on a pack' to the module map and p4-18; the retry count is stated against the midnight-IST reset; 'makes no account' is marked the author's inference.
- [x] AC2 — OQ1 still equals ADR 0008's OQ2 word for word; ≤300 lines; INDEX exact.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited |
| `projects/ebook-generator/board/done/p4-17-adr-sign-in.m1-round-1-mediums.md` | the findings |
| `projects/ebook-generator/adr/0007-sign-in.md` | the ADR |

## Out of scope

- Owner answers (OQ3 stays a question).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist (ADR card; cost model for the retry count; module map, schema, prototype n/a) on 2026-12-25, 1 item fixed (the `markPaid` hand-off also put on the Constraints map bullet, so Follow-ups' pointer resolves).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: PASS (0 Critical, 0 High, 0 Medium, 1 Low), reviewer-architecture, 2026-12-25, pinned 77c8148
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Low | 0007:199 | Follow-ups line terser ("a test", no "(Constraints)" pointer); the facts stay at :190-191; concrete failure: none |
  Findings 2-4 closed; retry count correct, parts table and ₹2,000 unchanged; OQ1 = 0008 OQ2; 300 lines, INDEX exact.
  ```
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: filed from `p4-17-adr-sign-in.m1-round-1-mediums`'s round 1.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9 (architect): m1 round-1 findings 2-4 closed in `adr/0007-sign-in.md`: `markPaid` on a pack in Constraints and handed to the module map and 0008's Follow-ups (p4-18); retries one per IST day its 3 days touch, at most 4; 'makes no account' marked the author's reading. OQ1 = 0008 OQ2 (worktree and master); 300 lines; INDEX row 300; `.f2` regression check PASS.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: written by a architect agent, for review. markPaid on a pack handed to the map and 0008; retries at most 4 against the midnight-IST reset; E7 'no account' marked the author's reading; OQ1 = 0008 OQ2.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: PASS. The Low names no failure and loses no fact (the reviewer says so); recorded here, not carded.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 1)
