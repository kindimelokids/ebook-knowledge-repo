---
id: p6-f05-07-lay-out-picture-book
title: "Lay out a children's picture book in its theme on 8.5×8.5 in: one picture a page, its extras once at the end, English or Hindi"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/src/modules/layout, ebook-app/src/modules/render, ebook-app/src/modules/languages/catalogue/f05, ebook-app/test/layout-picture.test.ts, ebook-app/test/render-picture.test.ts, ebook-app/test/helpers/picture-book.ts, ebook-app/test/layout-case.test.ts, ebook-app/test/layout.test.ts]
depends_on: [p6-f05-05-write-picture-book, p6-f05-06-lay-out-how-to-book, p6-languages-catalogue-per-feature, p6-f05-02-shared-front-pages.m1-theme-contract, p6-f05-02-shared-front-pages.m2-render-styles-checked]
milestone: B
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-54179e75
claimed_at: 2026-12-31T10:54:15+0530
branch: card/p6-f05-07-lay-out-picture-book
created: 2026-12-29
---

# p6-f05-07-lay-out-picture-book — Lay out a children's picture book in its theme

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

`layout.compose(content, 'screen')` and `render(content, 'screen')` make a picture book's screen PDF in the approved
picture-book theme (2026-12-24) on 8.5×8.5 in: short titled parts, each content page one large picture and its 1 to 3
sentences in a fixed text box whose overflow `render` reports, the extras once in "Let's talk and play" after the last
part, then the answer key, and the front pages of `p6-f05-02`, in English or Hindi. Its fixed words go into
`languages`.

## Why these dependencies

`p6-f05-05` (`sectionsOf('picture-book')`, valid picture content). `p6-f05-06` is the card before this one on `layout`,
`render` and `languages`.

Re-moduled 2026-12-30 by `p5-a22-remodule-screens` (ADR 0011, ADR 0013): `languages` is now `catalogue/f05`. Where a sentence above says `languages`, read these entries. The entry behind each edge it keeps, as it now stands: `p6-f05-05-write-picture-book` (no shared entry: the need above); `p6-f05-06-lay-out-how-to-book` (`languages/catalogue/f05`, `layout`, `render`); `p6-languages-catalogue-per-feature` (it moves the words into the catalogue folders named here, ADR 0011 Follow-ups).

`p6-f05-02-shared-front-pages.m2-render-styles-checked` (`layout`: `types.ts`, `front-matter.ts`): it makes a theme that lacks a style `render` reads, or a body that asks for a place its theme lacks, fail tsc or a layout test before this card adds its theme (owner-delegated 2026-12-30: recommended option).

## Acceptance criteria

- [ ] AC1 — Given valid picture-book content in English and in Hindi, with extras and without, when it is composed and
  rendered, then its pages come in feature-05 AC1's order, the disclaimer page when the content holds one,
  in the theme's heading and body styles (AC8; the theme drew none); each part's title is on its first page and every content
  page holds one large picture and its sentences (AC15); no page carries the checklist and no extras sit between parts
  (AC16); with extras, "Let's talk and play" comes once after the last part, then the answer key grouped under it
  (AC17, AC20 as amended); without, neither; the contents lists it (AC7); the page is 8.5×8.5 in (AC24), none blank (AC2).
- [ ] AC2 — Given a page whose text is taller than its box, when it is rendered, then `overflows` lists
  `{partRef, neededPt, boxPt}` for that page, the text is clipped to its box and the page count is unchanged (ADR 0003
  Decision 5); given a picture not made yet, its frame is drawn empty at its size with the same page count (plan Risk 6).
- [ ] AC3 — Given the fixed words ("Let's talk and play", the extras' headings, the answer key's), then they come from
  `languages` in the book's language (English and Hindi added by this card); a key with no wording for it fails naming
  the key, with no fallback; the pictures carry no caption (AC23, D7).
- [ ] AC4 — Given the picture-book theme, then every text style of 24 pt or below resolves to 100% black ink (owner G8,
  2026-12-29; feature-05 D12: the coloured story text turns black, text reversed out of a ground stays), each colour
  with an RGB and a CMYK value; two picture books in the same language compose with identical style values (AC9, N5).
- [ ] AC5 — Given an English and a Hindi book, then the `RenderInput` carries the book's language and direction at book
  level (as `p6-f03-04` AC2), Hindi is set in the faces `indian-languages/tokens.md` §Hindi names, applied to the
  picture theme's font tokens, the PDF embeds each face it uses (`known-issues-renderer-bench.md` finding 2), and
  `imagePlaces('picture-book', 'screen')` lists `cover` and `story-picture` with their pixel sizes at 300 ppi (plan
  §Type interface; `known-issues-adr.md` §ADR 0005 round 1, finding 3).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Determinism over cleverness | rules the code is reviewed against |
| `projects/ebook-generator/board/done/p6-f04-02-disclaimer-page-drawn.md` §Acceptance criteria | the Course disclaimer page this type's matches (AC1) |
| `projects/ebook-generator/plans/feature-05-book-types.md` §Phase table, §Type interface, §Risks rows 1, 6, 10 | shapes; G8's reading; empty frames |
| `projects/ebook-generator/specs/features/feature-05-book-types.md` §Terms used here (Content page), §A. Parts and page order, every type, §E. Children's picture book, §F. Extras and the answer key, §G. Image places, §H. Page size and print files | the picture template |
| `projects/ebook-generator/adr/0003-render-engine.md` §Decision (2, 3, 5, 6) | `RenderInput`, fonts, overflow marks, language |
| `projects/ebook-generator/adr/0005-image-ai.md` §What a placeholder picture is (row Size) | frame sizes at 300 ppi |
| `projects/ebook-generator/design/book-themes/picture-book/tokens.md` | the picture theme |
| `projects/ebook-generator/design/book-themes/picture-book/STYLE.md` | story page, front and back matter, extras |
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

Known-issues lists by the rule for `layout`, `render`, `languages` (re-run 2026-12-29): the seven above;
`known-issues-f05.md` is accounted in the plan.

## Out of scope

- Writing the story → `p6-f05-05`. Its whole-page fit and pictures → `p6-f05-09`. Urdu mirroring → feature 12's later
  launch. Print interior, wrap cover, fixed-layout EPUB → feature 08's later slice.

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
- 2026-12-31 s-Prashants-MacBook-Pro-54179e75 (implementer): `modules:` widened, before any code, by the card's test files (claim-protocol.md exit 0 row, as `p6-f05-06` did): three new (`test/layout-picture.test.ts`, `test/render-picture.test.ts`, `test/helpers/picture-book.ts`), and `test/layout-case.test.ts` and `test/layout.test.ts`, whose "refuses a type it does not lay out yet" tests name the picture book, which this card lays out (each now names a type no template has). No card in `in-progress/` or `review/` declares any of them (`todo/` `p6-f03-05b…m2` declares `layout.test.ts`, `p6-f05-04…m2` `layout-case.test.ts`).
