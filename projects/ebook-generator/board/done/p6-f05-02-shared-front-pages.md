---
id: p6-f05-02-shared-front-pages
title: "Show every book's front pages as feature 05 says: unnumbered, a contents list that runs onto more pages, a subtitle only when there is one, no blank page"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/modules/layout, ebook-app/src/modules/render, ebook-app/test/layout.test.ts, ebook-app/test/render.test.ts]
depends_on: [p6-f04-02-disclaimer-page-drawn]
milestone: B
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-999d211c
claimed_at: 2026-12-30T18:41:42+0530
branch: card/p6-f05-02-shared-front-pages
created: 2026-12-29
review_round: 1
review_lines: 1
---

# p6-f05-02-shared-front-pages — The front pages every type shares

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

The pages every type shares behave as feature-05 AC1-AC7 say, with and without the disclaimer page `p6-f04-02` draws:
no page number on the cover, title, copyright and contents pages, a contents list that runs onto as many pages as it
needs with each entry's true page, a subtitle only when there is one, the copyright page's four facts, and no blank
page. Built on the Course book (`p6-f03-04`, `-05`, `p6-f04-02`) as one front-matter part of `layout` that takes the
type's theme, so `p6-f05-04`, `-06` and `-07` compose the same pages in their own themes.

## Why these dependencies

`p6-f04-02-disclaimer-page-drawn` is the last open card on `layout` before this one (it draws the Course disclaimer page) and follows
`p6-f03-05`, the last on `render`. It is B's since 2026-12-30: AC1 and AC4 test the front pages with its disclaimer page, and `p6-f05-04`, `-06`, `-07` draw their own to match it, so drawing the page is B's scope (`p5-reorder-milestones-b-to-e`).

## Acceptance criteria

- [x] AC1 — Given a 300-page Course book whose contents list fills more than one page, with and without a disclaimer
  page, when it is rendered, then the contents runs onto further pages, each counted, every entry's page number is
  the page the PDF starts it on, and the cover, title, copyright and contents pages carry no page number (feature-05
  AC7, A1, A3).
- [x] AC2 — Given content with no subtitle, then the cover and title page show none and leave no gap; given one, both
  show it; the copyright page shows "©", the year of the version, the author as holder and the title, and no name,
  logo or link of the app (feature-05 AC4, AC5 as amended, D8).
- [x] AC3 — Given the front pages and the back cover, then every text style of 24 pt or below on them resolves to 100%
  black ink (owner G8, 2026-12-29; feature-05 D12: text reversed out of a ground stays as drawn), each colour with an
  RGB and a CMYK value; two Course books in the same language compose those pages with identical style values (AC9).
- [x] AC4 — Given N = 24 with every extra ordered and a disclaimer page, when the book is rendered, then its page size is
  A4, every chapter starts at the top of a new page, and no page of the screen PDF is blank (feature-05 AC2, AC3,
  AC24).
- [x] AC5 — Given a second theme fixture (a copy of the course tokens with other values), when the front pages are
  composed with it, then the same pages come out in that theme's values: the front matter takes the type's theme and
  holds no Course-only value, so a type card adds only its body.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Determinism over cleverness | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-05-book-types.md` §Phase table, §Type interface, §Risks rows 1, 8 | G8's reading; `p6-f04-02` |
| `projects/ebook-generator/specs/features/feature-05-book-types.md` §Terms used here, §A. Parts and page order, every type, §Assumptions (A1, A3), §Open questions (D8, D12) | the front pages |
| `projects/ebook-generator/architecture/book-schema.md` §Parts of a book: stored or composed | what is stored, what composed |
| `projects/ebook-generator/adr/0003-render-engine.md` §Decision (2, 3, 4, 6) | `RenderInput`, fonts, screen RGB, language |
| `projects/ebook-generator/design/book-themes/course-workbook/style-spec.md` | the course front matter |
| `projects/ebook-generator/board/done/p6-f04-02-disclaimer-page-drawn.md` §Acceptance criteria | the disclaimer page as drawn |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `layout`, `render`) | interfaces |
| `projects/ebook-generator/architecture/known-issues-architecture.md` §p4-12-architecture-gate round 1, findings 2-9; §p4-12-architecture-gate round 2, findings 1-2 | by the rule (`layout`; tagged none); finding 4 is G8 |
| `projects/ebook-generator/adr/known-issues-adr.md` §ADR 0003 round 1, findings 2-7 (and round 2) | by the rule (`render`, `layout`) |
| `projects/ebook-generator/prototypes/renderer-bench/known-issues-renderer-bench.md` whole | by the rule (`render`) |
| `projects/ebook-generator/prototypes/print-files/known-issues-print-files.md` whole | by the rule (header: the renderer); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f08.md` §Medium, entry m1-small-text-black-vs-template | the G8 question, settled by the owner |
| `projects/ebook-generator/specs/features/known-issues-f05.md` §p5-04-plan-f05-book-types round 1, findings 3-10 | by the rule (tagged `layout`, `render`); not fixed by the plan |

