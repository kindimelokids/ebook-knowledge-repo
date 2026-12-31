---
id: p6-f05-06-lay-out-how-to-book
title: "Lay out a how-to / guide in its theme on 6×9 in, its steps' optional pictures closing up when unfilled, English or Hindi"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/src/modules/layout, ebook-app/src/modules/render, ebook-app/src/modules/languages/catalogue/f05, ebook-app/test/layout-how-to.test.ts, ebook-app/test/render-how-to.test.ts, ebook-app/test/helpers/how-to-book.ts, ebook-app/test/helpers/pdf-runs.ts, ebook-app/test/layout-case.test.ts]
depends_on: [p6-f05-03-write-how-to-book, p6-f05-04-lay-out-case-book.f1-case-table-shape.f1-label-order-on-page, p6-languages-catalogue-per-feature, p6-f05-02-shared-front-pages.m1-theme-contract, p6-f05-02-shared-front-pages.m2-render-styles-checked]
milestone: B
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-54179e75
claimed_at: 2026-12-31T08:40:53+0530
branch: card/p6-f05-06-lay-out-how-to-book
created: 2026-12-29
---

# p6-f05-06-lay-out-how-to-book — Lay out a how-to / guide in its theme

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

`layout.compose(content, 'screen')` and `render(content, 'screen')` make a how-to / guide's screen PDF in the approved
how-to theme (2026-12-24) on 6×9 in: each chapter's title and its five parts under their headings, numbered steps
with an optional picture and caption that closes up when unfilled, the chapter's extras, the answer key and the front
pages of `p6-f05-02`, in English or Hindi. The part headings and fixed words go into `languages`.

## Why these dependencies

`p6-f05-03` (`sectionsOf('how-to-guide')`, valid how-to content). `p6-f05-04` is the card before this one on `layout`,
`render` and `languages`.

Re-moduled 2026-12-30 by `p5-a22-remodule-screens` (ADR 0011, ADR 0013): `languages` is now `catalogue/f05`. Where a sentence above says `languages`, read these entries. The entry behind each edge it keeps, as it now stands: `p6-f05-03-write-how-to-book` (no shared entry: the need above); `p6-f05-04-lay-out-case-book` (`languages/catalogue/f05`, `layout`, `render`); `p6-languages-catalogue-per-feature` (it moves the words into the catalogue folders named here, ADR 0011 Follow-ups).

`p6-f05-02-shared-front-pages.m2-render-styles-checked` (`layout`: `types.ts`, `front-matter.ts`): it makes a theme that lacks a style `render` reads, or a body that asks for a place its theme lacks, fail tsc or a layout test before this card adds its theme (owner-delegated 2026-12-30: recommended option).

## Acceptance criteria

- [ ] AC1 — Given valid how-to content in English and in Hindi, when it is composed and rendered, then its pages come in
  feature-05 AC1's order, the disclaimer page when the content holds one, in the theme's heading and body styles (AC8;
  the theme drew none);
  each chapter starts on a new page with its title, then what you will achieve, what you need,
  the numbered steps, common mistakes and how to check it worked, each under its heading, then its extras in AC18's
  order (AC14); the answer key groups answers under each chapter's title (AC20); the page is 6×9 in (AC24), no page is
  blank (AC2).
- [ ] AC2 — Given the part headings and fixed words, then they come from `languages` in the book's language (English and
  Hindi added by this card); a key with no wording for the book's language fails naming the key, with no fallback.
- [ ] AC3 — Given a step whose figure is null, when it is laid out, then no gap is left and the text closes up on that
  page and every page after it (AC22); given a filled step figure, it carries its caption in the book's language
  (AC23, D7); `imagePlaces('how-to-guide', 'screen')` lists `cover` and `step-figure` with their pixel sizes at 300 ppi
  (plan §Type interface).
- [ ] AC4 — Given the how-to theme, then every text style of 24 pt or below resolves to 100% black ink (owner G8,
  2026-12-29; feature-05 D12), each colour with an RGB and a CMYK value; two how-to books in the same language compose
  with identical style values, the theme's tokens (AC9, N5).
- [ ] AC5 — Given an English and a Hindi book, then the `RenderInput` carries the book's language and direction at book
  level (as `p6-f03-04` AC2), Hindi is set in the faces `indian-languages/tokens.md` §Hindi names, applied to the how-to
  theme's font tokens, and the PDF embeds the heading face at the theme's weight (`known-issues-renderer-bench.md`
  finding 2); the same content rendered twice gives the same page count.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Determinism over cleverness | rules the code is reviewed against |
