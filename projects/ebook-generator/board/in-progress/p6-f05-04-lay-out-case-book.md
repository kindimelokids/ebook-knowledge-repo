---
id: p6-f05-04-lay-out-case-book
title: "Lay out a reference / case book in its theme on A4: title bars, one page a case, the heading set in English or Hindi"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/src/modules/layout, ebook-app/src/modules/render, ebook-app/src/modules/languages/catalogue/f05, ebook-app/test/layout-case.test.ts, ebook-app/test/render-case.test.ts, ebook-app/test/helpers/case-book.ts]
depends_on: [p6-f05-01-write-case-book, p6-f05-02-shared-front-pages, p6-f02-17-local-order-makes-the-book, p6-languages-catalogue-per-feature, p6-f05-02-shared-front-pages.m1-theme-contract, p6-f05-02-shared-front-pages.m2-render-styles-checked]
milestone: B
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-54179e75
claimed_at: 2026-12-31T01:53:14+0530
branch: card/p6-f05-04-lay-out-case-book
created: 2026-12-29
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

- [ ] AC1 — Given valid case content in English and in Hindi, when it is composed and rendered, then its pages come in
  feature-05 AC1's order, the disclaimer page in the case theme when the content holds one (AC8;
  the theme's §Disclaimer page); the contents lists every chapter and every case under it with its page (D9); each chapter's
  title sits in a bar at the top of its first case page with no opener page, its extras after its last case (D2,
  AC18's order); each case fills exactly one page: its title, one photo and the seven parts in order; the answer key
  groups each chapter's answers under its title (AC20); the page is A4 (AC24) and no page is blank (AC2).
- [ ] AC2 — Given `caseHeadingSet` `medical` and `general`, then the seven headings are feature-05 AC13's set, in the
  book's language, from `languages` (English and Hindi added by this card); a heading key with no wording for the
  book's language fails naming the key, never falling back to another language.
- [ ] AC3 — Given a case whose part is taller than its box, when it is rendered, then `overflows` lists
  `{partRef, neededPt, boxPt}` for that part (and for a too-long title), the text is clipped to its box and the page
  count is unchanged (ADR 0003 Decision 5; `known-issues-adr.md` §ADR 0003 round 1, finding 3); given a required photo
  not made yet, its frame is drawn empty at its size with the same page count (plan Risk 6); `imagePlaces('reference-case-book', 'screen')`
  lists `cover` and `case-photo` with their pixel sizes at 300 ppi (plan §Type interface).
- [ ] AC4 — Given the case theme, then every text style of 24 pt or below resolves to 100% black ink (owner G8,
  2026-12-29; feature-05 D12: the navy headings turn black, text reversed out of a ground stays), each colour with an
  RGB and a CMYK value; two case books in the same language compose with identical style values, the theme's tokens
  (AC9, N5).
- [ ] AC5 — Given an English and a Hindi book, then the `RenderInput` carries the book's language and direction at book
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

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `medium` (app code, HANDOFF §Decisions 2026-12-27, 2026-12-28).
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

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
