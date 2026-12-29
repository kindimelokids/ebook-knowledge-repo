---
id: p6-f03-04-compose-course-book
title: "Compose a Course book's content into its screen layout, in English and Hindi"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/modules/layout, ebook-app/src/modules/languages, ebook-app/test/layout.test.ts, ebook-app/test/languages.test.ts]
depends_on: [p6-f03-01-write-course-book, p6-f02-08-form-complete-and-pages]
milestone: A
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-1f155ad0
claimed_at: 2026-12-30T01:46:39+0530
branch: card/p6-f03-04-compose-course-book
created: 2026-12-29
review_round: 2
review_lines: 1
---

# p6-f03-04-compose-course-book — Compose a Course book into its screen layout

## INDEX
1. [Goal](#goal)
2. [Why these dependencies](#why-these-dependencies)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Goal

`layout.compose(content, 'screen')` turns a Course / workbook book's content into an engine-neutral `RenderInput` by the Course template and theme (ADR 0003 Decision 2), and `layout.imagePlaces(type, format)` gives each image place's pixel size, so generation can ask for pictures of the right size (plan Risk 7). It creates `layout` (Course, screen format; the other types and the print formats are feature 05's and feature 08's plans) and adds the template's fixed words, English and Hindi, to `languages`.

## Why these dependencies

`p6-f03-01` (the content types). `p6-f02-08-form-complete-and-pages` is the last card before this one on `languages`; the f02 payment chain (`p6-f02-09` on, milestone C) now follows milestone A through `p6-f02-17`, so it edits `languages` after this card (`plans/milestones.md` §A; re-plan of 2026-12-30).

## Acceptance criteria

- [x] AC1 — Given valid Course content, when `compose(content, 'screen')` runs, then the `RenderInput` holds every part feature-05 §A and §B give a Course book, in order (cover, title page, copyright page, contents, chapters with intro and extras, answer key, back cover), with the course theme's token values resolved and font files by path, and no engine string, type or file name (ADR 0003 Decision 2).
- [x] AC2 — Given an English and a Hindi book, then the `RenderInput` carries the book's language and direction at book level as well as per run (`known-issues-adr.md` §ADR 0003 round 2, finding 1), the fixed words (contents, chapter, answer key, copyright line) come from `languages` in the book's language, and Hindi is set in the face the Indian-language tokens name.
- [x] AC3 — Given content with pictures, when composed, then every picture is in an image place the Course template gives it (known-issues-f06 m5), and `imagePlaces('course', 'screen')` lists each place with its pixel size at 300 ppi (ADR 0005 §What a placeholder picture is, row Size; `known-issues-adr.md` §ADR 0005 round 1, finding 3).
- [x] AC4 — Given the theme, then every text style of 24 pt or below resolves to 100% black (owner G8, 2026-12-29), and each colour carries an RGB and a CMYK value (ADR 0003 Decision 2).
- [x] AC5 — Given a fixed word with no wording in `languages` for the book's language, when `compose` runs, then it fails naming the key; it never falls back to another language.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Determinism over cleverness | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-03-generation.md` §Phase table, §Generation interface (`imagePlaces`), §Risks rows 1, 7 | the interface and why this order |
| `projects/ebook-generator/specs/features/feature-05-book-types.md` §A. Parts and page order, every type, §B. Course / workbook, §F. Extras and the answer key, §G. Image places | the Course template |
| `projects/ebook-generator/adr/0003-render-engine.md` §Decision (2, 3, 6) | `RenderInput`, fonts, language and direction |
| `projects/ebook-generator/architecture/book-schema.md` §Parts of a book: stored or composed | what layout composes |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `layout`, `languages`), §Boundary test | interfaces |
| `projects/ebook-generator/design/book-themes/course-workbook/tokens.md` | the course theme |
| `projects/ebook-generator/design/book-themes/course-workbook/style-spec.md` | the course layout |
| `projects/ebook-generator/design/book-themes/indian-languages/tokens.md` | the Hindi face |
| `projects/ebook-generator/specs/features/known-issues-f03.md` INDEX only | every entry is accounted in the plan |
| `projects/ebook-generator/adr/known-issues-adr.md` §ADR 0003 round 1, findings 2-7 (and round 2) | by the rule (`layout`); AC2 is round 2, finding 1 |
| `projects/ebook-generator/architecture/known-issues-architecture.md` §p4-12-architecture-gate round 2, findings 1-2 | by the rule (`layout`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f12.md` whole | by the rule (its header names `languages`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f02.md` §p5-01-plan-f02-order round 1, findings 4-7 | by the rule (tagged `languages`); accounted in the plan |

Known-issues lists by the rule for `layout`, `languages` (re-run 2026-12-29): the four above.

## Out of scope

- Rendering → `p6-f03-05`. The other types → `p5-04`. Print interior, wrap cover, EPUB, `spineFrom`, `fieldLimits` → feature 08's later slice, feature 07.
- The disclaimer page → `p5-03`, `p5-04`. The other seven languages → feature 12's later launches.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (implementation card) on 2026-12-30, 0 items fixed: full suite run; one test per AC, named after it; tests committed first; no bug fix; only declared modules; `imagePlaces` as the map; `compose` adds an optional `pictures` argument (handoff log note 1, for the map); errors thrown, none swallowed; no dead code, skip, `.only` or bare `TODO`; no new dependency.
- [x] 2026-12-30, `factory/scripts/pre-review.sh p6-f03-04-compose-course-book <worktree>` at `4265332`, final output:
  ```
  PASS (a) every changed file is under a declared module
  PASS (b) no relative new URL with import.meta.url under src/
  PASS (c) a test-only commit precedes the first commit that touches src/
  PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
  PASS (e) the working tree is clean
  OK pre-review p6-f03-04-compose-course-book: all checks passed
  ```
- [x] Full `npm test` 551/551 pass; `tsc --noEmit` exit 0; `next build` exit 0 (one at a time, at `4265332`).
- Branch `card/p6-f03-04-compose-course-book` (pushed), base `origin/master` `40a7efe`. Tests first: `b66dcad` (tests only), code `4265332`.

- [x] Round 2 pre-flight, 2026-12-30, at `556b711`: round 1 tests `04a34aa` committed before the fix `556b711`; full `npm test` 559/559 pass; `tsc --noEmit` exit 0; `next build` exit 0 (one at a time); `pre-review.sh` PASS (a) to (e), "OK pre-review p6-f03-04-compose-course-book: all checks passed"; `git status` clean; branch pushed.
- [x] Round 1 mutants re-run against the new tests (scratch script, each applied to `layout` alone, then reverted): M06, M07, M08, M09, M10, M11, M12, M13, M14, M15, M16, M17, M22, M30, M31 each KILLED (`test/layout.test.ts` fails 1 test each).

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `medium` (app code, HANDOFF §Decisions 2026-12-27, 2026-12-28).
- Round 1: FAIL, 2026-12-30 (a fresh `reviewer-code`, Opus 5.5 high). Highs 1-2 fixed for round 2; Mediums 3, 4, 7 fixed in this loop too (coordinator decision 2026-12-30, a recorded exception to rule 6); Mediums 5, 6 and Low 8 seeded into `p6-f03-04-compose-course-book.m1-gathered`.

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | src/modules/layout/themes/course.ts:72; templates/course.ts:58 | The chapter opener's `label` run ("Chapter {n}") gets `chapterLabel`, the 96 pt Heavy accent numeral style. The approved template has two pieces: the numeral alone ("1", `.opener-num`, 96 pt accent) and a kicker "Chapter 1" (`.opener-kicker`, `--t-h3` 14 pt heavy, black). See course-workbook/theme.css:137-138 and both sample-screen.html files (en and hi). The RenderInput has no style for the kicker. | Every chapter opener of every book: render (p6-f03-05, which may not edit `layout`) can either draw "Chapter 1" / "अध्याय 1" at 96 pt in accent, or make up a style the theme does not give it. Either way it breaks AC1's "token values resolved" and the approved template (feature-05 AC9, AC10). |
| 2 | High | test/layout.test.ts:30-128 | The AC1 tests check part order, section numbers and headings, summaries and extra kinds. They never check what a section or an extra holds. I ran 34 mutants against layout and languages tests; 6 of the survivors drop real content and all pass 28/28: every section's paragraphs set to [] (M06), every MCQ's options (M07), worksheet items (M09), checklist statements (M12), tips (M13), QnA questions (M14). The fixtures never include an MCQ explanation, a null answer, a 2-option MCQ, a tip heading, or a choose/draw worksheet item, so M22 (explanation dropped) and M31 (tip heading dropped) also survive. | A change that loses the book's body text or every quiz option still passes the suite and ships. (I checked these branches by hand on a scratch copy and the current code is right, so this is a missing test, not wrong behaviour.) |
| 3 | Medium | themes/course.ts:67,68,70,71,79,83,86,87,91 | 9 styles do not match theme.css. Set in the body face (Charter) where the sample uses the heading face (Avenir Next): titlePageAuthor (also regular, not bold), copyright, contentsSection, option, answerKey, backCoverText. contentsChapter is bold, not heavy. calloutText line height is 1.2, not 1.4. answerKeyHeading is 10 pt, not 11. This goes against the file's own note "every value is the token's". | The screen PDF's title page, contents, MCQ options, answer key and back cover look different from the approved sample. Each fix is one line of data. |
| 4 | Medium | templates/course.ts:168-170 | compose returns the theme's module-level `page` and `colours` objects, and each style's `family` array, by reference. Only `spacingMm` is copied. | Probed: after setting `input.page.margins.topMm = 99` on one result, the next compose in the same process also has 99. Pushing a family onto `styles.body.family` adds a font with no path to every later book in a long-running worker. |
| 5 | Medium | src/modules/layout/index.ts:22 | The optional `pictures` argument (bytes by asset id) is not in the map's `layout` row, which reads `compose(content, format)`. The author flagged this; the argument is sound under ADR 0003 D2 (pictures as bytes, no `blob-store`). | p6-f03-10 or p6-f03-05 works from the map, calls compose with two arguments, and every picture place is drawn as an empty frame. Needs a map-sync card. |
| 6 | Medium | templates/course.ts:149 | The contents have no "extras" row per chapter (style-spec §Parts, Contents). `ContentsEntry` has no extras level and the extras have no target id. | The render card cannot draw the template's extras rows. feature-05 AC7 does not require them, so this is design fidelity, not a broken AC. |
| 7 | Medium | test/layout.test.ts | More untested wiring (mutants that survive): callout labels swapped (M10), every option labelled "A" (M08), odd and even running heads swapped (M11), body 12 pt (M16), cover subtitle in ink on the accent ground (M17), Heavy 800 instead of 900 (M30, ADR 0003 D3), copyright year read from the clock (M15; the sample's year 2026 is the current year). | Each of these mistakes passes the suite. |
| 8 | Low | themes/course.ts:45-50 | Fonts are absolute macOS system paths, and nothing checks that they exist. | On a Linux host, compose returns paths that do not exist and render fails later. This does not matter for A, which runs on this Mac; the production fonts are f12 Risk 13 and p6-f12-04 (D). |

Notes: Trial merge onto 40a7efe; npm test 551, 550 pass, 0 fail, 1 skip (schema byte-compare, scratch location); tsc 0; build 0; merge aborted. Tests first (b66dcad). Mutants: 34 written, 14 killed, 20 survived. Only declared modules touched. Not a chain card. English+Hindi adds no risk to A; pictures arg sound (map sync needed); macOS fonts fine for A; CMYK placeholders correct; disclaimer refusal correct; copyright relaxation acceptable.
````

- Round 2: PASS, 2026-12-30 (a fresh `reviewer-code`, Opus 5.5 high). Mediums 2, 3 into `p6-f03-04-compose-course-book.m2-gathered` (A, beside the critical path); Medium 1, 4 and Low 5 appended to `.m1-gathered` (side) (coordinator decision, owner-delegated).

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | test/layout.test.ts:441-454 | The test "round 1 M4: a change to one RenderInput reaches no later one" checks `after` against `before`. If the theme object is shared, both of those are the same object as the one the test changed, so they stay equal. Undoing the M4 fix for `page` (`page: structuredClone(page)` → `page`) or for `spacingMm` still passes the whole suite, and this test passes when run alone. The style and colour copies are caught only by accident: the changed theme makes other tests later in the file fail. | Someone drops `structuredClone(page)` and the suite stays green. In a long-running worker, a margin change on one book's RenderInput then reaches every later book (the round 1 M4 failure). The code is right today. |
| 2 | Medium | templates/course.ts:84,102,103,111,116,120,122; themes/course.ts:80-81 | More element-to-style mismatches with theme.css, which round 1's M3 did not list. (a) Worksheet field labels (write, draw, choose) use `body`, Charter 11 regular. The sample's `.field label` (:150) is head face, 10 pt, bold. (b) Checklist statements use `body`. The sample's `.check td.st` (:165) is head face, 10 pt. (c) The MCQ option letters use the regular `option` style. The sample has `.opts b`, which is bold. (d) Table headers (worksheet columns, checklist columns) use the regular `tableText`. The sample's `th` (:155) is Heavy. | On the screen PDF, the worksheet labels, checklist rows, option letters and table headers look different from the approved sample. The rule "every style is theme.css's" holds for the style table but not for which style each element gets. |
| 3 | Medium | templates/course.ts:140 | Each answer-key chapter heading is the bare chapter title. The English sample's `.key2 h3` reads "Chapter 1: Start with a Plan". | The answer key loses its "Chapter N:" prefixes. Render cannot add them, because the fixed words come from `languages` through `layout`. |
| 4 | Medium | test/layout.test.ts | No test checks which style each run gets, except the numeral and kicker. These mutants pass the suite: callout text set to `body` (R05), option text to `body` (R24), chapter title to `sectionHeading` (R25), MCQ question to `body` (R26), answer-key chapter heading to `answerKeyTitle` (R41), caption to `body` (R50). | A chapter title drawn at section-heading size, or captions in body type, ships with a green suite. |
| 5 | Low | test/layout.test.ts | The spacing steps and the non-ink CMYK values are never checked. Changing the step 18 to 16 (R45) or accent C 89 to 80 (R47) passes. The CMYK numbers are placeholders until the printers' profile arrives (ADR 0003 D4). | A wrong spacing value ships unseen. |

Notes: H1 and H2 are closed (all 8 round 1 survivors are killed; the opener is numeral plus kicker per theme.css:137-138 and both samples). The 8 line-height changes to 1.4 are correct by inheritance from body (calloutLabel via .callout). The other 24 style rows match. The M4 code is correct by probe. Trial merge onto 0f82c58: npm test 559, 558 pass, 0 fail, 1 skip (the schema files are cmp-identical); tsc 0; build 0. Mutants: 41 of 52 killed; the survivors are findings 1, 4, 5 and an RTL-only equivalent. Finding 1 was graded Medium under the anti-inflation rule.
````
- Closure: Passed (round 2 `VERDICT: PASS`), 2026-12-30. Merged by `merge-card.sh` as `894c19f` on the app's master (suite 559: 558 pass, 1 skip, 0 fail).

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: written by `p5-02-plan-f03-generation` (plan `plans/feature-03-generation.md`). Not claimed.
- 2026-12-29 p5-10-pre-build-coordinator-edits: note (`plans/feature-05-book-types.md` Risk 1, feature-05 D12): AC4's "every text style of 24 pt or below resolves to 100% black" reads as G8's ink reading: text in ink is 100% black; text reversed out of a coloured ground (white, no ink) stays as the theme draws it. Criterion text unchanged.
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-replan-milestones-a-f`): `milestone: A` (A's path, first card). `depends_on`: cut `p6-f02-12-order-record`, an edge that only ordered this card on `languages` behind the f02 payment chain (`p6-f02-09` to `-12`, now C); added `p6-f02-08-form-complete-and-pages` (in review), the last card before this one on `languages`. The C chain now follows A (`p6-f02-09` depends on `p6-f02-17`), so no other open card shares `languages` with it. `modules:` adds `ebook-app/test/layout.test.ts` (the new test file) and `ebook-app/test/languages.test.ts` (the fixed words it adds; map §Files no module owns (a), (b)). No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-1f155ad0: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-1f155ad0 (implementer): built **whole, English and Hindi**, against the coordinator's English-only-for-A instruction's own exception: the Hindi part could not be separated without making the code worse. `languages` requires every key in both catalogues (`hi.ts` is typed `Record<keyof typeof en, string>`, and `languages.test.ts` asserts equal key sets), so English-only fixed words would break `tsc` or need placeholder Hindi; the layout code is language-generic, and Hindi differs only in data (21 catalogue words, taken verbatim from the approved Hindi sample `design/book-themes/indian-languages/hindi-course-workbook/sample-screen.html`, and one font-stack row from the Indian-language tokens). No `p6-f03-04a` card filed. Notes for the reviewer and the next cards: (1) `compose(content, format, pictures?)` takes an optional third argument, the picture bytes by asset id, because ADR 0003 D2 wants pictures as bytes and neither `layout` nor `render` may call `blob-store`; without it, each place is an empty frame of its size (the map row's rule) — coordinator: add the argument to the map's `layout` row. (2) Fonts are this Mac's system font files by absolute path (tokens.md says the theme's fonts are macOS system fonts); a Linux host has none of them, and the production fonts stay f12 plan Risk 13's pre-launch item; `p6-f03-05` gets the files, not one folder, so its `--font-path` comes from their directories. (3) The CMYK values are the plain device conversion, black K only, pending the printers' profile (ADR 0003 D4, E9 `UNVERIFIED`). (4) A non-null `disclaimerPage` throws, naming `p6-f04-02`, rather than dropping the page. (5) `languages.test.ts`'s "Hindi entries hold Devanagari" test now skips an entry with no letter of its own (`book.copyright`, `© {year} {author}`, as both samples print it), with a new test that pins that to exactly this key and requires it equal in English. (6) Not composed: the style spec's side-column instruction notes per extra (not in feature-05); a follow-up if the owner wants them.
- 2026-12-30 s-Prashants-MacBook-Pro-1f155ad0: released to review/ (round 1). AC1-AC5 built whole (en and hi); 551/551, tsc, build, pre-review all pass; branch pushed
- 2026-12-30 s-Prashants-MacBook-Pro-1f155ad0: released to in-progress/. round 1 FAIL: fixing H1, H2 and M3, M4, M7 (coordinator exception)
- 2026-12-30 s-Prashants-MacBook-Pro-1f155ad0 (implementer, round 1 fix): H1: the opener is `numeral` ("1", `chapterNumeral`, 96 pt Heavy accent) and `kicker` ("Chapter 1" / "अध्याय 1", new `chapterKicker`, 14 pt Heavy ink), per theme.css:137-138. H2 and M7: a rich fixture (both callout kinds, a tip heading, choose and draw items, table blank rows, an MCQ explanation, a null answer, a two-option MCQ) and tests of what every section, extra and answer-key entry holds, running heads, the copyright year, and a whole-style table from theme.css. M3: the reviewer's 9 styles fixed, and with them 8 line heights theme.css does not set, which inherit the body's 1.4 (coverAuthor, titlePageSubtitle, contentsChapter, chapterKicker, calloutLabel, summaryLabel, tableText, backCoverAuthor): the same finding, so the style table test can state theme.css whole. M4: `page`, `colours`, each style's `family` and colours are fresh per compose, with the probe as a test. M5: log lines on `p6-f03-05-render-screen-pdf` and `p6-f03-10-attempt-makes-book`; M5, M6 and L8 seeded verbatim into `p6-f03-04-compose-course-book.m1-gathered` (side).
- 2026-12-30 s-Prashants-MacBook-Pro-1f155ad0: released to review/ (round 2). round 1 fixed: H1, H2, M3, M4, M7; 559/559, tsc, build, pre-review pass; 15 mutants killed
- 2026-12-30 s-Prashants-MacBook-Pro-1f155ad0 (implementer, closing): round 2 PASS. Findings 2, 3 seeded into `p6-f03-04-compose-course-book.m2-gathered` (milestone A, off the critical path); findings 1, 4, 5 appended to `.m1-gathered` as AC4-AC6, which now depends on `.m2-gathered` (both hold `layout`).
- 2026-12-30 s-Prashants-MacBook-Pro-1f155ad0 (implementer, closing): merged `894c19f`; released to done.
- 2026-12-30 s-Prashants-MacBook-Pro-1f155ad0: released to done/. Passed: round 2 VERDICT: PASS
