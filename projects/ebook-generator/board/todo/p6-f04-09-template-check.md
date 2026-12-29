---
id: p6-f04-09-template-check
title: "Fail a screen PDF page whose fonts, colours or spacing differ from its type's template"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/modules/validator, ebook-app/package.json]
depends_on: [p6-f04-08-readability-check, p6-f04-05-disclaimer-page-added, p6-f03-05-render-screen-pdf, p6-f01-02-google-sign-in]
milestone: M3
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

The `template` free check compares every page of the screen PDF (`ctx.files.screen`) with the values the template sets, read from `layout.compose(content, 'screen')`'s `RenderInput` (the theme's resolved tokens and fonts): a page whose fonts, colours or spacing differ fails, named `page:<n>` (feature-04 AC14, N5). It checks only a PDF that `render` made: with no screen file, with bytes that do not parse as a PDF, or with a PDF holding no text on any page (what a `render` fake hands over), it is `not-checked`, never `failed` or `unavailable`, so every earlier suite that runs on the fakes passes unchanged (plan Risk 12). A failure is not regenerated: the attempt fails (D10; `generation`'s side is `p6-f04-07` AC3). A PDF reading library may be added.

## Why these dependencies

`p6-f04-08` is the card before this one on `validator`; `p6-f03-05` makes the screen PDF (and follows `p6-f03-04`'s `compose`); `p6-f01-02` is the last open card on `ebook-app/package.json`. `p6-f04-05` builds G2's behaviour (after `p6-f04-02` draws the page), so the suites AC5 runs are all upstream: `p6-f03-08` (through `p6-f03-12`), G1 (through `p6-f04-04`) and G2 (through `p6-f04-05`); `p6-f04-07` depends on this card, so its tests are not named.

## Acceptance criteria

- [ ] AC1 — Given Course content and its screen PDF made by `p6-f03-05`'s `render`, when `freeChecks` runs with `ctx.files.screen`, then `template` passes, its expected values taken from `layout.compose`, not from theme files or constants (map: `validator` calls `layout` for template values; `known-issues-adr.md` §ADR 0003 round 1, finding 3).
- [ ] AC2 — Given the same book rendered with one text style's font swapped, with a colour changed, and with the line spacing changed, then each page that shows the change fails `template` as `page:<n>`, with what differs in `detail` (N5).
- [ ] AC3 — Given an English and a Hindi book, then both pass, the Hindi face being the one the tokens name for Devanagari; a 300-page book's check finishes within 10 seconds on this Mac, and any dependency added is pinned in `ebook-app/package.json`.
- [ ] AC4 — Given no `ctx.files.screen`, bytes that do not parse as a PDF, or a PDF with no text on any page, then `template` is `not-checked` with `detail.reason` `no-file`, `not-a-pdf` or `no-text`, never `passed`, `failed` or `unavailable`, and the call throws nothing; a PDF holding text is always checked (plan §Validator interface).
- [ ] AC5 — Given `p6-f03-08`'s suite (its writer, image, render and judge fakes), `p6-f04-03`'s groups G1 and G2, and the tests of `p6-f03-06`, `p6-f03-11`, `p6-f03-12`, `p6-f04-02`, `p6-f04-04`, `p6-f04-05`, `p6-f04-06` and `p6-f04-08` (every one upstream of this card), when this card ends, then each passes unchanged, with the render fake's bytes giving `template` `not-checked`; the commands and their results are in this card's handoff log.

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
| `projects/ebook-generator/board/done/p6-f03-04-compose-course-book.md` §Acceptance criteria | the resolved tokens and fonts |
| `projects/ebook-generator/board/done/p6-f03-08-attempt-policy-tests.md` §Acceptance criteria | the suite and fakes AC5 keeps passing |
| `projects/ebook-generator/board/done/p6-f04-03-disclaimer-tests.md` §Acceptance criteria | G1 and G2, which AC5 keeps passing |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `validator`, `layout`), §Allowed calls (row `validator`) | the call |
| `projects/ebook-generator/specs/features/known-issues-f04.md` whole | by the rule (its header names `validator`; §p5-03-plan-f04-validator rounds 1 and 2 included); accounted in the plan |
| `projects/ebook-generator/adr/known-issues-adr.md` §1, §2, §4, §6 | by the rule (tagged `validator`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f03.md` §4, §6 | by the rule (tagged `validator`); accounted in the plan |

Known-issues lists by the rule for `validator` (re-run 2026-12-29): the three above; none names `package.json`.

## Out of scope

- Print interior and EPUB pages → feature 08's later slice. Reflowing EPUB styles → later.
- A difference on a page a rewrite did not touch being a warning (D4) → feature 07 (later).
- What `generation` does with a `page:<n>` failure → `p6-f04-07` AC3. Editing `p6-f03-08`'s fakes or any earlier test → never; AC5 keeps them as they are.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high` (not payment, refund or deletion code: HANDOFF §Decisions 2026-12-28). Author: `implementer`, Sonnet 5.5 at `medium` (app code, HANDOFF §Decisions 2026-12-27, 2026-12-28).
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: written by `p5-03-plan-f04-validator` (plan `plans/feature-04-validator.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: re-cut by `p5-03`'s round 1 fix (High 1): AC4 says what `template` does with a render fake's bytes (`not-checked`), AC5 walks every earlier suite forward; old AC3 and AC5 merged. Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: `p5-03-plan-f04-validator.f1-suite-walk-upstream-only`: depends on `p6-f04-05` too, and AC5 names only upstream cards' tests (no `p6-f04-07`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator edit 2026-12-29 (p5-11 round 1, High 2): Files to load names these 3 upstream cards in `board/done/`, not `board/todo/` (`p6-f03-04`, `p6-f03-08`, `p6-f04-03`; each is upstream, so it is in `done/` when this card can be claimed). No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb (architect, `p6-f02-map-sync-2` round 1 High 1; coordinator decision 2026-12-29, owner-delegated: fail closed): every `validator.freeChecks` call this card makes or tests must pass `ctx.createdAt`, the `Version.createdAt` the version will carry (required; missing or malformed, the `schema` check fails, never `not-checked`) (map rows `validator`, `library`; choices A24; known-issues-architecture-part2.md open item 3). No criterion changed here; the coordinator brings the AC text level.
