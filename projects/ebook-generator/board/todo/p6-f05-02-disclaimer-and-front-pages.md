---
id: p6-f05-02-disclaimer-and-front-pages
title: "Show a book's disclaimer page on its own page after the copyright page, with the front pages unnumbered and the contents running onto more pages"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/modules/layout, ebook-app/src/modules/render]
depends_on: [p6-f03-05-render-screen-pdf]
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p6-f05-02-disclaimer-and-front-pages — The disclaimer page and the front pages every type shares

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

A book whose content holds a disclaimer page shows it as its own page right after the copyright page and before the
contents (feature-05 AC8), and the front pages every type shares behave as feature-05 AC1-AC7 say: no page number on
the cover, title, copyright and contents pages, a contents list that runs onto as many pages as it needs, a subtitle
only when there is one, and no blank page. Built on the Course book `p6-f03-04` and `-05` made, in `layout`'s shared
front matter, so each later type (`p6-f05-04`, `-06`, `-07`) gets it by composing the same pages.

## Why these dependencies

`p6-f03-05-render-screen-pdf` is the last card on `render`, and through `p6-f03-04` on `layout`.

## Acceptance criteria

- [ ] AC1 — Given Course content with a `disclaimerPage` (schema 1.1: its wordings' headings and paragraphs), English and
  Hindi, when it is composed and rendered, then the page is its own page right after the copyright page and before the
  contents, each wording under its heading in the book's language, and it counts in the page total; given content
  with no `disclaimerPage`, then no such page exists (feature-05 AC1, AC8; the case theme's §Disclaimer page drawing).
- [ ] AC2 — Given a 300-page Course book whose contents list fills more than one page, when it is rendered, then the
  contents runs onto further pages, each counted, each entry's page number is the page the PDF starts it on, and the
  cover, title, copyright and contents pages carry no page number (feature-05 AC7, A1, A3).
- [ ] AC3 — Given content with no subtitle, then the cover and title page show none and leave no gap; the copyright page
  shows "©", the year of the version, the author as holder and the title, and no name, logo or link of the app
  (feature-05 AC4, AC5 as amended, D8).
- [ ] AC4 — Given the disclaimer and front pages, then every text style of 24 pt or below on them resolves to 100% black
  ink (owner G8, 2026-12-29; feature-05 D12: text reversed out of a ground stays as drawn), each colour with an RGB and
  a CMYK value; two Course books in the same language compose those pages with identical style values (AC9).
- [ ] AC5 — Given N = 24 with every extra ordered and a disclaimer page, when the book is rendered, then its page size is
  A4, every chapter starts at the top of a new page, and no page of the screen PDF is blank (feature-05 AC2, AC3, AC24).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Determinism over cleverness | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-05-book-types.md` §Phase table, §Type interface, §Risks row 1 | G8's reading |
| `projects/ebook-generator/specs/features/feature-05-book-types.md` §Terms used here, §A. Parts and page order, every type, §Assumptions (A1, A3), §Open questions (D8, D12) | the front pages |
| `projects/ebook-generator/architecture/book-schema.md` §Parts of a book: stored or composed, §Field trace (rows `BookContent.disclaimerPage`, `DisclaimerPage.*`) | what is stored, what composed |
| `projects/ebook-generator/adr/0003-render-engine.md` §Decision (2, 3, 4, 6) | `RenderInput`, fonts, screen RGB, language |
| `projects/ebook-generator/design/book-themes/course-workbook/style-spec.md` | the course front matter |
| `projects/ebook-generator/design/book-themes/reference-case-book/style-spec.md` §Disclaimer page, §Running heads, page numbers, margins | the disclaimer page's drawing |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `layout`, `render`) | interfaces |
| `projects/ebook-generator/architecture/known-issues-architecture.md` §p4-12-architecture-gate round 1, findings 2-9; §p4-12-architecture-gate round 2, findings 1-2 | by the rule (`layout`; tagged none); finding 4 is G8 |
| `projects/ebook-generator/adr/known-issues-adr.md` §ADR 0003 round 1, findings 2-7 (and round 2) | by the rule (`render`, `layout`) |
| `projects/ebook-generator/prototypes/renderer-bench/known-issues-renderer-bench.md` whole | by the rule (`render`) |
| `projects/ebook-generator/prototypes/print-files/known-issues-print-files.md` whole | by the rule (header: the renderer); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f08.md` §Medium, entry m1-small-text-black-vs-template | the G8 question, settled by the owner |

Known-issues lists by the rule for `layout`, `render` (re-run 2026-12-29): the five above; `known-issues-f05.md` is
accounted in the plan (INDEX only here).

## Out of scope

- What the disclaimer page says and when a book gets one → `p5-03`'s cards (feature-04 AC23-AC27). The other types'
  pages → `p6-f05-04`, `-06`, `-07`. Print interior and wrap cover → feature 08's later slice.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `medium` (app code, HANDOFF §Decisions 2026-12-27, 2026-12-28).
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: written by `p5-04-plan-f05-book-types` (plan `plans/feature-05-book-types.md`). Not claimed.
