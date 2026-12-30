---
id: p6-f03-14-ready-notice
title: "Get told the book is ready, by email and in the app, with a link to it"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/app/notices, ebook-app/src/app/composition.ts, ebook-app/src/modules/orders, ebook-app/src/modules/notifications, ebook-app/src/modules/languages/catalogue/f03, ebook-app/src/modules/ui-kit, ebook-app/test/notifications-ready.test.ts, ebook-app/test/orders-draft.test.ts, ebook-app/test/orders-form.test.ts, ebook-app/test/order-form-app.test.ts, ebook-app/test/languages.test.ts, ebook-app/test/ui-kit.test.ts, ebook-app/test/helpers/explore.ts, ebook-app/test/helpers/rendered.ts, ebook-app/test/rendered-words.test.ts]
depends_on: [p6-f03-13-progress-page, p6-languages-catalogue-per-feature]
milestone: C
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p6-f03-14-ready-notice — Get told the book is ready, by email and in the app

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

When an order's book is delivered, the user gets one ready notice, by email (the local log) and in the app, naming the book and linking to it in My Library, no earlier than the book is there. The app's notices list (A18) shows it, and every notice about an order links to that order's page.

## Why these dependencies

`p6-f03-13`, the card before this one on `src/app`, `orders`, `languages`, `ui-kit`; it follows `p6-f03-09` (`notify`, `notices`) and `p6-f02-14` (the `JobSucceeded` handler) in the chain. `p6-f01-04` now follows this card on `languages` (`p5-reorder-milestones-b-to-e` round 2: B before C before D before E).

Re-moduled 2026-12-30 by `p5-a22-remodule-screens` (ADR 0011, ADR 0013): `src/app` is now `src/app/notices`, `src/app/composition.ts`; `languages` is now `catalogue/f03`. Where a sentence above says `src/app` or `languages`, read these entries. The entry behind each edge it keeps, as it now stands: `p6-f03-13-progress-page` (`languages/catalogue/f03`, `orders`, `ui-kit` and 9 shared test files); `p6-languages-catalogue-per-feature` (it moves the words into the catalogue folders named here, ADR 0011 Follow-ups).

## Acceptance criteria

- [ ] AC1 — Given its own job's `JobSucceeded`, when `p6-f02-14`'s handler marks the order delivered, then in that handler `orders` calls `notifications.notify(userId, 'book-ready', {title, link}, {key: '<orderId>:ready'})` once; the email and the in-app notice come after the version is in the library and within 1 minute (feature-03 AC8).
- [ ] AC2 — Given a redelivered `JobSucceeded`, then nothing more is sent; an order that ended never gets a ready notice (AC17); an order delivered after its delay notice gets the same ready notice (AC13).
- [ ] AC3 — Given the user's notices, when they open the notices list (A18), then it shows them newest first with the unread marked, each notice about an order linking to its order page and the ready notice to the book in My Library, and opening one marks it read (feature-03 D5).
- [ ] AC4 — Given English or Hindi, then the ready notice's words, in the email and in the app, come from `languages`, name the book and say where it is (A18 `#s-success`).
- [ ] AC5 — Given a 360 px window, then the notices list has no sideways scroll, as `p6-f02-01` AC5.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Error handling | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-03-generation.md` §Phase table, §Generation interface (`JobSucceeded`) | what the handler receives |
| `projects/ebook-generator/specs/features/feature-03-generation.md` §Acceptance criteria (AC8, AC13, AC17), §Open questions (D5) | the behaviour |
| `projects/ebook-generator/board/done/p6-f02-14-deadlines-and-delay-notice.md` §Acceptance criteria | the handler this card extends |
| `projects/ebook-generator/design/app/direction-2/a18-notices.html` | A18: the notices and their list |
| `projects/ebook-generator/design/app/direction-2/tokens.md` | the only values a screen uses |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `orders`, `notifications`) | interfaces |
| `projects/ebook-generator/specs/features/known-issues-f03.md` INDEX only | every entry is accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f02.md` whole | by the rule (its header names `order`, so `orders`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f12.md` whole | by the rule (its header names `languages`); accounted in the plan |

Known-issues lists by the rule for `orders`, `notifications`, `languages`, `ui-kit`, `app` (re-run 2026-12-29): the two above, whole (f02 §4 names `notifications`).

## Out of scope

- "Chapter 1 differs from the preview" (AC10) → the later previews plan. Texts to phone-only accounts → `p5-07`.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `medium` (app code, HANDOFF §Decisions 2026-12-27, 2026-12-28).
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: written by `p5-02-plan-f03-generation` (plan `plans/feature-03-generation.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator edit 2026-12-29 (p5-11 round 1, High 2): Files to load names this upstream card in `board/done/`, not `board/todo/` (`p6-f02-14`; each is upstream, so it is in `done/` when this card can be claimed). No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-speedup-milestones` AC1): `ebook-app/test` in `modules:` replaced by the exact test files this card creates or edits, so cards on other test files can run beside it (`claim.sh` compares exact strings). The new test file is named `ebook-app/test/notifications-ready.test.ts`. The shared helpers `test/helpers/conditionals.ts`, `explore.ts`, `rendered.ts` and `test/rendered-words.test.ts` stay named (the coordinator's note above: `KNOWN` and the drive); the module's existing test files are named because this card already holds that module. A test file or helper not in `modules:` is an undeclared module: claim-protocol §Module exclusivity. No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73 (planner, `p5-reorder-milestones-b-to-e`): depends_on += `p6-f01-04` (the card before it on `languages`, after B's `p6-f03-15`). Why rewritten; no criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73 (planner, `p5-reorder-milestones-b-to-e` round 2): depends_on back to `p6-f03-13` only; `p6-f01-04` follows this card. Why rewritten; no criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a (planner, `p5-a22-remodule-screens` AC3, AC5, AC6; ADR 0011 and ADR 0013 accepted): modules: `src/app`, `languages` → `src/app/notices`, `src/app/composition.ts`; `catalogue/f03`. depends_on: + `p6-languages-catalogue-per-feature`. Why gains the entry behind each edge. No criterion changed.
- 2026-12-31 s-Prashants-MacBook-Pro-8ed7bbeb (implementer, `p6-f02-01-order-form.m2-gathered` AC5): the list of conditionals that draw words moved out of `test/helpers/conditionals.ts` into a list each module owns: `src/modules/<m>/conditionals.known.ts`, and for `src/app` one `src/app/<route>/conditionals.known.ts` in each route folder that has one (never at `src/app`'s root). A conditional this card adds goes in the list of the module or route folder it is in, which this card already holds. `ebook-app/test/helpers/conditionals.ts` is off `modules:`, and the coordinator's 2026-12-29 line (m1 round 2 finding 3) is removed, as that AC asks. `explore.ts`, `rendered.ts` and `rendered-words.test.ts` stay: the drive, the seeded orders and the sample addresses of a new route are still edited there. No criterion changed.