| `projects/ebook-generator/board/done/p6-f04-02-disclaimer-page-drawn.md` §Acceptance criteria | the Course disclaimer page this type's matches (AC1) |
| `projects/ebook-generator/plans/feature-05-book-types.md` §Phase table, §Type interface, §Risks rows 1, 10 | shapes; G8's reading |
| `projects/ebook-generator/specs/features/feature-05-book-types.md` §A. Parts and page order, every type, §D. How-to / guide, §F. Extras and the answer key, §G. Image places, §H. Page size and print files | the how-to template |
| `projects/ebook-generator/adr/0003-render-engine.md` §Decision (2, 3, 5, 6) | `RenderInput`, fonts, language |
| `projects/ebook-generator/adr/0005-image-ai.md` §What a placeholder picture is (row Size) | frame sizes at 300 ppi |
| `projects/ebook-generator/design/book-themes/how-to-guide/tokens.md` | the how-to theme |
| `projects/ebook-generator/design/book-themes/how-to-guide/style-spec.md` | page frame, chapter pages, front and back matter |
| `projects/ebook-generator/design/book-themes/indian-languages/tokens.md` §Hindi: what changes | the Hindi faces |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `layout`, `render`, `languages`) | interfaces |
| `projects/ebook-generator/adr/known-issues-adr.md` §ADR 0003 round 1, findings 2-7 (and round 2) | by the rule (`render`, `layout`) |
| `projects/ebook-generator/architecture/known-issues-architecture.md` §p4-12-architecture-gate round 1, findings 2-9; §p4-12-architecture-gate round 2, findings 1-2 | by the rule (G8; `layout`) |
| `projects/ebook-generator/prototypes/renderer-bench/known-issues-renderer-bench.md` whole | by the rule (`render`); AC5 |
| `projects/ebook-generator/prototypes/print-files/known-issues-print-files.md` whole | by the rule (header: the renderer); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f12.md` whole | by the rule (header: `languages`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f02.md` §p5-01-plan-f02-order round 1, findings 4-7 | by the rule (tagged `languages`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f09.md` §p5-05-plan-f09-payments round 2, findings 11-15 | by the rule (tagged `languages`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f05.md` §p5-04-plan-f05-book-types round 1, findings 3-10 | by the rule (tagged `layout`, `render`); not fixed by the plan |

Known-issues lists by the rule for `layout`, `render`, `languages` (re-run 2026-12-29): the seven above.

## Out of scope

- Writing the how-to → `p6-f05-03`. Its fit loop and pictures → `p6-f05-09`. Print interior, wrap cover, EPUB → feature
  08's later slice.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `medium` (app code, HANDOFF §Decisions 2026-12-27, 2026-12-28).
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: written by `p5-04-plan-f05-book-types` (plan `plans/feature-05-book-types.md`). Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a (planner, `p5-a22-remodule-screens` AC3, AC5, AC6; ADR 0011 and ADR 0013 accepted): modules: `languages` → `catalogue/f05`. depends_on: + `p6-languages-catalogue-per-feature`. Why gains the entry behind each edge. No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-999d211c: `depends_on` += `p6-f05-02-shared-front-pages.m1-theme-contract`. Why: that card makes `Theme` ask only for the shared front matter's places and styles, so this type's own places and styles go in its own theme without editing `front-matter.ts` (`p6-f05-02` round 1, Medium 1). Owner-delegated 2026-12-30: recommended option. No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-0e0fb9a0: `depends_on` += `p6-f05-02-shared-front-pages.m2-render-styles-checked`. Why: that card makes tsc or a layout test fail when a type's theme lacks a style `render` reads for a part kind the type uses (`folio`, the chapter-kind styles), and tsc fail when a body asks for a place its theme lacks, so this type's theme gaps show without Typst (`p6-f05-02-shared-front-pages.m1-theme-contract` round 1, Medium 1 and Low 2). Owner-delegated 2026-12-30: recommended option. No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-0e0fb9a0 (coordinator exception to rule 6, 2026-12-30): a `chapter` part's theme must carry `contentsSection`, `calloutLabel`, `calloutText` (`KIND_STYLES`, front-matter.ts:68-83), even without extras; see p6-f05-02.m2 round 1 Low 1.
- 2026-12-31 s-Prashants-MacBook-Pro-54179e75: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-54179e75 (implementer): `modules:` widened by the card's test files, as `p6-f05-04` did (claim-protocol.md exit 0 row): four new (`test/layout-how-to.test.ts`, `test/render-how-to.test.ts`, `test/helpers/how-to-book.ts`, `test/helpers/pdf-runs.ts`) and `test/layout-case.test.ts`, whose "refuses a type it does not lay out yet" test named the how-to and now names the picture book (2 lines). No card in flight declares any of them (two `todo/` case fix cards declare `layout-case.test.ts`, and `layout`/`render` too).
