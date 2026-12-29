---
id: p6-f03-04-compose-course-book
title: "Compose a Course book's content into its screen layout, in English and Hindi"
phase: 6
agent: implementer
reviewer: reviewer-code
status: review
modules: [ebook-app/src/modules/layout, ebook-app/src/modules/languages, ebook-app/test/layout.test.ts, ebook-app/test/languages.test.ts]
depends_on: [p6-f03-01-write-course-book, p6-f02-08-form-complete-and-pages]
milestone: A
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-1f155ad0
claimed_at: 2026-12-30T01:46:39+0530
branch: card/p6-f03-04-compose-course-book
created: 2026-12-29
review_round: 1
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

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `medium` (app code, HANDOFF §Decisions 2026-12-27, 2026-12-28).
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: written by `p5-02-plan-f03-generation` (plan `plans/feature-03-generation.md`). Not claimed.
- 2026-12-29 p5-10-pre-build-coordinator-edits: note (`plans/feature-05-book-types.md` Risk 1, feature-05 D12): AC4's "every text style of 24 pt or below resolves to 100% black" reads as G8's ink reading: text in ink is 100% black; text reversed out of a coloured ground (white, no ink) stays as the theme draws it. Criterion text unchanged.
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-replan-milestones-a-f`): `milestone: A` (A's path, first card). `depends_on`: cut `p6-f02-12-order-record`, an edge that only ordered this card on `languages` behind the f02 payment chain (`p6-f02-09` to `-12`, now C); added `p6-f02-08-form-complete-and-pages` (in review), the last card before this one on `languages`. The C chain now follows A (`p6-f02-09` depends on `p6-f02-17`), so no other open card shares `languages` with it. `modules:` adds `ebook-app/test/layout.test.ts` (the new test file) and `ebook-app/test/languages.test.ts` (the fixed words it adds; map §Files no module owns (a), (b)). No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-1f155ad0: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-1f155ad0 (implementer): built **whole, English and Hindi**, against the coordinator's English-only-for-A instruction's own exception: the Hindi part could not be separated without making the code worse. `languages` requires every key in both catalogues (`hi.ts` is typed `Record<keyof typeof en, string>`, and `languages.test.ts` asserts equal key sets), so English-only fixed words would break `tsc` or need placeholder Hindi; the layout code is language-generic, and Hindi differs only in data (21 catalogue words, taken verbatim from the approved Hindi sample `design/book-themes/indian-languages/hindi-course-workbook/sample-screen.html`, and one font-stack row from the Indian-language tokens). No `p6-f03-04a` card filed. Notes for the reviewer and the next cards: (1) `compose(content, format, pictures?)` takes an optional third argument, the picture bytes by asset id, because ADR 0003 D2 wants pictures as bytes and neither `layout` nor `render` may call `blob-store`; without it, each place is an empty frame of its size (the map row's rule) — coordinator: add the argument to the map's `layout` row. (2) Fonts are this Mac's system font files by absolute path (tokens.md says the theme's fonts are macOS system fonts); a Linux host has none of them, and the production fonts stay f12 plan Risk 13's pre-launch item; `p6-f03-05` gets the files, not one folder, so its `--font-path` comes from their directories. (3) The CMYK values are the plain device conversion, black K only, pending the printers' profile (ADR 0003 D4, E9 `UNVERIFIED`). (4) A non-null `disclaimerPage` throws, naming `p6-f04-02`, rather than dropping the page. (5) `languages.test.ts`'s "Hindi entries hold Devanagari" test now skips an entry with no letter of its own (`book.copyright`, `© {year} {author}`, as both samples print it), with a new test that pins that to exactly this key and requires it equal in English. (6) Not composed: the style spec's side-column instruction notes per extra (not in feature-05); a follow-up if the owner wants them.
- 2026-12-30 s-Prashants-MacBook-Pro-1f155ad0: released to review/ (round 1). AC1-AC5 built whole (en and hi); 551/551, tsc, build, pre-review all pass; branch pushed
