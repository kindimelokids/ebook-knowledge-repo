---
id: p3-09-theme-reference-case-book.m3-evidence-unit
title: "Reference theme: the unit in the wrap-edge evidence note"
phase: 3
agent: ui-designer
reviewer: reviewer-design
status: done
modules: [projects/ebook-generator/design/book-themes/reference-case-book]
depends_on: [p3-09-theme-reference-case-book.m2-wrap-bleed-edge]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-23T21:06:34+0530
branch: 
created: 2026-12-23
review_round: 1
review_lines: 1
---

# p3-09-theme-reference-case-book.m3-evidence-unit — Reference theme: the unit in the wrap-edge evidence note

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Round 2 of `p3-09-theme-reference-case-book.m2-wrap-bleed-edge` found a Low: style-spec.md:111 says the edge strip was checked "at 4000 dpi"; the check was at 4000 px/pt (about 288,000 dpi).

## Acceptance criteria

- [x] AC1 — style-spec.md:111 gives the check's resolution in the unit it was run at.
- [x] AC2 — Line counts exact.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/ui-designer.md` | role |
| `board/done/p3-09-theme-reference-case-book.m2-wrap-bleed-edge.md` | the finding |
| `projects/ebook-generator/design/book-themes/reference-case-book/style-spec.md` | the note |

## Out of scope

- Anything else.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-design.md`'s checklist on 2026-12-23, 1 items fixed (the unit).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-design`
- Round 1: PASS (0 findings), reviewer-design, 2026-12-23, pinned 1ed4502
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | (none) | | | |
  style-spec.md:111 says 4000 px per pt; no other change; counts exact.
  ```
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed from `p3-09-theme-reference-case-book.m2-wrap-bleed-edge` round 2.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: written by a ui-designer agent, for review. style-spec.md:111 now says 4000 px per pt; 135 lines unchanged.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 1)
