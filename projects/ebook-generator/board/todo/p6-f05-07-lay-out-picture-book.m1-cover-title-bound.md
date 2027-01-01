---
id: p6-f05-07-lay-out-picture-book.m1-cover-title-bound
title: "A picture book's cover title and subtitle stay above the cover picture, or are reported as an overflow"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/modules/render, ebook-app/src/modules/layout, ebook-app/test/render-picture.test.ts, ebook-app/test/layout-picture.test.ts]
depends_on: [p6-f05-07-lay-out-picture-book.f1-worksheet-item-text]
repo: ebook-app
severity: Medium
source: p6-f05-07-lay-out-picture-book round 1, finding 2 (Medium), 2027-01-02
created: 2027-01-02
milestone: C
---

# p6-f05-07-lay-out-picture-book.m1-cover-title-bound — Cover title bound

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Source: `p6-f05-07-lay-out-picture-book` round 1, finding 2, verbatim:

> | 2 | Medium | `book.typ` `picture-cover` | The cover's title and subtitle have no bound and report no overflow. | "The Little Elephant Who Could Not Sleep" (39 characters, a realistic title) sets 3 lines at 54 pt. The black 20 pt subtitle and the pill then sit on the cover picture, and `overflows` is `[]`. A 68-character title runs the title itself onto the picture, also unreported. The plan lists only story-page boxes, and no other type reports cover overflow either. Follow-up card. |

The picture cover draws the title (54 pt, at most as wide as the page less `--m-cover` each side), the subtitle and the author's pill
from the top, over a picture that fills the lower 5.35 in. Nothing bounds them: a realistic three-line title puts the subtitle and the
pill on the picture, and a longer one puts the title itself there, with `overflows` empty, so generation never rewrites it.

## Acceptance criteria

- [ ] AC1 — Given a picture book whose cover title, subtitle and pill do not fit above the cover picture (8.5 in less 5.35 in, less
  `--m-cover` at the top and `--sp-3` above the picture), when it is rendered, then `overflows` lists it once, against a place the
  book model names for the cover's title (agreed with `p6-f05-09`'s mapping: the string `cover.title` or an object it maps), with
  `neededPt` and `boxPt`, and the words are clipped to the room, never drawn on the picture. A real-engine test with "The Little
  Elephant Who Could Not Sleep" (three lines at 54 pt) and a 68-character title.
- [ ] AC2 — Given the sample's cover ("Pip and the Big Red Kite" with its subtitle), then nothing is reported and the page is drawn as
  today (the `p6-f05-07` tests pass unchanged).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `ebook-app/src/modules/render/adapters/typst/book.typ` (`picture-cover`, `fixed-box`, `held`) | the cover and the overflow marks |
| `ebook-app/src/modules/render/render.ts` (`overflowsOf`, `STORY_PLACE`) | which places a mark may name |
| `ebook-app/test/render-picture.test.ts` | the tests |
| `projects/ebook-generator/design/book-themes/picture-book/sample-screen.html` (`.cover`) | the cover's lengths |

The real-engine tests need Typst 0.15.1 and the theme fonts (`RENDER_TYPST_PATH`, `RENDER_FONT_DIR`); no agent installs them.

## Out of scope

- The other types' covers, which report no overflow either (a card per type if wanted).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`. Author: `implementer`.
- Round 1: pending
- Round 2: pending — fresh

## Handoff log

- 2027-01-02 s-Prashants-MacBook-Pro-54179e75: filed from `p6-f05-07-lay-out-picture-book` round 1, finding 2 (Medium), by the
  coordinator's instruction (follow-up card, `review-loop.md` §Follow-up cards). Not claimed.
