---
id: p6-f05-07-lay-out-picture-book.m2-chalkboard-regular-pin
title: "The picture book's story face is Chalkboard SE Regular, as the approved sample's, not Light"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/modules/layout, ebook-app/src/modules/render, ebook-app/test/render-picture.test.ts, ebook-app/test/layout-picture.test.ts]
depends_on: [p6-f05-07-lay-out-picture-book.f1-worksheet-item-text]
repo: ebook-app
severity: Medium
source: p6-f05-07-lay-out-picture-book round 1, finding 4 (Medium), 2027-01-02
created: 2027-01-02
milestone: C
---

# p6-f05-07-lay-out-picture-book.m2-chalkboard-regular-pin — Chalkboard SE Regular pinned

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Source: `p6-f05-07-lay-out-picture-book` round 1, finding 4, verbatim:

> | 4 | Medium | `src/modules/layout/themes/picture.ts:122` | Every story page, the contents rows and the back-cover text are set in ChalkboardSE-Light, not the approved Regular. This is deviation (9), recorded by the author. | I checked the font file: the OS/2 weight is 400 for both Light and Regular, so Typst cannot choose between them. The strokes on every page are visibly thinner than `contact-sheet-screen.jpg`. The fix is a font-file pin (follow-up), not a blocker. |

Chalkboard SE's collection holds Light, Regular and Bold; Light and Regular both carry OS/2 weight 400, and Typst 0.15.1 takes the
first it finds, Light. Every story page, the contents rows and the back cover are set thinner than the approved sample
(`contact-sheet-screen.jpg`), whose Chrome took Regular. `p6-f05-07`'s tests accept either face (`CHALKBOARD`).

## Acceptance criteria

- [ ] AC1 — Given an English picture book rendered with the real engine, then every run in the story role embeds `ChalkboardSE-Regular`
  and none `ChalkboardSE-Light` (a real-engine test), by a pinned font file or a selection the render adapter controls, with no font
  downloaded and no system file modified; the start-up check (`checkEngine`) names the file it needs when it is missing.
- [ ] AC2 — `p6-f05-07`'s `CHALKBOARD` pattern narrows to Regular, and its tests and the other types' PDFs (the recorded hashes) still
  pass.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `ebook-app/src/modules/layout/themes/picture.ts` (`fontFiles`, `fontsFor`) | the story face's file |
| `ebook-app/src/modules/render/adapters/typst/index.ts` | how fonts reach Typst |
| `ebook-app/test/render-picture.test.ts` (`CHALKBOARD`) | the tests |

The real-engine tests need Typst 0.15.1 and the theme fonts (`RENDER_TYPST_PATH`, `RENDER_FONT_DIR`); no agent installs them.

## Out of scope

- The Hindi faces, which are set by weight and are right today.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`. Author: `implementer`.
- Round 1: pending
- Round 2: pending — fresh

## Handoff log

- 2027-01-02 s-Prashants-MacBook-Pro-54179e75: filed from `p6-f05-07-lay-out-picture-book` round 1, finding 4 (Medium), by the
  coordinator's instruction (follow-up card, `review-loop.md` §Follow-up cards). Not claimed.
