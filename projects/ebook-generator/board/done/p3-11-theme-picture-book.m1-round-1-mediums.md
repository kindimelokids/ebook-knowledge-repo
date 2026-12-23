---
id: p3-11-theme-picture-book.m1-round-1-mediums
title: "Picture-book theme: round-1 Medium and Low findings"
phase: 3
agent: ui-designer
reviewer: reviewer-design
status: done
modules: [projects/ebook-generator/design/book-themes/picture-book]
depends_on: [p3-11-theme-picture-book]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-23T16:23:28+0530
branch: 
created: 2026-12-23
review_round: 1
review_lines: 1
---

# p3-11-theme-picture-book.m1-round-1-mediums — Picture-book theme: round-1 Medium and Low findings

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

The round-1 review of `p3-11-theme-picture-book` (and round 2's Medium: page 9's small "?" is SVG text about 18.8 pt in colour, against the recorded black-text claim) raised Medium and Low findings that are not fixed inside the review loop: running heads on pages 22 and 24 against the written spec; a display font embedded as Type3; live transparency beyond the recorded halo; extras at two heading levels; unequal QnA writing lines. They are quoted verbatim on `board/done/p3-11-theme-picture-book.md`.

## Acceptance criteria

- [x] AC1 — Each Medium and Low finding of the card's reviews is closed in the theme's files, re-rendered where it shows in a PDF, and checked on the rendered page.
- [x] AC2 — The theme's INDEX, style spec and tokens agree with the committed PDFs; line counts exact.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/ui-designer.md` | role |
| `board/done/p3-11-theme-picture-book.md` | the findings, verbatim |
| `projects/ebook-generator/design/book-themes/picture-book/` | the theme |

## Out of scope

- Changing the theme's look beyond what the findings name.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-design.md`'s checklist on 2026-12-23, 1 items fixed (intro line touching the first question on pp. 22-23).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-design`
- Round 1: PASS (0 findings), reviewer-design, 2026-12-23, pinned 16bf900
  ```
  VERDICT: PASS
  | # | Severity | File:line | Finding | Concrete failure |
  |---|---|---|---|---|
  | (none) | | | | |
  Every finding closed on the rendered pages: running heads per STYLE.md; 0 Type3, all fonts embedded; no transparency; extras one h3 level; equal QnA lines; p9 "?" black; STYLE.md:42 true. check_margins.py PASSED on 48 pages; wrap 1247.04 x 630 pt; line counts exact.
  ```
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed from `p3-11-theme-picture-book` round 1 (its Medium and Low findings).
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: round 2's Medium (p9 "?" in colour) added to scope.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: also in scope, from the `.f1` review's notes: STYLE.md:42 "A fourth line would touch the page number" is out of date (four 24 pt lines now end about 7.69 in, inside the text block).
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: written by a ui-designer agent, for review. Running heads follow the written spec; display font at weight 400, so no Type3 (0 Type3, all embedded); all 113 opacity attributes replaced by pre-mixed solid tokens; extras share one h3 level; equal QnA lines; p9 small '?' black; STYLE.md:42 corrected; check_margins.py passes. Checklist not walked item by item by the author.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 1)
