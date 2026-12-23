---
id: p3-09-theme-reference-case-book.m2-wrap-bleed-edge
title: "Case-book theme: the wrap cover's bleed painted to the file edge"
phase: 3
agent: ui-designer
reviewer: reviewer-design
status: done
modules: [projects/ebook-generator/design/book-themes/reference-case-book]
depends_on: [p3-09-theme-reference-case-book.m1-round-1-low]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-23T20:45:27+0530
branch: 
created: 2026-12-23
review_round: 2
review_lines: 1
---

# p3-09-theme-reference-case-book.m2-wrap-bleed-edge — Case-book theme: the wrap cover's bleed painted to the file edge

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

The review of `p3-09-theme-reference-case-book.m1-round-1-low` found a Low: the wrap cover's own page box rounds to 859.92 pt, so its bottom 0.24 pt is unpainted, against style-spec.md:110's bleed to all four edges. It sits in the outer bleed and is trimmed off.

## Acceptance criteria

- [x] AC1 — The wrap cover's ground runs to the PDF's edge on all four sides, checked at 300 dpi on a contrasting ground.
- [x] AC2 — INDEX line counts exact.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/ui-designer.md` | role |
| `board/done/p3-09-theme-reference-case-book.m1-round-1-low.md` | the finding |
| `projects/ebook-generator/design/book-themes/reference-case-book/` | the theme |

## Out of scope

- Anything else.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-design.md`'s checklist on 2026-12-23, 0 items fixed (none).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-design`
- Round 1: FAIL (1 High), reviewer-design, 2026-12-23, pinned 16913d8
  ```
  VERDICT: FAIL
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | High | wrap-cover.html:63,162 (wrap-cover.pdf); style-spec.md:111; AC1 | the ground stops 0.21 pt short of the right edge: Chrome snaps --wrap-w (1617.28 px) to 1617 px; at 300 dpi on magenta the last column is ~12% navy and both right corners magenta. Top, bottom and left reach the edge. AC1 is ticked but false for the right side |
  The bottom edge, the finding in scope, is closed; interior PDFs byte-identical; line counts exact. The reviewer notes the effect is Low-sized but it fails the card's only AC.
  ```
Fixes before round 2:

| Finding | Fix |
|---|---|
| 1 (High) | `@page` set to Chrome's own 1/300 in page size (MediaBox unchanged, 1212.96 x 859.92 pt); html/body painted navy and `.wrap` given a bleed-wide navy box-shadow, which paints past the snapped fills without shrinking the page; the wrap box keeps its exact size, so panel positions are unchanged. Measured on magenta: depth 0 navy on all four sides at 300 dpi (5054 x 3583, rounded up); 0.0 pt short on each side at 100 px/pt; 0 non-ground pixels in 0.05 pt strips at 4000 px/pt and in corner patches. Interior HTML byte-identical. |

No Medium or Low findings.

- Round 2: PASS (0 Critical, 0 High, 1 Low), reviewer-design, 2026-12-23, pinned 4d7f3d7
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Low | style-spec.md:111 | evidence note says "4000 dpi"; the check was at 4000 px/pt (about 288,000 dpi) |
  Round-1 High fixed: at 300 dpi rounded up (5054 x 3583) on magenta, edge rows/columns 0-2 and corners all navy; 0.05 pt strips at 4000 px/pt clean; strip.swift 0.0 pt short on all sides. Render matches the previous commit except the old strip, so panels unchanged; MediaBox and page count unchanged; interior untouched; rebuild reproduces byte-identically; line counts exact.
  ```

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed from `p3-09-theme-reference-case-book.m1-round-1-low` round 1.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: written by a ui-designer agent, for review. Chrome rounds the PDF page up to a 1/300 in step, leaving a 0.24 pt unpainted strip; the wrap now takes the rounded size from --wrap-w/--wrap-h. At 300 dpi the outer two pixel rows and columns on all four sides are the ground colour. The rounding rule is UNVERIFIED for other renderers (Phase 4).
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to in-progress/. round 1 FAIL; fixing
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: round 1 FAIL; the author fixed the right-edge strip.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 2). round-1 fixes made; round 2 next
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: round 2 PASS. The Low (a unit in one evidence note, dpi for px/pt) is recorded here and not carded: it changes no output and the check it describes was graded on the render; it is noted for the theme's next card.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 2)
