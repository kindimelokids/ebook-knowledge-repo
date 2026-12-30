---
id: p6-f03-13-progress-page
title: "Watch a book being made on its order's page: stages, counts, attempts, delay, ready or ended"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/app/orders, ebook-app/src/modules/orders, ebook-app/src/modules/languages/catalogue/f03, ebook-app/src/modules/ui-kit, ebook-app/test/orders-progress-page.test.ts, ebook-app/test/orders-draft.test.ts, ebook-app/test/orders-form.test.ts, ebook-app/test/order-form-app.test.ts, ebook-app/test/languages.test.ts, ebook-app/test/ui-kit.test.ts, ebook-app/test/helpers/explore.ts, ebook-app/test/helpers/rendered.ts, ebook-app/test/rendered-words.test.ts]
depends_on: [p6-f03-12-attempts-to-the-callers-policy, p6-f02-15-failed-order-refund, p6-languages-catalogue-per-feature]
milestone: C
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p6-f03-13-progress-page — Watch a book being made on its order's page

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

The order's page (A10: the record from `p6-f02-12`, the ended state from `p6-f02-15`) shows the book being made from `generation.status`: each stage marked done, in progress or to come, the counts, "attempt k of 4", the delay, and the change to ready or ended, within 10 seconds and without a reload.

## Why these dependencies

`p6-f03-12` (`status`). `p6-f02-15` is the f02 chain's last card on `src/app`, `orders`, `languages` and builds the ended state this page shows.

Re-moduled 2026-12-30 by `p5-a22-remodule-screens` (ADR 0011, ADR 0013): `src/app` is now `src/app/orders`; `languages` is now `catalogue/f03`. Where a sentence above says `src/app` or `languages`, read these entries. The entry behind each edge it keeps, as it now stands: `p6-f03-12-attempts-to-the-callers-policy` (no shared entry: the need above); `p6-f02-15-failed-order-refund` (`orders`, `src/app/orders` and 8 shared test files); `p6-languages-catalogue-per-feature` (it moves the words into the catalogue folders named here, ADR 0011 Follow-ups).

## Acceptance criteria

- [ ] AC1 — Given a running order, when its owner opens its page, then it lists contents, chapters written "k of n", images made "k of m" (m = `status`'s `images.total`, max(the tier's `imageCount`, 1 + chapters), plan Risk 18; none at m = 0), checking, making the file, and ready, each marked done, in progress or to come from `generation.status` (feature-03 AC1, A6; A10 `#s-progress`).
- [ ] AC2 — Given the page open, when a stage changes its mark, a count goes up, or the order becomes ready or ended, then the page shows it within 10 seconds with no reload (feature-03 AC2, D1); closed and opened again later, it shows the stage reached (AC3).
- [ ] AC3 — Given attempt k of 4 starting, then the page shows "attempt k of 4" with no technical reason and every stage to come again (AC11, D2; A10 `#s-attempt`); given the order late, it says the book is delayed and will arrive or be refunded within 24 hours (AC12; A10 `#s-recov`), unless the order has ended, which wins (D3).
- [ ] AC4 — Given any state, then no control cancels, pauses or changes the order (AC4); an ended order shows only `p6-f02-15`'s ended state, the record beside what was returned, with no stage list (AC16, AC17, D4); a delivered one shows every stage done and "ready" (AC6; A10 `#s-success`).
- [ ] AC5 — Given English or Hindi and a 360 px window, then every word comes from `languages` and the phone view has no sideways scroll, as `p6-f02-01` AC5 (owner 2026-12-24: phone matters).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Error handling | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-03-generation.md` §Phase table, §Generation interface (`status`), §Risks row 18 | what the page reads; m |
| `projects/ebook-generator/specs/features/feature-03-generation.md` §Acceptance criteria (AC1-AC4, AC11, AC12, AC16, AC17), §Open questions (D1-D4) | the behaviour |
| `projects/ebook-generator/board/done/p6-f02-15-failed-order-refund.md` §Acceptance criteria | the ended state already on the page |
| `projects/ebook-generator/design/app/direction-2/a10-order-progress.html` | A10: progress, attempt, recov, fatal, success |
| `projects/ebook-generator/design/app/direction-2/tokens.md` | the only values a screen uses |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `orders`, `generation`), §Allowed calls (row `orders`) | interfaces |
| `projects/ebook-generator/specs/features/known-issues-f03.md` INDEX only | every entry is accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f02.md` whole | by the rule (its header names `order`, so `orders`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f12.md` whole | by the rule (its header names `languages`); accounted in the plan |

Known-issues lists by the rule for `orders`, `languages`, `ui-kit`, `app` (re-run 2026-12-29): `known-issues-f02.md` and `known-issues-f12.md`, whole.

## Out of scope

- A previewed order's first stages (AC5) → the later previews plan. The admin's not-ended list → feature 11.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `medium` (app code, HANDOFF §Decisions 2026-12-27, 2026-12-28).
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: written by `p5-02-plan-f03-generation` (plan `plans/feature-03-generation.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: p5-02 round 1, High 1: AC1 names where m comes from.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: `p5-02-plan-f03-generation.f1-image-count-per-chapter`: AC1's m is status's images.total, max(T, 1 + chapters) (plan Risk 18 (c)).
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator edit 2026-12-29 (p5-11 round 1, High 2): Files to load names this upstream card in `board/done/`, not `board/todo/` (`p6-f02-15`; each is upstream, so it is in `done/` when this card can be claimed). No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-speedup-milestones` AC1): `ebook-app/test` in `modules:` replaced by the exact test files this card creates or edits, so cards on other test files can run beside it (`claim.sh` compares exact strings). The new test file is named `ebook-app/test/orders-progress-page.test.ts`. The shared helpers `test/helpers/conditionals.ts`, `explore.ts`, `rendered.ts` and `test/rendered-words.test.ts` stay named (the coordinator's note above: `KNOWN` and the drive); the module's existing test files are named because this card already holds that module. A test file or helper not in `modules:` is an undeclared module: claim-protocol §Module exclusivity. No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-replan-milestones-a-f` round 1, finding 9): milestone A's `p6-f02-17-local-order-makes-the-book` (done before this card) already builds a local order's page: the stage and counts from `generation.status`, refreshed while it runs, ready with a link, could-not-be-made with the failure, not found for another user's order, the form for an open one. Extend that page and its tests rather than creating a second one; the criteria here are unchanged.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a (planner, `p5-a22-remodule-screens` AC3, AC5, AC6; ADR 0011 and ADR 0013 accepted): modules: `src/app`, `languages` → `src/app/orders`; `catalogue/f03`. depends_on: + `p6-languages-catalogue-per-feature`. Why gains the entry behind each edge. No criterion changed.
- 2026-12-31 s-Prashants-MacBook-Pro-8ed7bbeb (implementer, `p6-f02-01-order-form.m2-gathered` AC5): the list of conditionals that draw words moved out of `test/helpers/conditionals.ts` into a list each module owns: `src/modules/<m>/conditionals.known.ts`, and for `src/app` one `src/app/<route>/conditionals.known.ts` in each route folder that has one (never at `src/app`'s root). A conditional this card adds goes in the list of the module or route folder it is in, which this card already holds. `ebook-app/test/helpers/conditionals.ts` is off `modules:`, and the coordinator's 2026-12-29 line (m1 round 2 finding 3) is removed, as that AC asks. `explore.ts`, `rendered.ts` and `rendered-words.test.ts` stay: the drive, the seeded orders and the sample addresses of a new route are still edited there. No criterion changed.
