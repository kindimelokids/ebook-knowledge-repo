---
id: p6-f05-02-shared-front-pages
title: "Show every book's front pages as feature 05 says: unnumbered, a contents list that runs onto more pages, a subtitle only when there is one, no blank page"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/src/modules/layout, ebook-app/src/modules/render]
depends_on: [p6-f04-02-disclaimer-page-drawn]
milestone: B
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-999d211c
claimed_at: 2026-12-30T18:41:42+0530
branch: card/p6-f05-02-shared-front-pages
created: 2026-12-29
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

- [ ] AC1 — Given a 300-page Course book whose contents list fills more than one page, with and without a disclaimer
  page, when it is rendered, then the contents runs onto further pages, each counted, every entry's page number is
  the page the PDF starts it on, and the cover, title, copyright and contents pages carry no page number (feature-05
  AC7, A1, A3).
- [ ] AC2 — Given content with no subtitle, then the cover and title page show none and leave no gap; given one, both
  show it; the copyright page shows "©", the year of the version, the author as holder and the title, and no name,
  logo or link of the app (feature-05 AC4, AC5 as amended, D8).
- [ ] AC3 — Given the front pages and the back cover, then every text style of 24 pt or below on them resolves to 100%
  black ink (owner G8, 2026-12-29; feature-05 D12: text reversed out of a ground stays as drawn), each colour with an
  RGB and a CMYK value; two Course books in the same language compose those pages with identical style values (AC9).
- [ ] AC4 — Given N = 24 with every extra ordered and a disclaimer page, when the book is rendered, then its page size is
  A4, every chapter starts at the top of a new page, and no page of the screen PDF is blank (feature-05 AC2, AC3,
  AC24).
- [ ] AC5 — Given a second theme fixture (a copy of the course tokens with other values), when the front pages are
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

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `medium` (app code, HANDOFF §Decisions 2026-12-27, 2026-12-28).
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: written by `p5-04-plan-f05-book-types` (plan `plans/feature-05-book-types.md`). Re-cut before release: `p5-03`'s `p6-f04-02` draws the Course disclaimer page, so this card keeps the other front pages. Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73 (planner, `p5-reorder-milestones-b-to-e`): Why: `p6-f04-02` is B now; depends_on unchanged; no criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73 (planner, `p5-reorder-milestones-b-to-e` round 2): Why: the reason `p6-f04-02` is B restated; depends_on unchanged; no criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-999d211c: claimed.
