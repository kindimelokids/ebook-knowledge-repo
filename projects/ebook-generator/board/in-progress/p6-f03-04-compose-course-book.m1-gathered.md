---
id: p6-f03-04-compose-course-book.m1-gathered
title: "Course layout follow-ups: the map's compose row takes pictures, a contents row per chapter's extras, and font files that are checked"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/src/modules/layout, ebook-app/test/layout.test.ts]
depends_on: [p6-f03-04-compose-course-book, p6-f03-04-compose-course-book.m2-gathered]
milestone: side
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-cf9b085a
claimed_at: 2026-12-30T21:20:08+0530
branch: card/p6-f03-04-compose-course-book.m1-gathered
created: 2026-12-30
---

# p6-f03-04-compose-course-book.m1-gathered — Course layout follow-ups

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered from `p6-f03-04-compose-course-book` round 1 (FAIL, 2026-12-30, a fresh `reviewer-code`, Opus 5.5 at `high`): Mediums 5
and 6 and Low 8, each row word for word (the verdict is on that card's `## Review`). Highs 1-2 and Mediums 3, 4, 7 were fixed on
that card (Mediums by a coordinator decision of 2026-12-30, a recorded exception to rule 6). Nothing on milestone A waits for this
card: the render card and `p6-f03-10` carry the `compose` signature in their handoff logs. AC4-AC6 are that card's round 2 (PASS) Mediums 1, 4 and Low 5, word for word.

## Acceptance criteria

- [ ] AC1 — Round 1 finding 5 (Medium), word for word, below. A **module-map row change**, owned by the architect (the knowledge
  repo's `architecture/module-map.md`, not this card's app code; the coordinator routes it): the `layout` row's interface reads
  `compose(content, format, pictures?) → RenderInput`, where `pictures` is a map of picture bytes by asset id (ADR 0003 Decision 2:
  pictures as bytes, and neither `layout` nor `render` calls `blob-store`), and a place whose picture is not given is drawn as an
  empty frame of its size. Done when that row is committed in the knowledge repo, cited here by commit.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 5 | Medium | src/modules/layout/index.ts:22 | The optional `pictures` argument (bytes by asset id) is not in the map's `layout` row, which reads `compose(content, format)`. The author flagged this; the argument is sound under ADR 0003 D2 (pictures as bytes, no `blob-store`). | p6-f03-10 or p6-f03-05 works from the map, calls compose with two arguments, and every picture place is drawn as an empty frame. Needs a map-sync card. |

- [ ] AC2 — Round 1 finding 6 (Medium), word for word, below. Done when the contents carry one extras row per chapter that has
  extras, after that chapter's sections, pointing at an id the chapter's extras carry, with its wording from `languages` in the
  book's language (English and Hindi), and a test shows it, and that a chapter with no extras has none.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 6 | Medium | templates/course.ts:149 | The contents have no "extras" row per chapter (style-spec §Parts, Contents). `ContentsEntry` has no extras level and the extras have no target id. | The render card cannot draw the template's extras rows. feature-05 AC7 does not require them, so this is design fidelity, not a broken AC. |

- [ ] AC3 — Round 1 finding 8 (Low), word for word, below. Done when a test fails if a font file the `RenderInput` names does not
  exist on the host the suite runs on, naming the file, or the card records (owner-delegated) why the check waits for `p6-f12-04`.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 8 | Low | themes/course.ts:45-50 | Fonts are absolute macOS system paths, and nothing checks that they exist. | On a Linux host, compose returns paths that do not exist and render fails later. This does not matter for A, which runs on this Mac; the production fonts are f12 Risk 13 and p6-f12-04 (D). |

- [ ] AC4 — Round 2 finding 1 (Medium), word for word, below. Done when the test compares a later `RenderInput` with a value
  taken before any change (a deep copy, or a fresh literal), so undoing the copy of `page`, `spacingMm`, a style's `family` or a
  colour each fails that test when it runs alone.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | test/layout.test.ts:441-454 | The test "round 1 M4: a change to one RenderInput reaches no later one" checks `after` against `before`. If the theme object is shared, both of those are the same object as the one the test changed, so they stay equal. Undoing the M4 fix for `page` (`page: structuredClone(page)` → `page`) or for `spacingMm` still passes the whole suite, and this test passes when run alone. The style and colour copies are caught only by accident: the changed theme makes other tests later in the file fail. | Someone drops `structuredClone(page)` and the suite stays green. In a long-running worker, a margin change on one book's RenderInput then reaches every later book (the round 1 M4 failure). The code is right today. |

- [ ] AC5 — Round 2 finding 4 (Medium), word for word, below. Done when a test asserts the style of each run kind the template
  makes, so each named mutant (R05, R24, R25, R26, R41, R50) fails it.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 4 | Medium | test/layout.test.ts | No test checks which style each run gets, except the numeral and kicker. These mutants pass the suite: callout text set to `body` (R05), option text to `body` (R24), chapter title to `sectionHeading` (R25), MCQ question to `body` (R26), answer-key chapter heading to `answerKeyTitle` (R41), caption to `body` (R50). | A chapter title drawn at section-heading size, or captions in body type, ships with a green suite. |

- [ ] AC6 — Round 2 finding 5 (Low), word for word, below. Done when a test pins the spacing steps and every colour's RGB and CMYK
  values to the theme's tokens, so R45 and R47 fail it.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 5 | Low | test/layout.test.ts | The spacing steps and the non-ink CMYK values are never checked. Changing the step 18 to 16 (R45) or accent C 89 to 80 (R47) passes. The CMYK numbers are placeholders until the printers' profile arrives (ADR 0003 D4). | A wrong spacing value ships unseen. |

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `board/*/p6-f03-04-compose-course-book.md` §Review | the verdict these rows come from |
| `ebook-app/src/modules/layout/` (`index.ts`, `types.ts`, `themes/course.ts`, `templates/course.ts`) | AC2, AC3 |
| `ebook-app/test/layout.test.ts` | the tests to extend |
| `projects/ebook-generator/design/book-themes/course-workbook/style-spec.md` §Parts (Contents) | AC2's extras row |

## Out of scope

- The production fonts (f12 plan Risk 13, `p6-f12-04`).
- Rendering (`p6-f03-05`).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `medium`. Author: `implementer`, Sonnet 5.5 at `medium`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-1f155ad0 (implementer of `p6-f03-04-compose-course-book`, at the coordinator's request): seeded from that card's round 1 Mediums 5, 6 and Low 8. Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-1f155ad0 (implementer of `p6-f03-04-compose-course-book`, closing; coordinator decision, owner-delegated): round 2 (PASS) findings 1, 4 and 5 appended word for word as AC4-AC6; now depends on `.m2-gathered`, which also holds `layout`.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a: claimed.
