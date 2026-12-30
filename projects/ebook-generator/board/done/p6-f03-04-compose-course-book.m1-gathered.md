---
id: p6-f03-04-compose-course-book.m1-gathered
title: "Course layout follow-ups: the map's compose row takes pictures, a contents row per chapter's extras, and font files that are checked"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/modules/layout, ebook-app/test/layout.test.ts]
depends_on: [p6-f03-04-compose-course-book, p6-f03-04-compose-course-book.m2-gathered]
milestone: side
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-cf9b085a
claimed_at: 2026-12-30T21:20:08+0530
branch: card/p6-f03-04-compose-course-book.m1-gathered
created: 2026-12-30
review_round: 1
review_lines: 1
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

- [ ] AC1 — moved to p6-f03-04-compose-course-book.m2-module-map-row (coordinator 2026-12-30). Round 1 finding 5 (Medium), word for word, below. A **module-map row change**, owned by the architect (the knowledge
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

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-30, 0 items fixed (the one existing test that spelled out an extra's shape took the new `id`).

Branch `card/p6-f03-04-compose-course-book.m1-gathered`, head `921b4df`; the tests are in `004bb71`, before any `src/` change; full suite on GitHub Actions: https://github.com/kindimelokids/ebook-app/actions/runs/52785969995 (run 55, Success, 6m 37s).

| AC | Evidence | Met |
|---|---|---|
| AC1 (module-map row) | **Not done by this card**: the row is the knowledge repo's `projects/ebook-generator/architecture/module-map.md` row 3, owned by the architect, outside `modules:`; it still reads `compose(content, format)`. The code already has the argument (`compose(content, format, pictures?)`, tested at `test/layout.test.ts` "a picture given as bytes is carried in its place"). Routed to the coordinator in the report. | No, waits on the architect |
| AC2 (extras row) | `src/modules/layout/types.ts` (`Extra.id`, `ContentsEntry`), `templates/course.ts`; tests "m1 AC2: the contents carry one extras row ..." (English and Hindi: wording is `t('book.extras.*')` joined by ` · `, style `contentsSection`, target is the first extra's id and is in the book, ids unique, row after the chapter's sections) and "m1 AC2: a chapter with no extras has no extras row ..." (null row; only the extras it has). Both failed on the old code. | Yes |
| AC3 (font files) | Chosen: record why the check waits (owner-delegated 2026-12-30: recommended option). A test that fails when a named file is absent fails on every GitHub Actions (Linux) run, where the macOS system fonts of the course theme do not exist, and a test that returns early off the Mac is a skip. The check that does exist is `test/render.test.ts` (`lackingHindi`, against `realSettings.fontDir`); the production fonts are `p6-f12-04`'s, which owns the check. | Yes, by the recorded alternative |
| AC4 (RenderInput isolation) | Test "round 1 M4 (m1 AC4)" compares a later input with `structuredClone` of the first, taken before any change, and changes `page`, `spacingMm`, a style's `family` and `sizePt`, a colour and a font. Run alone it fails with each of these undone: `page: structuredClone(theme.page)`, `spacingMm` copy, `colours: structuredClone(...)`, the style `family` copy, the style `colour` copy. | Yes |
| AC5 (run styles) | Test "m1 AC5: each run the template makes has the style of its kind". Each mutant fails it: callout text to `body` (R05), option text to `body` (R24), chapter title to `sectionHeading` (R25), MCQ question to `body` (R26), answer-key chapter heading to `answerKeyTitle` (R41), caption to `body` (R50). | Yes |
| AC6 (tokens) | Test "m1 AC6": the spacing steps and every colour's RGB and CMYK as literals. Mutants step 18 to 16 (R45) and accent C 89 to 80 (R47) each fail it. | Yes |

Local: `npx tsc --noEmit` clean; `test/layout.test.ts` 49 pass, 0 fail. `pre-review.sh`: all five checks PASS.

Why Course now composes more (recorded per the brief): the contents need a row for each chapter's extras (style-spec §Parts, Contents), and a row needs an id to point at, so each extra carries `chapter-N-extras-<kind>` and a chapter's contents entry carries `extras: {text, target} | null`. Chosen shape (owner-delegated 2026-12-30: recommended option): the row is a field of the chapter's entry, not a new entry `level`. Reason: `render`'s contents loop (`book.typ`) treats every non-`section` entry as a chapter and looks its target up; a new `extras` level would draw the extras line twice and point a link at a label that is not there. Nothing in `render` reads the new fields, so its output does not change; a follow-up there can draw the row from them.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `medium`. Author: `implementer`, Sonnet 5.5 at `medium`.
- Round 1: PASS, 2026-12-30

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | src/modules/layout/templates/course.ts:150 (ContentsEntry.extras.target); src/modules/render/adapters/typst/book.typ:210-211, 217-218 | Render already draws the contents' extras row itself. It builds the text from `chapter.extras` and links to its own label `<chapter-N-extras>`, which it attaches to the first extra's heading. The new entry field `extras: {text, target}` carries a different target, `chapter-N-extras-<kind>`, that render never labels. The field is redundant today, and its target is not a label render creates. | No failure now, because render does not read the field. A follow-up that draws the row from `entry.extras.target` and does not also label each extra by `id` gets a link to a missing label. Typst's `locate(label)` then errors. AC2 itself is met (the target is "an id the chapter's extras carry"). Fix this in the render follow-up, not here. |

Notes:
- AC1 graded as moved to `todo/p6-f03-04-compose-course-book.m2-module-map-row`.
- At 921b4df: `tsc` clean; `layout.test.ts` 49/49. At 004bb71: 3 failures on missing `id` and `extras`. `render.test.ts` at head 30 pass, 26 skipped (no Typst). CI run 52785969995: Success, 1014 tests, 903 pass, 0 fail, 111 skipped.
- Extras row on the chapter's contents entry is sound against render's contents loop (`book.typ:214-233`); render output unchanged.
- AC3 alternative reasonable. Mutants for AC2, AC4, AC5 and AC6 each killed.
- Diff touches only `layout` and `test/layout.test.ts`.
````

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-1f155ad0 (implementer of `p6-f03-04-compose-course-book`, at the coordinator's request): seeded from that card's round 1 Mediums 5, 6 and Low 8. Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-1f155ad0 (implementer of `p6-f03-04-compose-course-book`, closing; coordinator decision, owner-delegated): round 2 (PASS) findings 1, 4 and 5 appended word for word as AC4-AC6; now depends on `.m2-gathered`, which also holds `layout`.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a (implementer): AC2-AC6 done on the branch; AC1 is a module-map row in the knowledge repo, outside this card's modules, left to the architect via the coordinator; AC3 closed by the recorded alternative; `render` not touched, and it does not yet draw the new extras row from the entry field.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a: released to review/ (round 1). 
- Closure: Passed (round 1 `VERDICT: PASS`, 1 Low recorded by the coordinator on the render card `p6-f03-05b-…m1-gathered`), 2026-12-30. AC1 moved to `p6-f03-04-compose-course-book.m2-module-map-row`. Merged by `merge-card.sh` (`FACTORY_MERGE_INSTALL='npm ci --offline'`, narrow suite: `tsc --noEmit`, `test/layout.test.ts`; 49 pass, 0 fail) as `812d6948` on the app's master. coordinator 2026-12-30: narrow merge suite; full suite green on GitHub run 52785969995.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a: released to done/. round 1 PASS
