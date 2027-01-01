---
id: p6-f03-05a-render-hindi
title: "A Hindi Course book's screen PDF sets Hindi first and embeds the Hindi face the tokens name"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/modules/render, ebook-app/test/render-hindi.test.ts]
depends_on: [p6-f03-05-render-screen-pdf, p6-f03-05b-match-the-approved-course-layout, p6-f05-07-lay-out-picture-book.f1-worksheet-item-text]
milestone: D
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-30
---

# p6-f03-05a-render-hindi — A Hindi book's screen PDF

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

The Hindi half of `p6-f03-05`'s former AC3 and AC4, moved to milestone D by the owner's decision "English only to
start" (2026-12-30): a Hindi Course book renders with Hindi set before any content, `/Lang hi`, and Devanagari in the
face the Indian-language tokens name, embedded.

## Why these dependencies

`p6-f03-05-render-screen-pdf` creates `render`, its Typst adapter and the book-level language input this card uses
(same module). `p6-f03-05b-match-the-approved-course-layout` (A) reworks the same element library to the approved Course
arrangement, so the Hindi book is built on it (coordinator decision 2026-12-30). `p6-f05-07-lay-out-picture-book` is milestone B's last card on `render` (after `p6-f05-02`, `-04`,
`-06`), so this D card follows B there.

## Acceptance criteria

- [ ] AC1 — Given a Hindi Course book, then the document's first rule sets `hi` before any content, the binding side
  follows the book's direction, and the PDF's `/Lang` is `hi` (ADR 0003 Decision 6).
- [ ] AC2 — Given the Indian-language tokens, then the PDF embeds Devanagari in the face they name, at its weights
  (`known-issues-renderer-bench.md` finding 2), with no glyph drawn from another face; the face's file is in the theme's
  font folder, and a missing one stops start-up naming it, as `p6-f03-05` AC5.
- [ ] AC3 — Given the same Hindi book rendered twice, then the page count is the same.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Determinism over cleverness | rules the code is reviewed against |
| `projects/ebook-generator/adr/0003-render-engine.md` §Decision | Decisions 3, 6 |
| `projects/ebook-generator/design/book-themes/indian-languages/tokens.md` §Hindi: what changes | the face and its weights |
| `projects/ebook-generator/board/done/p6-f03-05-render-screen-pdf.md` §Acceptance criteria | what this card extends |
| `projects/ebook-generator/prototypes/renderer-bench/known-issues-renderer-bench.md` whole | by the rule (`render`); AC2 is finding 2 |
| `projects/ebook-generator/adr/known-issues-adr.md` §ADR 0003 round 1, findings 2-7 (and round 2) | by the rule (`render`); round 2 finding 1 is the book-level language |

## Out of scope

- Urdu, mirroring → feature 12's later cards. Hindi words in the app → `p6-f12-*` (D).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `high`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-replan-milestones-a-f` round 1, finding 7): seeded for
  milestone D, by the coordinator's decision (owner-delegated: recommended option) on the owner's "English only to
  start". Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-29c28627: `depends_on` adds `p6-f03-05b-match-the-approved-course-layout` (coordinator decision 2026-12-30, from `p6-f03-05` round 1 finding 3). No criterion changed.
