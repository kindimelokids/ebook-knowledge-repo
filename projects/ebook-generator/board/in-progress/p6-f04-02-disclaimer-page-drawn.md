---
id: p6-f04-02-disclaimer-page-drawn
title: "Show a book's disclaimer page as its own page after the copyright page, in English and Hindi"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/src/modules/layout, ebook-app/src/modules/render, ebook-app/test/layout.test.ts, ebook-app/test/render.test.ts]
depends_on: [p6-f03-05-render-screen-pdf]
milestone: B
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-747442ec
claimed_at: 2026-12-30T14:34:28+0530
branch: card/p6-f04-02-disclaimer-page-drawn
created: 2026-12-29
---

# p6-f04-02-disclaimer-page-drawn — Draw the disclaimer page in the Course book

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

When a Course book's content holds a `disclaimerPage`, `layout.compose(content, 'screen')` draws it as its own page right after the copyright page and before the contents page (feature-05 AC8), one block per wording (its heading, then its paragraphs) in the course theme, in the book's language; with no page, nothing changes. The rendered screen PDF is then one or more pages longer, which generation's fit accounts for (`p6-f04-05`). The other three types' templates get the page with their own cards (`p5-04`, plan Risk 1).

## Why these dependencies

`p6-f03-05` renders the screen PDF and counts its pages, and follows `p6-f03-04`, the last open card on `layout`, which composes the Course book.

## Acceptance criteria

- [ ] AC1 — Given Course content whose `disclaimerPage` holds one wording, when `compose(content, 'screen')` runs, then the `RenderInput` has the disclaimer page as its own page after the copyright page and before the contents page (feature-05 AC8), with the wording's heading and paragraphs and no engine string (ADR 0003 Decision 2).
- [ ] AC2 — Given a page with three wordings (a ticked book in which no kind was found, feature-04 AC26), then each kind's heading and paragraphs appear in the order medical, legal, financial, and the page continues onto a second page rather than shrinking text or overflowing a fixed box (ADR 0003 Decision 5).
- [ ] AC3 — Given an English and a Hindi book, then the page is set in the course theme's body and heading styles for that script, every text of 24 pt or below in 100% black (owner G8), and the Hindi wording shows in the face the Indian-language tokens name.
- [ ] AC4 — Given content with `disclaimerPage: null`, then `compose`'s output is the same as before this card, and a render's page count is unchanged.
- [ ] AC5 — Given the same content rendered with and without its page (`p6-f03-05`'s `render`), then the page count differs by the disclaimer page's pages and nothing else moves out of order.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Determinism over cleverness | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-04-validator.md` §Phase table, §Risks (row 1) | why this card draws the Course page and `p5-04` the others |
| `projects/ebook-generator/specs/features/feature-05-book-types.md` §A. Parts and page order, every type (AC8) | where the page goes |
| `projects/ebook-generator/specs/features/feature-04-validator.md` §E. Disclaimer page (AC26) | one wording per kind, or all three |
| `projects/ebook-generator/adr/0003-render-engine.md` §Decision (2, 5) | `RenderInput`, overflow |
| `projects/ebook-generator/board/done/p6-f03-04-compose-course-book.md` §Acceptance criteria | the compose this card extends |
| `projects/ebook-generator/architecture/book-schema.md` §Parts of a book: stored or composed | the page is stored, not composed |
| `projects/ebook-generator/architecture/module-map.md` §Modules (row `layout`) | interface |
| `projects/ebook-generator/adr/known-issues-adr.md` §6 | by the rule (tagged `layout`); accounted in the plan |
| `projects/ebook-generator/architecture/known-issues-architecture.md` §6 | by the rule (tagged `layout`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f04.md` INDEX only | the feature's list; every entry is accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f04.md` §p5-03-plan-f04-validator round 2, findings 3-6 | by the rule (tagged `generation`, `orders`, `notifications`, `languages`, `layout`); the plan's round 2 findings left open, accounted in the plan |

Known-issues lists by the rule for `layout` (re-run 2026-12-29): the two sections above, and the plan's round 2 section (tagged `layout`).

## Out of scope

- The disclaimer page in the case, how-to and picture-book templates → `p5-04`'s cards (plan Risk 1).
- Deciding whether a book has the page, and its wording → `p6-f04-05`, `p6-f04-01`.
- Print interior and EPUB pages → feature 08's later slice.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high` (not payment, refund or deletion code: HANDOFF §Decisions 2026-12-28). Author: `implementer`, Sonnet 5.5 at `medium` (app code, HANDOFF §Decisions 2026-12-27, 2026-12-28).
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: written by `p5-03-plan-f04-validator` (plan `plans/feature-04-validator.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator edit 2026-12-29 (p5-11 round 1, High 2): Files to load names this upstream card in `board/done/`, not `board/todo/` (`p6-f03-04`; each is upstream, so it is in `done/` when this card can be claimed). No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73 (planner, `p5-reorder-milestones-b-to-e`): milestone C → B: `p6-f05-02` (B) waits on it, and `p6-f12-04` (D, outside this card's `modules:`) waits only on `p6-f05-07` and shares `layout`, so this card can only come before B's layout cards. depends_on and criteria unchanged.
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73 (planner, `p5-reorder-milestones-b-to-e` round 2): round 2: stays B. Every B type card draws or tests the disclaimer page this card draws (`p6-f05-02` AC1, AC4; `p6-f05-04`, `-06`, `-07` AC1 match it), so it is B's scope; moving the waiting cards to C would leave B with no book type.
- 2026-12-30 s-Prashants-MacBook-Pro-747442ec: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-747442ec: released to todo/. SCOPE STOP, no code written: drawing the page needs ebook-app/src/modules/render, which modules: does not declare. layout.compose only emits RenderInput parts; the Typst element library that draws each part kind is render's (ADR 0003 Decision 2; src/modules/render/adapters/typst/book.typ, the draw dictionary dispatches on part.kind, so a new 'disclaimer' part throws in render and AC5, which needs a real render, cannot pass). No existing part kind fits a heading-plus-paragraphs page without misusing it. Sibling cards that draw the same page (p6-f05-02, -04) declare layout + render. Planner: re-cut modules to [layout, render]; note p6-f03-05b-match-the-approved-course-layout.m1-gathered (todo, layout + render) will then contend for the same modules. Worktree and branch removed.
- 2026-12-30 coordinator: modules re-cut to add `render` and the layout and render test files: drawing a page kind is `book.typ`'s `draw` table in render (ADR 0003 Decision 2), as p6-f05-02 and p6-f05-04 already declare. `p6-f03-05b…m1-gathered` (side, same modules) now waits on this card.
- 2026-12-30 s-Prashants-MacBook-Pro-747442ec: claimed.
