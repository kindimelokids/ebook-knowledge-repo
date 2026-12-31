---
id: p6-f05-04-lay-out-case-book
title: "Lay out a reference / case book in its theme on A4: title bars, one page a case, the heading set in English or Hindi"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/modules/layout, ebook-app/src/modules/render, ebook-app/src/modules/languages/catalogue/f05, ebook-app/test/layout-case.test.ts, ebook-app/test/render-case.test.ts, ebook-app/test/helpers/case-book.ts]
depends_on: [p6-f05-01-write-case-book, p6-f05-02-shared-front-pages, p6-f02-17-local-order-makes-the-book, p6-languages-catalogue-per-feature, p6-f05-02-shared-front-pages.m1-theme-contract, p6-f05-02-shared-front-pages.m2-render-styles-checked]
milestone: B
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-54179e75
claimed_at: 2026-12-31T01:53:14+0530
branch: card/p6-f05-04-lay-out-case-book
created: 2026-12-29
review_round: 2
review_lines: 1
---

# p6-f05-04-lay-out-case-book — Lay out a case book in its theme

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

`layout.compose(content, 'screen')` and `render(content, 'screen')` make a reference / case book's screen PDF in the
approved case theme (2026-12-24) on A4: chapters by category, each chapter's title in a bar on its first case page,
one page a case with its photo and seven parts under the headings of the book's set, in English or Hindi, and the
front pages of `p6-f05-02`. Each case part is a fixed box whose overflow `render` reports. `layout` holds the template's
values; the case page's element kinds are drawn in `render`'s Typst adapter (ADR 0003 Decision 2). The headings and
fixed words go into `languages` in English and Hindi.

## Why these dependencies

`p6-f05-01` (`sectionsOf('reference-case-book')`, valid case content). `p6-f05-02` is the card before this one on `layout` and `render`. `p6-f02-17-local-order-makes-the-book` (A) is the card before this one on `languages`. Case books stay unorderable until `p6-f05-11` (C) lifts `p6-f02-16`'s Course-only refusal together with the for-sale hold (feature-05 D10), so this card needs no edge to it (`p5-reorder-milestones-b-to-e` round 2: B before C before D before E).

Re-moduled 2026-12-30 by `p5-a22-remodule-screens` (ADR 0011, ADR 0013): `languages` is now `catalogue/f05`. Where a sentence above says `languages`, read these entries. The entry behind each edge it keeps, as it now stands: `p6-f05-01-write-case-book` (no shared entry: the need above); `p6-f05-02-shared-front-pages` (`layout`, `render`); `p6-f02-17-local-order-makes-the-book` (done); `p6-languages-catalogue-per-feature` (it moves the words into the catalogue folders named here, ADR 0011 Follow-ups).

`p6-f05-02-shared-front-pages.m2-render-styles-checked` (`layout`: `types.ts`, `front-matter.ts`): it makes a theme that lacks a style `render` reads, or a body that asks for a place its theme lacks, fail tsc or a layout test before this card adds its theme (owner-delegated 2026-12-30: recommended option).

## Acceptance criteria