Known-issues lists by the rule for `layout`, `render` (re-run 2026-12-29): the four above; `known-issues-f05.md` is
accounted in the plan.

## Out of scope

- The disclaimer page itself → `p6-f04-02` (Course), `p6-f05-04`, `-06`, `-07` (the other types); its content →
  `p6-f04-01`, `-05`. The other types' bodies → `p6-f05-04`, `-06`, `-07`. Print interior, wrap cover → feature 08's
  later slice. The back-cover cap → feature 07's plan.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (Implementation card) on 2026-12-30, 2 items fixed (`modules:` gained the two test files the card edits, map §Files no module owns (b); the AC2 real-engine test measured the gap the engine draws instead of assuming the theme's step).

Branch `card/p6-f05-02-shared-front-pages`, head `8a087de`, cut from origin/master `ed5970b`. Tests first: `6497a03` (tests only; on it `test/layout.test.ts` fails, `ERR_MODULE_NOT_FOUND` for `src/modules/layout/front-matter.ts`, the shared front matter AC5 asks for), then `8a087de` (code). The real-engine tests of AC1, AC2 and AC4 already passed on `ed5970b`: the Course pages behaved so since `p6-f03-04`, `-05`, `-05b` and `p6-f04-02`; they now hold that behaviour for every type built on the shared front matter. Real engine: Typst 0.15.1 (pinned sha256 passed), `RENDER_FONT_DIR` a scratch folder of links to Charter, Avenir Next and the system's Devanagari Sangam MN and Kohinoor (nothing downloaded or installed).

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | `test/render.test.ts:1330` real engine: 56 chapters, 302 pages without a disclaimer page (measured) and one more with it; the contents start on page 4 (5 with the disclaimer page) and run onto at least a second page (asserted), and every one of the 281 page numbers down them equal to the page the PDF starts its chapter, section, extras line or answer key on; no run at the folio's or running head's size on any front page; every page after them shows its own number. `test/layout.test.ts:599` (front parts in order, `folio: false`, no running head, with and without a disclaimer). Code: `src/modules/layout/front-matter.ts:49-102` | Yes |
| AC2 | `test/layout.test.ts:612` (en, hi: subtitle on cover and title page only when there is one; copyright part holds only its line and the title; line = `book.copyright` with ©, year 2029 from `copyrightPage.year`, the author; no run of the shared pages holds `app.name`); `test/render.test.ts:1353` real engine: no subtitle text on pages 1-2, the cover picture and the title page's author move up by exactly the room the subtitle and its gap took (12.0 mm); `test/render.test.ts:1384` page 3 draws exactly the line and the title, no picture, no `/Annots` | Yes |
| AC3 | `test/layout.test.ts:631` (en, hi; two books with other title, subtitle, author, year, description and a disclaimer page): every run on the front pages and the back cover at 24 pt or below is `#000000` / CMYK 0,0,0,100, or white with no ink on the covers' ground (D12); every colour has RGB and CMYK; the styles used, page, colours, fonts and spacing are deep-equal between the two books | Yes |
| AC4 | `test/render.test.ts:1394` real engine: the sample (a 24-page order, 4 chapters, every extra) with a disclaimer page, 27 pages: every page's MediaBox 210 x 297 mm; each chapter's numeral tops the text area of its page (within 0.5 mm) with nothing above it; every page draws text or a picture beside its folio and head | Yes |
| AC5 | `test/layout.test.ts:684` (a second theme fixture, a copy of the course tokens with other page, margins, colours, spacing, frames, sizes, line heights and faces: the same parts with the same text and styles come out, in the fixture's page, colours, styles, fonts, spacing and cover frame), `:702` (no course face, font path, non-ink colour or cover frame size in a book of the fixture theme), `:710` (a body's parts go between the contents and the back cover, its entries make the contents), `:726` (Course = the front matter in the course theme + the Course body). Code: `front-matter.ts` `composeBook(content, format, theme, pictures, body)`, `themes/course.ts:139` `course: Theme`, `templates/course.ts:17-23` | Yes |

