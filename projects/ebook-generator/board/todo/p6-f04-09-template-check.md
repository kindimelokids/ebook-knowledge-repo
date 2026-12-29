---
id: p6-f04-09-template-check
title: "Fail a screen PDF page whose fonts, colours or spacing differ from its type's template"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/modules/validator, ebook-app/package.json]
depends_on: [p6-f04-08-readability-check, p6-f03-05-render-screen-pdf, p6-f01-02-google-sign-in]
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p6-f04-09-template-check — The template check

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

The `template` free check compares every page of the screen PDF (`ctx.files.screen`) with the values the template sets, read from `layout.compose(content, 'screen')`'s `RenderInput` (the theme's resolved tokens and fonts): a page whose fonts, colours or spacing differ fails, named `page:<n>` (feature-04 AC14, N5). With no screen file it is `not-checked`. A failure is not regenerated: the attempt fails (D10, `p6-f04-05` AC5). A PDF reading library may be added.

## Why these dependencies

`p6-f04-08` is the card before this one on `validator`; `p6-f03-05` makes the screen PDF (and follows `p6-f03-04`'s `compose`); `p6-f01-02` is the last open card on `ebook-app/package.json`.

## Acceptance criteria

- [ ] AC1 — Given Course content and its screen PDF made by `p6-f03-05`'s `render`, when `freeChecks` runs with `ctx.files.screen`, then `template` passes, its expected values taken from `layout.compose`, not from theme files or constants (map: `validator` calls `layout` for template values; `known-issues-adr.md` §ADR 0003 round 1, finding 3).
- [ ] AC2 — Given the same book rendered with one text style's font swapped, with a colour changed, and with the line spacing changed, then each page that shows the change fails `template` as `page:<n>`, with what differs in `detail` (N5).
- [ ] AC3 — Given an English and a Hindi book, then both pass, the Hindi face being the one the tokens name for Devanagari.
- [ ] AC4 — Given no `ctx.files.screen`, then `template` is `not-checked`, never `passed`.
- [ ] AC5 — Given a 300-page book, then the check finishes within 10 seconds on this Mac, and any dependency added is pinned in `ebook-app/package.json`.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Determinism over cleverness | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-04-validator.md` §Validator interface (row `freeChecks`), §Risks (row 3) | inputs, and why the values come from `compose` |
| `projects/ebook-generator/specs/features/feature-04-validator.md` §B. Free checks (AC14), §Open questions (D10) | the behaviour |
| `projects/ebook-generator/specs/SPEC.md` §Non-functional requirements (N5) | zero pages differ |
| `projects/ebook-generator/adr/0003-render-engine.md` §Decision (2) | what `RenderInput` holds |
| `projects/ebook-generator/board/todo/p6-f03-04-compose-course-book.md` §Acceptance criteria | the resolved tokens and fonts |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `validator`, `layout`), §Allowed calls (row `validator`) | the call |
| `projects/ebook-generator/specs/features/known-issues-f04.md` whole | by the rule (its header names `validator`); accounted in the plan |
| `projects/ebook-generator/adr/known-issues-adr.md` §1, §2, §4, §6 | by the rule (tagged `validator`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f03.md` §4, §6 | by the rule (tagged `validator`); accounted in the plan |

Known-issues lists by the rule for `validator` (re-run 2026-12-29): the three above; none names `package.json`.

## Out of scope

- Print interior and EPUB pages → feature 08's later slice. Reflowing EPUB styles → later.
- A difference on a page a rewrite did not touch being a warning (D4) → feature 07 (later).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high` (not payment, refund or deletion code: HANDOFF §Decisions 2026-12-28). Author: `implementer`, Sonnet 5.5 at `medium` (app code, HANDOFF §Decisions 2026-12-27, 2026-12-28).
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: written by `p5-03-plan-f04-validator` (plan `plans/feature-04-validator.md`). Not claimed.
