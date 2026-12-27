---
id: p3-10-theme-how-to-guide.m1-round-1-mediums
title: "How-to theme: round-1 Medium and Low findings"
phase: 3
agent: ui-designer
reviewer: reviewer-design
status: done
modules: [projects/ebook-generator/design/book-themes/how-to-guide]
depends_on: [p3-10-theme-how-to-guide]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-23T16:23:21+0530
branch: 
created: 2026-12-23
review_round: 2
review_lines: 1
---

# p3-10-theme-how-to-guide.m1-round-1-mediums — How-to theme: round-1 Medium and Low findings

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

The round-1 review of `p3-10-theme-how-to-guide` raised Medium and Low findings that are not fixed inside the review loop: the answer-key running head against the written rule; the wrap's front safe area measured from the bleed edge, with an unbalanced subtitle; the print-only barcode block on the screen back cover; an unused token and a raw line-height; the extras label; Charter Italic missing from the font list; mixed apostrophes. They are quoted verbatim on `board/done/p3-10-theme-how-to-guide.md`.

## Acceptance criteria

- [x] AC1 — Each Medium and Low finding of the card's reviews is closed in the theme's files, re-rendered where it shows in a PDF, and checked on the rendered page.
- [x] AC2 — The theme's INDEX, style spec and tokens agree with the committed PDFs; line counts exact.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/ui-designer.md` | role |
| `board/done/p3-10-theme-how-to-guide.md` | the findings, verbatim |
| `projects/ebook-generator/design/book-themes/how-to-guide/` | the theme |

## Out of scope

- Changing the theme's look beyond what the findings name.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-design.md`'s checklist on 2026-12-23, 7 items fixed (findings 2-8, one each).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-design`
- Round 1: FAIL (1 High), reviewer-design, 2026-12-23, pinned 9835cd5
  ```
  VERDICT: FAIL
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | High | sample-wrap-cover.html:67, :15; INDEX.md:69; tokens.md:64 | round-1 finding 5 left open in the wrap file: raw line-height 1 outside :root and --lh-solid not declared, while INDEX claims a three-file script check (the reviewer notes it does not render; graded High because the card's only AC is unmet) |
  The other six findings closed on the rendered pages; no regression.
  ```
Fixes before round 2:

| Finding | Fix |
|---|---|
| 1 (High) | sample-wrap-cover.html declares `--lh-solid:1` in :root and `.chead .num` uses it (the rule is dead in the wrap, kept so the token block matches); the raw-value scan now also catches unitless line-height and weights, run on all three files: only `100%` and `flex:1` remain, named as exceptions in INDEX.md and tokens.md; wrap PDF re-rendered to a copy, byte-identical, so not replaced |

- Round 2: PASS (0 Critical, 0 High, 1 Low), reviewer-design, 2026-12-23, pinned 298ef8c
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Low | INDEX.md:69; tokens.md:143 | the scan's stated exceptions omit unitless 0 and 1fr, which it also leaves |
  Round-1 High fixed: no raw value outside :root in any of the three files; --lh-solid declared in all three; re-rendered PDFs pixel-identical; line counts exact.
  ```

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed from `p3-10-theme-how-to-guide` round 1 (its Medium and Low findings).
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: written by a ui-designer agent, for review. p24 head is the book title; wrap front text 0.5 in inside trim, balanced subtitle; no barcode block on the screen back cover; --fs-ch-num removed, --lh-solid added; extras headings carry no label (author's choice over 'Chapter n'); Charter Italic listed; curly apostrophes. Print rules held; interior p2-24 pixel-identical to screen.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to in-progress/. round 1 FAIL; fixing the High findings
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: round 1 FAIL; the author fixed finding 1.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 2). round-1 fix made
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: round 2 PASS; finding 1 filed as `p3-10-theme-how-to-guide.m2-scan-exceptions-wording`.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 2)