Runs (2026-12-30, load average 6-16):
- `test/layout.test.ts` + `test/render.test.ts`, real engine with the Hindi faces: 94 tests, 94 pass, 0 skipped (5 min 48 s; the 300-page test 262 s for its two renders).
- Full suite (`npx tsc --noEmit`, `npm test`, `npm run build`): GitHub Actions run https://github.com/kindimelokids/ebook-app/actions/runs/52760088712 on `8a087de`: Success (real-engine tests skip there: no Typst on the runner).
- `npx tsc --noEmit` locally: exit 0.
- `compose` before and after: byte-identical JSON for the English and Hindi samples, each plain, without a subtitle and with a two-wording disclaimer page, with a cover picture given (`ed5970b` vs `8a087de`).
- `factory/scripts/pre-review.sh p6-f05-02-shared-front-pages <worktree>`:

```
PASS (a) every changed file is under a declared module
PASS (b) no relative new URL with import.meta.url under src/
PASS (c) a test-only commit precedes the first commit that touches src/
PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
PASS (e) the working tree is clean
OK pre-review p6-f05-02-shared-front-pages: all checks passed
```

Choices (owner-delegated 2026-12-30: recommended option):
1. The front matter is internal to `layout` (`front-matter.ts`), not exported from `index.ts`: the map's `layout` row is unchanged (`compose`, `imagePlaces`), and the type cards call it from their templates. The AC5 tests import it and `themes/course.ts` directly, as other tests import an internal file (`orders/form-model.ts`, `images/adapters/placeholder/draw.ts`).
2. The disclaimer page's composition moved from the Course template into the shared front matter, unchanged: its place in the order (feature-05 AC8) is every type's, its styles (`sectionHeading`, `body`) come from the type's theme. `p6-f05-04`, `-06`, `-07` still draw it in their own element library.
3. `render` needed no change: `book.typ` already drew the front pages as AC1-AC4 ask; the card's tests now hold it.

Residual risks:
- A 300-page Course book takes about 127 s to render on this Mac at load 10 (Typst 0.15.1; contents with 281 page references): 42% of ADR 0002's 300 s per step, the render's own limit. A Premium book on a loaded host could come near it; not measured on the production host.
- The 300-page test adds about 4.5 min to a local real-engine run (it has its own bound, 600 s); it is skipped on GitHub, which has no Typst.
- The disclaimer heading uses the theme's `sectionHeading`; no theme token names a disclaimer style (as `p6-f04-02` left it).

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `medium` (app code, HANDOFF §Decisions 2026-12-27, 2026-12-28).
- Round 1: PASS, 2026-12-30

````
VERDICT: PASS

