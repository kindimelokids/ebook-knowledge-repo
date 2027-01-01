---
id: p6-f05-07-lay-out-picture-book.m3-cosmetic-mutant-tests
title: "Tests for the picture book's cosmetic details that mutants left green"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/test/render-picture.test.ts, ebook-app/test/helpers/picture-book.ts]
depends_on: [p6-f05-07-lay-out-picture-book.f1-worksheet-item-text]
repo: ebook-app
severity: Medium
source: p6-f05-07-lay-out-picture-book round 1, finding 7 (Medium), 2027-01-02
created: 2027-01-02
milestone: side
---

# p6-f05-07-lay-out-picture-book.m3-cosmetic-mutant-tests — Picture book cosmetic tests

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Source: `p6-f05-07-lay-out-picture-book` round 1, finding 7, verbatim:

> | 7 | Medium | `book.typ` picture functions | Cosmetic mutants that survive: (B) the pill ignores `--byline-top`; (F) 1 writing line instead of 2; (G) the write-item ring; (N) the frame border; (O) the contents gap before the extras; (S) the sketch box always drawn; (T) the choose-item rings. | Any of these can regress with the suite green. Follow-up test card. |

Each of these details can regress with `layout-picture` and `render-picture` green. The card adds tests only; a detail a test shows
to be wrong against the sample is a bug card, not fixed here.

## Acceptance criteria

- [ ] AC1 — A real-engine test fails for each of the round's surviving cosmetic mutants, shown by applying each one line at a time and
  restoring it: (B) the cover pill ignores `--byline-top` (3.05 in from the top when the title and subtitle leave room); (F) each
  question has 2 writing lines, not 1; (G) a write item ends with one ring; (N) the story frame's border is drawn; (O) the contents leave
  `--sp-3` before the unnumbered rows; (S) the sketch box is drawn only when an item asks for a drawing; (T) each choose option follows a
  ring. Each mutant and the test that kills it is listed in the card's Pre-flight.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `ebook-app/src/modules/render/adapters/typst/book.typ` (the picture functions) | what the mutants change |
| `ebook-app/test/render-picture.test.ts`, `ebook-app/test/helpers/picture-book.ts` | the tests and fixtures |
| `projects/ebook-generator/design/book-themes/picture-book/sample-screen.html` | the sample's lengths |

The real-engine tests need Typst 0.15.1 and the theme fonts (`RENDER_TYPST_PATH`, `RENDER_FONT_DIR`); no agent installs them.

## Out of scope

- Any change to `book.typ`.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`. Author: `implementer`.
- Round 1: pending
- Round 2: pending — fresh

## Handoff log

- 2027-01-02 s-Prashants-MacBook-Pro-54179e75: filed from `p6-f05-07-lay-out-picture-book` round 1, finding 7 (Medium), by the
  coordinator's instruction (follow-up card, `review-loop.md` §Follow-up cards). Not claimed.