- [x] AC1 — Given valid case content in English and in Hindi, when it is composed and rendered, then its pages come in
  feature-05 AC1's order, the disclaimer page in the case theme when the content holds one (AC8;
  the theme's §Disclaimer page); the contents lists every chapter and every case under it with its page (D9); each chapter's
  title sits in a bar at the top of its first case page with no opener page, its extras after its last case (D2,
  AC18's order); each case fills exactly one page: its title, one photo and the seven parts in order; the answer key
  groups each chapter's answers under its title (AC20); the page is A4 (AC24) and no page is blank (AC2).
  Unticked at the split: a case table's column names are not printed (round 2 finding 1), moved to
  `p6-f05-04-lay-out-case-book.f1-case-table-shape`. Ticked 2026-12-31: that card's line, through
  `p6-f05-04-lay-out-case-book.f1-case-table-shape.f1-label-order-on-page` (round 1 PASS), merged with the chain at `612e258`.
- [x] AC2 — Given `caseHeadingSet` `medical` and `general`, then the seven headings are feature-05 AC13's set, in the
  book's language, from `languages` (English and Hindi added by this card); a heading key with no wording for the
  book's language fails naming the key, never falling back to another language.
- [x] AC3 — Given a case whose part is taller than its box, when it is rendered, then `overflows` lists
  `{partRef, neededPt, boxPt}` for that part (and for a too-long title), the text is clipped to its box and the page
  count is unchanged (ADR 0003 Decision 5; `known-issues-adr.md` §ADR 0003 round 1, finding 3); given a required photo
  not made yet, its frame is drawn empty at its size with the same page count (plan Risk 6); `imagePlaces('reference-case-book', 'screen')`
  lists `cover` and `case-photo` with their pixel sizes at 300 ppi (plan §Type interface).
- [x] AC4 — Given the case theme, then every text style of 24 pt or below resolves to 100% black ink (owner G8,
  2026-12-29; feature-05 D12: the navy headings turn black, text reversed out of a ground stays), each colour with an
  RGB and a CMYK value; two case books in the same language compose with identical style values, the theme's tokens
  (AC9, N5).
- [x] AC5 — Given an English and a Hindi book, then the `RenderInput` carries the book's language and direction at book
  level (as `p6-f03-04` AC2), Hindi is set in the faces `indian-languages/tokens.md` §Hindi names, applied to the case
  theme's two font tokens, and the PDF embeds the heading face at the theme's weight (`known-issues-renderer-bench.md`
  finding 2); a case fixture that fits in English and in Hindi reports no overflow.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Determinism over cleverness | rules the code is reviewed against |
| `projects/ebook-generator/board/done/p6-f04-02-disclaimer-page-drawn.md` §Acceptance criteria | the Course disclaimer page this type's matches (AC1) |
| `projects/ebook-generator/plans/feature-05-book-types.md` §Phase table, §Type interface, §Risks rows 1, 3, 6, 10 | shapes; G8's reading; empty frames |
| `projects/ebook-generator/specs/features/feature-05-book-types.md` §A. Parts and page order, every type, §C. Reference / case book, §F. Extras and the answer key, §G. Image places, §H. Page size and print files | the case template |
| `projects/ebook-generator/architecture/book-schema.md` §Parts of a book: stored or composed | composed parts and fixed words |
| `projects/ebook-generator/adr/0003-render-engine.md` §Decision (2, 3, 5, 6) | `RenderInput`, fonts, overflow marks, language |
| `projects/ebook-generator/adr/0005-image-ai.md` §What a placeholder picture is (row Size) | frame sizes at 300 ppi |
| `projects/ebook-generator/design/book-themes/reference-case-book/tokens.md` | the case theme |
| `projects/ebook-generator/design/book-themes/reference-case-book/style-spec.md` | page templates, the case page, rules for the renderer |
| `projects/ebook-generator/design/book-themes/indian-languages/tokens.md` §Hindi: what changes | the Hindi faces |
| `projects/ebook-generator/prototypes/page-fit/README.md` §AC3: long case pages | each part's capacity |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `layout`, `render`, `languages`) | interfaces |
| `projects/ebook-generator/adr/known-issues-adr.md` §ADR 0003 round 1, findings 2-7 (and round 2) | by the rule (`render`, `layout`); AC3, AC5 |
| `projects/ebook-generator/architecture/known-issues-architecture.md` §p4-12-architecture-gate round 1, findings 2-9; §p4-12-architecture-gate round 2, findings 1-2 | by the rule (G8; `layout`) |
| `projects/ebook-generator/prototypes/renderer-bench/known-issues-renderer-bench.md` whole | by the rule (`render`); AC5 |
| `projects/ebook-generator/prototypes/print-files/known-issues-print-files.md` whole | by the rule (header: the renderer); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f12.md` whole | by the rule (header: `languages`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f02.md` §p5-01-plan-f02-order round 1, findings 4-7 | by the rule (tagged `languages`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f09.md` §p5-05-plan-f09-payments round 2, findings 11-15 | by the rule (tagged `languages`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f05.md` §p5-04-plan-f05-book-types round 1, findings 3-10 | by the rule (tagged `layout`, `render`); not fixed by the plan |

Known-issues lists by the rule for `layout`, `render`, `languages` (re-run 2026-12-29): the seven above;
`known-issues-f05.md` is accounted in the plan.

## Out of scope

- Writing the cases → `p6-f05-01`. The whole-page fit and the photos → `p6-f05-09`. Print interior, wrap cover, EPUB →
  feature 08's later slice. A user's saved overflow (D3, D11) → feature 07's plan. Urdu → feature 12's later launch.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (implementation card that wrote its own tests first; not a
  chain card) on 2026-12-31, 3 items fixed before release: a comment line over the width (book.typ `case-extra`); `ExtraBody`
  written as a parenthesised union; the case extras' optional note kept out of the course `Extra` type (a `CaseExtra` type of
  its own, so `test/render.test.ts` and the course path are untouched). No `tests/PENDING` line names this card.
  Walked again for round 1 on 2026-12-31: 1 item fixed (a mutant check had reset `templates/case.ts`; its edits were put back and
  the tests re-run). No dead code: `case-table` is gone with the table header; `tableText`/`tableHeader` are still the worksheet's.
- Real engine (local, the (t) run below had `RENDER_TYPST_PATH` set): Typst 0.15.1 at `scratchpad/typst-verify` (sha256
  `a6fb5786…`, the pinned one). Fonts: `typst-verify/fonts` holds Avenir Next and Charter but not Georgia nor a Devanagari face,
  so `RENDER_FONT_DIR` was a scratch folder with those two files plus symlinks to the macOS system Georgia (4 files),
  `Kohinoor.ttc` and `Devanagari Sangam MN.ttc` (nothing downloaded or installed). `test/render-case.test.ts` 27/27 pass, 0
  skipped; `test/render.test.ts` 66/66 pass, 0 skipped (the recorded course PDFs byte-identical); `test/layout.test.ts` +
  `test/layout-case.test.ts` pass; course `compose` output for five books and `imagePlaces` byte-identical before and after
  the extras refactor (sha1 `7656c5ed…`, 204 534 bytes). GitHub CI has no Typst, so there the real-engine tests skip.
- Full suite: GitHub Actions run https://github.com/kindimelokids/ebook-app/actions/runs/52838892229 (Run 146 of `test`) on
  `4137426`: Success (tsc, `npm test`, build).
- Round 1 fixes (High 1, High 2; Medium 4 folded by the coordinator's exception to rule 6, 2026-12-31), tests first in `ecc2efb`
  (24 pass, 8 fail before the code), code in `1c42181`, origin/master merged in at `ff25f06`:
  - **High 1.** Before: real Typst reported a Treatment overflow on 11 of the 11 cases of `caseSample('en')` (neededPt 82.7 to
    112.1 against 75.0). Chosen: a table costs a line a row, rather than a Treatment row sized for a header plus rows. The approved
    design draws Treatment as "3 numbered lines: drug, dose in orange bold, short note" (style-spec §Case page, row 4), with no
    header line and no cell padding, and resizing the row would take height from the other six parts whose line counts page-fit
    measured. So `layout` sets a case table as `numbered` lines (number hanging, cells in one paragraph, the dose cell in a new
    bold `caseDose` style, the body's size and leading), and `book.typ` draws each as a body line that wraps under itself. The
    page-fit line budget (4, 2, 3, 5, 4, 2, 3) is unchanged: a row is one line of it, the header costs none. After: AC1 and AC5
    run on `caseSample('en')` as written with `overflows: []` and 24 pages; `withShortTables` is gone. New test: a header and
    4 one-line rows fit, as 5 do; 6 overflow (one mark, the case's partRef), so a row costs exactly a line.
  - **High 2.** Before: a 60-character chapter title wrapped in the bar, its kicker and last words cut, and `query(<overflow>)`
    returned `[]`. Rule now: the band's title takes one line in its style (22 pt); a title one line cannot hold is set in a long
    style (`chapterTitleLong` / `bandTitleLong`, 17 pt, `--t-h2`), whose two lines fit the band with the kicker (51.0 of 51.8 pt);
    text the band still cannot hold is clipped and, on the bar, marked as `{partRef: {kind: 'case', chapter, case: 0}, neededPt,
    boxPt: band}`: the page the bar is on, since a case book has no PartRef for a chapter title (book-model §PartRef); the later
    tint bands set the same words in the same width, so the one mark stands for them. After: the reviewer's 60-character title
    takes two lines, kicker and every word inside the band's clip, no overflow; a 3 x 60-character title gives one overflow
    against the band's box, same page count. Mutants: no long style, or no `ref` on the bar: the High 2 test fails.
  - **Medium 4.** New test: only the last part is on the alert ground, headed Complications or What can go wrong, in all four
    books. Mutant `ALERT_PART = 5`: it fails.
  - Medium 3 and Medium 5 filed verbatim as `p6-f05-04-lay-out-case-book.m1-hindi-caps-and-font-check` (board `b2b4e47d`).
- Real engine, round 1 (local, the (t) run below had `RENDER_TYPST_PATH` set, same Typst and font folder as above):
  `test/layout-case.test.ts` + `test/render-case.test.ts` 32/32 pass, 0 skipped.
- Full suite, round 1: GitHub Actions run https://github.com/kindimelokids/ebook-app/actions/runs/52855860145 on `ff25f06`:
  Success (tsc, `npm test`, build).
- Residual, not a finding of round 1: a chapter title far past two lines also wraps in the right-hand running head, which then
  climbs above the head line (seen with the 180-character title only; the 60-character one fits on one line there).

<!-- pre-review.sh: begin. Written by pre-review.sh --write; fill every ? by hand -->
- pre-review p6-f05-04-lay-out-case-book at `ff25f06` (base `1f02336`), 2026-12-31: OK, all checks passed. Review tier: full (effort high): 1115 changed source lines, over 200.
  The card's tests (`pre-review.sh --tests`): 5 file(s), 5 pass, 0 fail: `test/generation.test.ts` pass, `test/layout-case.test.ts` pass, `test/layout.test.ts` pass, `test/render-case.test.ts` pass, `test/render.test.ts` pass.

  | AC | Evidence (file:line or command) | Met? |
  |---|---|---|
  | AC1 | `test/layout-case.test.ts:46` AC1: the parts come in feature-05 AC1 order, the disclaimer page when the content holds one, in English and in Hindi (pass, 1cf1c2b); `test/layout-case.test.ts:58` AC1: the disclaimer page carries the content's wording, in the case theme's heading and body styles (pass, 1cf1c2b); `test/layout-case.test.ts:68` AC1: each chapter is one part, its title for the bar on its first case page, no opener and no opener picture; its cases then its extras (pass, 1cf1c2b); `test/layout-case.test.ts:85` AC1: a case is its title, one photo and the seven parts in order, each with its blocks as the content holds them, a table as numbered lines (pass, ecc2efb); `test/layout-case.test.ts:107` AC1, round 1 High 1: a case table is the Treatment row's numbered lines (style-spec §Case page, row 4): no header line, the dose bold, each row a body line (pass, ecc2efb); `test/layout-case.test.ts:151` AC1: the contents list every chapter and every case under it, then the answer key, each pointing at a part that is there (pass, 1cf1c2b); `test/layout-case.test.ts:170` AC1: no answer is printed with its question; the answer key groups each chapter's answers under its title (pass, 1cf1c2b); `test/layout-case.test.ts:194` AC1: the page is A4, and the running heads name the book and the chapter, or the answer key (pass, 1cf1c2b); `test/render-case.test.ts:266` real engine, AC1, AC2: the English case book: front pages, a chapter bar on each first case page, one page a case, extras after the last case, the key, A4, no blank page (pass, 1cf1c2b) | yes |
  | AC2 | `test/layout-case.test.ts:203` AC2: the seven headings are feature-05 AC13's set, medical or general, in the book's language, from languages (pass, 1cf1c2b); `test/layout-case.test.ts:221` AC2: a heading with no wording for the book's language fails naming the key; it never falls back to another language (pass, 1cf1c2b); `test/render-case.test.ts:266` real engine, AC1, AC2: the English case book: front pages, a chapter bar on each first case page, one page a case, extras after the last case, the key, A4, no blank page (pass, 1cf1c2b); `test/render-case.test.ts:322` real engine, AC2: a general book shows the general headings on every case page, in English and in Hindi (pass, 1cf1c2b) | yes |
  | AC3 | `test/layout-case.test.ts:229` AC3: imagePlaces lists the case template's cover and case photo with their pixel sizes at 300 ppi (pass, 1cf1c2b); `test/layout-case.test.ts:238` AC3: each case photo is in its place at the place's size; given, its bytes are carried; not made yet, it is an empty frame of that size (pass, 1cf1c2b); `test/layout-case.test.ts:252` AC3: each case names its part in the book for an overflow, and carries the template's fixed boxes: the title's and the seven rows' (pass, 1cf1c2b); `test/render-case.test.ts:65` AC3: a case's overflow mark comes back as {partRef, neededPt, boxPt}, the case named as the book model names it (pass, 1cf1c2b); `test/render-case.test.ts:77` AC3: a malformed case mark fails the render, saying so (pass, 1cf1c2b); `test/render-case.test.ts:338` real engine, AC3: a part taller than its box is reported and clipped to it; a too-long title too; the page count is unchanged (pass, 1cf1c2b); `test/render-case.test.ts:421` real engine, AC3: a photo not made yet is an empty frame of its size; with every photo given the book has the same pages (pass, 1cf1c2b) | yes |
  | AC4 | `test/layout-case.test.ts:265` AC4: every text style of 24 pt or below is 100% black ink, or white reversed out of a ground; each colour has an RGB and a CMYK value (pass, 1cf1c2b); `test/layout-case.test.ts:282` AC4: the case theme's colours are the tokens' (navy ground, orange mark, red alert), none of the course theme's (pass, 1cf1c2b); `test/layout-case.test.ts:292` AC4: two case books in the same language compose with identical style values: the theme's tokens (pass, 1cf1c2b) | yes |
  | AC5 | `test/layout-case.test.ts:300` AC5: the RenderInput carries the book's language and direction at book level and on every run (pass, 1cf1c2b); `test/layout-case.test.ts:310` AC5: Hindi is set in the faces the Indian-language tokens name, before the case theme's two faces; English in those two (pass, 1cf1c2b); `test/render-case.test.ts:432` real engine, AC5: English embeds the heading face at the theme's weight; Hindi is set in the Hindi faces; /Lang is the book's; neither overflows (pass, 1cf1c2b) | yes |

  ```
  pre-review p6-f05-04-lay-out-case-book: origin/master...HEAD in /Users/prashantkumar/projects/ebook/ebook-app-wt/knowledge-repo-p4-31/p6-f05-04-lay-out-case-book
  PASS (a) every changed file is under a declared module
  PASS (b) no relative new URL with import.meta.url under src/
  PASS (c) a test-only commit (1cf1c2b) precedes the first commit that touches src/ (3b6ef0b)
  PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
  PASS (e) the working tree is clean
  TESTS (t) 5 test file(s) are this card's: test/generation.test.ts test/layout-case.test.ts test/layout.test.ts test/render-case.test.ts test/render.test.ts
  PASS (t) test/generation.test.ts
  PASS (t) test/layout-case.test.ts
  PASS (t) test/layout.test.ts
  PASS (t) test/render-case.test.ts
  PASS (t) test/render.test.ts
  REVIEW full (effort high): 1115 changed source lines, over 200
  OK pre-review p6-f05-04-lay-out-case-book: all checks passed
  ```
<!-- pre-review.sh: end -->

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `medium` (app code, HANDOFF §Decisions 2026-12-27, 2026-12-28).
- Round 1: FAIL — fresh `reviewer-code`, Opus 5.5 high, 2026-12-31. Verdict word for word:

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | src/modules/render/adapters/typst/book.typ:572 (`case-table`) with src/modules/layout/themes/case.ts:196 (`casePage`) | The Treatment row can't hold a dose table of the size the writer is told to produce. A table costs a header row plus 3 pt of inset per row (17.7 pt a row against 14.7 pt a line), and its auto columns squeeze the cells so they wrap. The `casePage` comment says each row holds page-fit's line counts. That is true for bullets but not for tables. | (a) The schema's own English sample, `caseSample('en')`, is the approved design's text, and it fits sample-a4 with room to spare. Real Typst reports a Treatment overflow on 11 of its 11 cases: neededPt 82.7–112.1 against boxPt 75.0. (b) A table with a header and 4 one-line rows, valid content that keeps the writer prompt's "at most 5 lines" with "a table of doses fits here", needs 85.7 pt against 75.0. So almost every written case book's cases come back in `overflows`, and p6-f05-09's fit step will regenerate or fail them (AC28). Deviation (2), `withShortTables`, is what makes AC1 and AC5 show "no overflow", so it hides this defect rather than being a neutral fixture choice. |
| 2 | High | src/modules/render/adapters/typst/book.typ:546 (`band`) | The chapter band is a fixed box (height `--band-h`, `clip: true`) that writes no overflow mark. That breaks ADR 0003 Decision 5 ("each fixed box … writes a mark") and feature-05 AC27 ("no … cut text"). The writer's outline prompt puts no limit on title length. I judge the author's residual risk 1 not acceptable. | English chapter title "Respiratory infections and chronic lung conditions in adults" (60 characters; the contents page sets it on one line): in the bar it wraps to two lines, the "CHAPTER 1" kicker is cut off at the top, "conditions in adults" is cut off at the bottom, and `query(<overflow>)` returns `[]`. The same happens in the tint band on every later case page. The fit step can't see it, so the book ships with a cut title. In English the clipping starts at about 49 characters. |
| 3 | Medium | src/modules/layout/themes/case.ts:95 (`CAPS`), book.typ:39 | The 0.12 em letter spacing of the capitals labels is applied to Devanagari too. The `span` comment says "a script with no capitals is unchanged", which holds only for `upper`. | Hindi page 7 at 400 ppi: in उपचार, सलाह and दवा the headline stroke (shirorekha) is broken between every letter. This affects all seven part headings, the case number, both kickers and the table headers on every Hindi case page. No Hindi case sample has been approved yet (plan Risk 10). |
| 4 | Medium | src/modules/layout/templates/case.ts:18 | No test checks that Complications or What can go wrong sits on the alert ground (style-spec §Case page, row 7). | Mutant `ALERT_PART = 5` (Follow-up drawn red instead): all 27 tests of layout-case and render-case pass, real engine included. |
| 5 | Medium | src/modules/render/render.ts:39 | Residual risk 2: `checkEngine` checks only the course theme's font files. | With Georgia, Kohinoor or Sangam MN missing from RENDER_FONT_DIR, the worker starts anyway, then every case render fails at run time ("could not find a font"). The failure is loud, not silent, and case books can't be ordered until p6-f05-11. Follow-up card. |

Notes:
- Real Typst 0.15.1; layout-case + render-case 27/27; layout + render 119/119; generation 65 pass, 83 skipped (CI mode); pre-review (a)-(e) PASS, tier full.
- Course output after the move to extras.ts is byte-identical (compose JSON over 17 inputs; en and hi PDFs same sha1).
- Mutants caught: Hindi heading made English; Hindi display faces reordered; case partRef dropped in overflowsOf. ALERT_PART survived (finding 4).
- Hindi direction, fonts and /Lang correct; serif/sans role matching defensible.
- Deviations (1) and (3) acceptable; (2) see finding 1. `LaidOutType` local: Low, not a finding.
````

- Round 2: FAIL — fresh `reviewer-code`, Opus 5.5 high, 2026-12-31. Verdict word for word:

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | src/modules/layout/templates/case.ts:52-55 (the `table` case) with src/modules/render/adapters/typst/book.typ:581 (`numbered-line`) | The High 1 fix drops every case table's column names without saying so. The writer prompt (src/modules/writer/prompts/case.ts:55) asks for "a table of at most 4 columns". The schema requires `columns`. Nothing tells the writer that the column names are not printed, or that the table must be drug, dose, note. No check reports the loss. The style-spec does draw row 4 as "3 numbered lines: drug, dose in orange bold, short note", with no header, so the fix matches the approved design. It is only safe when the cells explain themselves. Before this fix the header was drawn. | Valid content (validate passes, `overflows: []`, 24 pages), real Typst: Treatment table with columns `Medicine / Adult dose / Child dose` and the row `Paracetamol / 500 mg every 6 hours / 120 mg every 6 hours`. It prints as "1. Paracetamol **500 mg every 6 hours** 120 mg every 6 hours". The reader can't tell which dose is the adult's and which is the child's (Prednisolone: "40 mg once a day, 5 days  1 mg/kg once a day, 3 days"). In a medical book the adult dose is the one printed in bold. The AI judge reads the JSON, not the PDF, so nothing downstream catches this. The general set's "What to do: … a table fits here" loses meaning the same way (e.g. Before/After columns). |
| 2 | Medium | book.typ:168-172 (`part-page` header, `left`/`right` grid) | The case book's running head gives each side half the width and has no overflow mark. It wraps much sooner than the card says. The Pre-flight residual says it happens "with the 180-character title only". | Real Typst: a 61-character English chapter title fits on one line. At 62 characters and more ("…in adults, including asthma,") the right running head takes two lines and climbs above the head line, to about 0.28 in from the top edge (style-spec: 0.42 in). The band holds about 91 to 104 characters, so every title between those lengths passes with no overflow and a broken head on every page of its chapter. Hindi behaves the same. A book title longer than about 60 characters on the left side does the same, and is not covered at all. Nothing is cut. Follow-up card. |
| 3 | Medium | book.typ:563 (the band's `<overflow>` mark, `partRef` = the first case's) | The band's mark is bounded but misattributed. PartRef has no chapter-title member, so the run's rewrite path (generation/run.ts `freeVerdict` → `rewrite`) will write case 0 again. That never shortens the title. Each attempt then spends case 0's 2 regenerations and fails, naming "case 1 of chapter 1". It does not loop: REGENERATIONS bounds it, and a later attempt writes a new outline. | Real Typst: the band holds about 91 to 104 English characters (en, 105 characters: overflow neededPt 70.55, boxPt 51.84) and more than 107 Hindi characters with no overflow. So it takes a title over about 100 characters. Acceptable as a known input to p6-f05-09 if it is recorded there. Alternatives are a PartRef for the outline, or a length limit in the outline prompt. Neither is in this card's modules. Follow-up card. |
| 4 | Low | test/render-case.test.ts (round 1 High 2 test) | The overflow test only uses a title of about 184 characters (4 long lines), so it does not pin the band's limit. | Mutant: band threshold `size.height + 30pt`. All tests pass, and a title of about 100 to 145 characters (3 lines, needed 70.55 against 51.84) would be clipped with no mark. |
| 5 | Low | book.typ:584 (`numbered-line` cell join) | No test checks the gap between a line's cells. | Mutant `.join()` (no `h(step(theme, 1))`): every test passes, and the PDF would print "Amoxicillin500 mg…". |

Notes:
- Round 1's Highs fixed at ff25f06 under real Typst 0.15.1: caseSample('en') `overflows: []`, 24 pages; 4-5 rows fit, 6 overflow with one mark; 60-char title takes two lines inside the band; 105+ chars one mark. The two-line fit is tight (Low, taste, not graded). Medium 4 pinned.
- layout-case + render-case 32/32; layout + render + generation 280/280, 0 skipped; pre-review (a)-(e) PASS, tier full; not a chain card.
- Mutants killed: band never long; band always long; no mark; mark on every band; 3 pt between numbered lines; dose not bold. Survived: threshold +30 pt and no cell gap (findings 4, 5).
- On finding 1: the design is followed exactly; the defect is that stored `columns` became invisible while the writer prompt still invites header-dependent tables. Fix in layout or writer prompt; writer is outside this card's modules, so the split card may have to declare it. Without an owner ruling that drug/dose/note binds the writer, the silent dose ambiguity in a medical book is High.
````

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: written by `p5-04-plan-f05-book-types` (plan `plans/feature-05-book-types.md`). Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73 (planner, `p5-reorder-milestones-b-to-e`): depends_on += `p6-f04-10` (keeps `p6-f12-04` behind every card on `package.json`, now that `p6-f05-11` no longer waits on `p6-f04-12`). Why rewritten; no criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73 (planner, `p5-reorder-milestones-b-to-e` round 2): depends_on: `p6-f05-11` (now C) and `p6-f04-10` dropped; `p6-f02-17` (A, the card before it on `languages`) added. Why rewritten; no criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a (planner, `p5-a22-remodule-screens` AC3, AC5, AC6; ADR 0011 and ADR 0013 accepted): modules: `languages` → `catalogue/f05`. depends_on: + `p6-languages-catalogue-per-feature`. Why gains the entry behind each edge. No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-999d211c: `depends_on` += `p6-f05-02-shared-front-pages.m1-theme-contract`. Why: that card makes `Theme` ask only for the shared front matter's places and styles, so this type's own places and styles go in its own theme without editing `front-matter.ts` (`p6-f05-02` round 1, Medium 1). Owner-delegated 2026-12-30: recommended option. No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-0e0fb9a0: `depends_on` += `p6-f05-02-shared-front-pages.m2-render-styles-checked`. Why: that card makes tsc or a layout test fail when a type's theme lacks a style `render` reads for a part kind the type uses (`folio`, the chapter-kind styles), and tsc fail when a body asks for a place its theme lacks, so this type's theme gaps show without Typst (`p6-f05-02-shared-front-pages.m1-theme-contract` round 1, Medium 1 and Low 2). Owner-delegated 2026-12-30: recommended option. No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-0e0fb9a0 (coordinator exception to rule 6, 2026-12-30): a `chapter` part's theme must carry `contentsSection`, `calloutLabel`, `calloutText` (`KIND_STYLES`, front-matter.ts:68-83), even without extras; see p6-f05-02.m2 round 1 Low 1.
- 2026-12-31 s-Prashants-MacBook-Pro-54179e75: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-54179e75 (implementer): `modules:` widened, before any work, by three new test files no card in flight declares (`test/layout-case.test.ts`, `test/render-case.test.ts`, `test/helpers/case-book.ts`): the card declared no test path, and `npm test` reads only `test/` and `tests/`, so its own tests-first files would fail `pre-review.sh` (a). claim-protocol.md exit 0 row: widen `modules:` before work starts. No existing test file is edited.
- 2026-12-31 s-Prashants-MacBook-Pro-54179e75: pre-review at `4137426`: OK, all checks passed; the card's tests 5 pass, 0 fail; review tier full (effort high).
- 2026-12-31 s-Prashants-MacBook-Pro-54179e75 (implementer): released to review at app `4137426` (CI run 52838892229 Success). Residual risks for the reviewer: a chapter title too long for the band is clipped with no overflow mark (the band is not one of AC3's fixed boxes); `checkEngine` checks only the course theme's font files at start-up, not the case theme's (Georgia, Kohinoor, Devanagari Sangam MN), and `typst-verify/fonts` holds neither Georgia nor a Devanagari face; book-model's `BookType` is still `'course'` only, so layout names its own `LaidOutType` (book-model is outside this card); `test/render-case.test.ts` copies the PDF text reader of `test/render.test.ts` (that file is not this card's) and extends it with `/ActualText` for Devanagari; the Hindi pages have no approved sample to match.
- 2026-12-31 s-Prashants-MacBook-Pro-54179e75: released to review/ (round 1). implementation at app 4137426, CI Success
- 2026-12-31 s-Prashants-MacBook-Pro-54179e75: released to in-progress/. round 1 FAIL: fixing H1, H2, M4
- 2026-12-31 s-Prashants-MacBook-Pro-54179e75: pre-review at `ff25f06`: OK, all checks passed; the card's tests 5 pass, 0 fail; review tier full (effort high).
- 2026-12-31 s-Prashants-MacBook-Pro-54179e75 (implementer): round 1 fixes at app `ff25f06` (CI run 52855860145 Success): High 1 (case tables as the Treatment row's numbered lines, a row a line; page-fit budget unchanged), High 2 (two-line long style for the band title, overflow mark on the bar), Medium 4 folded (alert row pinned); Mediums 3 and 5 filed as `p6-f05-04-lay-out-case-book.m1-hindi-caps-and-font-check`. Released to review for round 2.
- 2026-12-31 s-Prashants-MacBook-Pro-54179e75: released to review/ (round 2). round 1 fixes

## Review — round 2 outcome: SPLIT

VERDICT: FAIL (round 2). The surviving finding(s) were moved to their own
cards with fresh review loops. This card's remaining scope passed and is
closed — it is **not** parked.

| Surviving finding | Fix card |
|---|---|
| case-table-shape | `p6-f05-04-lay-out-case-book.f1-case-table-shape` |

See standards/review-loop.md#the-split.
- 2026-12-31 s-Prashants-MacBook-Pro-54179e75: round 2 FAIL; split into 1 fix card(s). Remaining scope closed, not parked.
- 2026-12-31 s-Prashants-MacBook-Pro-54179e75: Medium 2, Medium 3 and Lows 4-5 filed verbatim as `p6-f05-04-lay-out-case-book.m2-running-head-width`, `.m3-chapter-title-overflow-target`, `.m4-band-limit-and-cell-gap-tests`; Medium 3 also recorded in `p6-f05-09-attempt-makes-every-type` §Handoff log as a known input. Branch `card/p6-f05-04-lay-out-case-book` (head `ff25f06`) left unmerged for the chain (split-code-cards.md).
- 2026-12-31 s-Prashants-MacBook-Pro-54179e75: released to done/. round 2 FAIL; split to .f1; follow-ups filed
- 2026-12-31 s-Prashants-MacBook-Pro-54179e75: chain merged to app master at `612e258` by `p6-f05-04-lay-out-case-book.f1-case-table-shape.f1-label-order-on-page` (rule 3); AC1 ticked.