There are no Critical or High findings. AC1 to AC5 are met. Two Medium findings remain. Under review-loop.md §Follow-up cards, each becomes its own follow-up card. Neither is fixed inside this loop.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | `src/modules/layout/front-matter.ts:14-22` (`Theme.frames: Record<PlaceRef, Frame>`, `stylesFor → Record<StyleName, TextStyle>`); `themes/course.ts:139` | The `Theme` contract every type must satisfy is keyed on Course's unions. `PlaceRef` is `'cover' \| 'chapter-opener' \| 'section-figure'`, and `StyleName` includes `chapterNumeral`, `calloutLabel` and similar. So a type's theme has to supply Course-only frames and styles, and adding a type's own place changes every theme. | `p6-f05-04` adds `'case-photo'` to `PlaceRef` (the map's `imagePlaces` row requires it). After that, `course: Theme` stops type-checking until the course theme carries a case-photo frame. The case theme also has to carry `chapter-opener` and `section-figure` frames that it has no token for. The type card therefore has to edit `front-matter.ts`'s `Theme`, which goes against AC5's "a type card adds only its body". The AC5 fixture is a copy of the course tokens, so it cannot catch this. |
| 2 | Medium | card §Residual risks, first bullet; `adr/0003-render-engine.md:79` | The 300-page render time is recorded only on this card, which goes to `done/`. ADR 0003 still says "301 pages: 1.35 s … Met with a wide margin", and nothing a planner reads carries the new measurement. This is not caused by this card: `render` is unchanged and the compose input is byte-identical. | In my run (load 5-7) the AC1 test took 287 s for its two renders, about 140 s each; the author measured 127 s. The fit loop is up to 6 renders (known-issues-adr §ADR 0003 r1 #5), so a 300-page Premium attempt spends about 13-14 min rendering. Up to 4 attempts would not fit N2's 30 min. Generation's planners keep building on the 1.35 s premise. |

Notes:
- `tsc` exit 2 at 6497a03 (missing module), 0 at head. `test/layout.test.ts` at 6497a03 fails with `ERR_MODULE_NOT_FOUND` for the AC5 module; at head 38/38. `test/render.test.ts` at head with the real Typst: 56/56, 0 skipped, 378 s. CI run 52760088712: Success on 8a087de.
- Pure extraction: `compose` at ed5970b and 8a087de on 24 inputs (en and hi, with and without subtitle, disclaimer, 56 chapters, pictures) gives byte-identical JSON (4,333,002 bytes, same sha1).
- No theme leak: `composeBook` takes every value from the theme it is given; AC5 tests check this.
- AC1 reads both shown and expected page numbers from the PDF's content streams.
- The three delegated choices are sound, and widening `modules:` is acceptable (no other in-flight card holds those files). Not a chain card.
````

- Follow-up cards (review-loop.md §Follow-up cards): Medium 1 → `p6-f05-02-shared-front-pages.m1-theme-contract`; Medium 2 → `p4-render-time-remeasured`.
- coordinator 2026-12-30: narrow merge suite; full suite green on GitHub run 52760088712
- Closure: Passed (round 1, `VERDICT: PASS`, two Mediums filed as follow-up cards `p6-f05-02-shared-front-pages.m1-theme-contract` and `p4-render-time-remeasured`). Merged to ebook-app master at `7c6cd1d174ed41eb22b0f8f2023d0a8a293c8a26` (`merge-card.sh`, `npm ci --offline`, AI keys empty, suite `npx tsc --noEmit` + `test/layout.test.ts` 38/38).

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: written by `p5-04-plan-f05-book-types` (plan `plans/feature-05-book-types.md`). Re-cut before release: `p5-03`'s `p6-f04-02` draws the Course disclaimer page, so this card keeps the other front pages. Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73 (planner, `p5-reorder-milestones-b-to-e`): Why: `p6-f04-02` is B now; depends_on unchanged; no criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73 (planner, `p5-reorder-milestones-b-to-e` round 2): Why: the reason `p6-f04-02` is B restated; depends_on unchanged; no criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-999d211c: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-999d211c (implementer): built on `card/p6-f05-02-shared-front-pages` (pushed, head `8a087de`; tests `6497a03` first and failing, code `8a087de`). `layout` gains `front-matter.ts`: `composeBook(content, format, theme, pictures, body)` and the `Theme`, `Kit`, `Body` types; `themes/course.ts` exports `course: Theme`; the Course template is `composeBook` with the course theme and its body. `modules:` gained `ebook-app/test/layout.test.ts` and `ebook-app/test/render.test.ts`, the existing test files this card edits (map §Files no module owns (b); no card in flight holds either). Next: `p6-f05-04`, `-06`, `-07` call `composeBook` with their own theme and body. Released to review, not merged.
- 2026-12-30 s-Prashants-MacBook-Pro-999d211c: released to review/ (round 1). author work complete: head 8a087de, GitHub run 52760088712 success
- 2026-12-30 s-Prashants-MacBook-Pro-999d211c: round 1 PASS recorded with its two Mediums as follow-up cards; merged at `7c6cd1d`; closed to done, branch and worktree cleaned.
- 2026-12-30 s-Prashants-MacBook-Pro-999d211c: released to done/. round 1 PASS
