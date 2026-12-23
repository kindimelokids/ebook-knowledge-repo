---
id: p3-10-theme-how-to-guide.m2-scan-exceptions-wording
title: "How-to theme: the raw-value scan's stated exceptions"
phase: 3
agent: ui-designer
reviewer: reviewer-design
status: done
modules: [projects/ebook-generator/design/book-themes/how-to-guide]
depends_on: [p3-10-theme-how-to-guide.m1-round-1-mediums]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-23T20:45:34+0530
branch: 
created: 2026-12-23
review_round: 1
review_lines: 1
---

# p3-10-theme-how-to-guide.m2-scan-exceptions-wording — How-to theme: the raw-value scan's stated exceptions

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Round 2 of `p3-10-theme-how-to-guide.m1-round-1-mediums` found a Low: INDEX.md:69 and tokens.md:143 name only `100%` and `flex:1` as the scan's exceptions, but it also leaves unitless `0` and `1fr`.

## Acceptance criteria

- [x] AC1 — INDEX.md and tokens.md name every value the scan leaves and why none is a design value.
- [x] AC2 — Line counts exact.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/ui-designer.md` | role |
| `board/done/p3-10-theme-how-to-guide.m1-round-1-mediums.md` | the finding |
| `projects/ebook-generator/design/book-themes/how-to-guide/` | the theme |

## Out of scope

- Anything else.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-design.md`'s checklist on 2026-12-23, 1 items fixed (the scan's exceptions named in full).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-design`
- Round 1: PASS (0 Critical, 0 High, 1 Low), reviewer-design, 2026-12-23, pinned f76ecff
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Low | INDEX.md:69; tokens.md:143 | the reason for unitless 0 says "no margin or padding" but the scan also leaves left:0, border-top:0 and border-radius:0 |
  ```
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed from `p3-10-theme-how-to-guide.m1-round-1-mediums` round 2.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: written by a ui-designer agent, for review. INDEX.md:69 and tokens.md:143 name 100%, flex:1, 1fr and unitless 0 with reasons; no render change.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: PASS; the Low filed as `p3-10-theme-how-to-guide.m3-zero-reason`.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 1)
