---
id: p3-11-theme-picture-book.f1-page-number-clear-of-text
title: "Picture-book theme: page number clear of the text block and the worksheet card"
phase: 3
agent: ui-designer
status: done
modules: [projects/ebook-generator/design/book-themes/picture-book]
depends_on: []
repo: knowledge-repo
severity: High
parent: p3-11-theme-picture-book
depth: 1
source: review of p3-11-theme-picture-book round 2, 2026-12-23
created: 2026-12-23
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-23T16:12:41+0530
branch: 
review_round: 1
review_lines: 1
---

# p3-11-theme-picture-book.f1-page-number-clear-of-text — fix surviving finding: page-number-clear-of-text

## INDEX
1. [The finding, verbatim](#the-finding-verbatim) — the contract
2. [Reproduction](#reproduction)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## The finding, verbatim

Paste the reviewer's row and its concrete failure from `p3-11-theme-picture-book`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

> | 1 | High | sample-print-interior.html:82 and :166 (also sample-screen.html:82, :166); STYLE.md:60; INDEX.md:38, :41 | The fix for round-1 finding 2 creates a new collision. The page number moved from `bottom: var(--sp-3)` (0.24 in) to `bottom: var(--m-edge)` (0.5 in), and its 14pt box now covers 0.50 to 0.69 in from the bottom. The text block ends at `--m-bottom` 0.6 in, so on every page from 5 to 24 the page number sits 0.09 in inside the text block. On page 21 the page number now prints on the worksheet card. Measured at 300 dpi on the print interior (the screen PDF is the same): the cream card (#FFF4DC) runs to 0.56 in from the bottom trim and 0.69 in from the right trim, and the "21" glyphs sit 0.52 to 0.68 in from the bottom and 0.63 to 0.82 in from the right, on top of the card. The card also breaks the theme's own 0.6 in bottom margin. INDEX.md:38 and :41 say margins held on every page after the re-render, and page 21 contradicts that (AC4). | Every picture book with a worksheet ordered prints its "Let's talk and play" page number over the worksheet card. Any generated extras or contents page that fills the text block, which happens with realistic content (AC7 lets contents run on; page 22's Q5 options already wrap to 7.53 in), prints its page number over text. A Phase 4 build that copies these tokens reproduces this on every such page. |

## Reproduction

```sh
render sample-print-interior.html to PDF with headless Chrome (p3brief.md's command), rasterise page 21 at 300 dpi,
and measure the bottom of the text block and of every box (the worksheet card) against the top of the page-number glyphs
```

Observed 2026-12-23: "21" sits 0.52 to 0.68 in from the bottom trim, on top of the worksheet card, which runs to 0.56 in; on pages 5 to 24 the page-number box overlaps the text block (ends 0.6 in) by 0.09 in.

## Acceptance criteria

- [x] AC1 — Given the input in the reproduction, when it is run, then the defect
      is gone — shown by that same reproduction now producing a page number whose ink is at least 0.5 in from the trim and wholly outside the text block and every box, on every page 5 to 24 of both PDFs, with the text block's bottom margin and the page-number band stated as tokens that add up (no overlap by construction).
- [x] AC2 — The **class** is addressed, not only this instance: state where else
      this shape occurs and what was found.
- [x] AC3 — A regression check fails without the fix.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/design/book-themes/picture-book/` (sample-print-interior.html, sample-screen.html, STYLE.md, tokens.md, INDEX.md) | the defect |
| `projects/ebook-generator/specs/features/feature-08-library.md` | AC18, the 0.5 in margin |
| `projects/ebook-generator/board/done/p3-11-theme-picture-book.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-design.md`'s checklist (two kinds: the themed-document checklist and this fix card's AC1-AC3) on 2026-12-23, 5 items fixed (page-number band, running-head band, worksheet card overrun, p22 MCQ overrun, additive margin tokens).

## Review

- Reviewer agent: `reviewer-design`
- Round 1: PASS (0 findings), reviewer-design, 2026-12-23, pinned 17eb1d3
  ```
  VERDICT: PASS
  | # | Severity | File:line | Finding | Concrete failure |
  |---|---|---|---|---|
  | (none) | | | No Critical, High, Medium or Low finding. | |
  Page-number ink 0.523-0.677 in from the bottom trim on pages 5-24 of both PDFs; p21 card ends 0.810 in from the bottom, 0.133 in clear of "21"; check_margins.py PASSED on the committed files, FAILED on --old (88) and on the parent's pre-fix HTML (84, including the p21 overprint).
  ```
- Round 2: pending — fresh

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: created by split.sh from p3-11-theme-picture-book round 2 (depth 1).
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: fixed by the theme's ui-designer agent. Top and bottom margins = --m-edge 0.5 + --band-h 0.2 + --band-gap 0.1 = 0.8 in (author's choice, not the spec's); head and number in their own bands outside the text block. Regression check source/check_margins.py: PASSED on the new tokens (47 page rows), FAILED with 88 problems on --old; re-run by the orchestrator with the same result. AC2 sweep: running head had the same defect (fixed); worksheet card and p22 MCQs overran the bottom margin (fixed); side margins and covers clear.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 1)
