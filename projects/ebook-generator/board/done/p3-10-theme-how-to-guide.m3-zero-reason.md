---
id: p3-10-theme-how-to-guide.m3-zero-reason
title: "How-to theme: the reason for unitless 0"
phase: 3
agent: ui-designer
reviewer: reviewer-design
status: done
modules: [projects/ebook-generator/design/book-themes/how-to-guide]
depends_on: [p3-10-theme-how-to-guide.m2-scan-exceptions-wording]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-23T21:06:27+0530
branch: 
created: 2026-12-23
review_round: 1
review_lines: 1
---

# p3-10-theme-how-to-guide.m3-zero-reason — How-to theme: the reason for unitless 0

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Round 1 of `p3-10-theme-how-to-guide.m2-scan-exceptions-wording` found a Low: the stated reason for unitless 0 covers only margin and padding; left:0, border-top:0 and border-radius:0 remain unexplained.

## Acceptance criteria

- [x] AC1 — The reason given for unitless 0 covers every use the scan leaves.
- [x] AC2 — Line counts exact.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/ui-designer.md` | role |
| `board/done/p3-10-theme-how-to-guide.m2-scan-exceptions-wording.md` | the finding |
| `projects/ebook-generator/design/book-themes/how-to-guide` | the output |

## Out of scope

- Anything else.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-design.md`'s checklist on 2026-12-23, 1 items fixed (the 0 reason).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-design`
- Round 1: PASS (0 findings), reviewer-design, 2026-12-23, pinned f14a443
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | (none) | | | |
  The reviewer's own scan leaves unitless 0 on margin, padding, left, border-top, border-radius; the stated reason covers all; counts exact.
  ```
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed from `p3-10-theme-how-to-guide.m2-scan-exceptions-wording` round 1.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: written by a ui-designer agent, for review. INDEX.md:69 and tokens.md:143: unitless 0 means no offset, margin, padding, border width or corner radius; counts unchanged.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 1)
