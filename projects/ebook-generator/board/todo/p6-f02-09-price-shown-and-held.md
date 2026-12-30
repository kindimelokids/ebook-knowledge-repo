---
id: p6-f02-09-price-shown-and-held
title: "See the order's per-book price before paying, held while the order is unchanged"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/app/new, ebook-app/src/modules/languages/catalogue/f02, ebook-app/src/modules/orders, ebook-app/test/orders-price.test.ts, ebook-app/test/orders-draft.test.ts, ebook-app/test/orders-form.test.ts, ebook-app/test/order-form-app.test.ts, ebook-app/test/languages.test.ts, ebook-app/test/helpers/explore.ts, ebook-app/test/helpers/rendered.ts, ebook-app/test/rendered-words.test.ts]
depends_on: [p6-f02-03-quote-tests, p6-f02-08-form-complete-and-pages, p6-f02-map-sync, p6-f02-17-local-order-makes-the-book, p6-f08-06-my-library-list, p6-languages-catalogue-per-feature]
milestone: C
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p6-f02-09-price-shown-and-held — See the per-book price before paying, held while the order is unchanged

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

A complete order whose topic passed the check shows its summary and per-book price from `catalog` before any payment,
and the price seen holds while the order is open and unchanged; a changed order, or one left and reopened, is priced
again first. Locally every quote is in rupees until feature 09 decides the billing country (plan Risk 10).

## Why these dependencies

`p6-f02-03-quote-tests` (the orders-level hold tests), `p6-f02-08-form-complete-and-pages` (a complete draft, and the
same modules; through it `catalog`). `p6-f02-17` (A). `p6-f08-06-my-library-list` is B's last card on `src/app`, `languages` and `orders`, so C's chain starts after B's (`p5-reorder-milestones-b-to-e` round 2; `p6-f08-07`, B's last before, moved to C after `p6-f09-10` by `p5-reorder-milestones-b-to-e.f2-f08-07-needs-notifications`).

Re-moduled 2026-12-30 by `p5-a22-remodule-screens` (ADR 0011, ADR 0013): `src/app` is now `src/app/new`; `languages` is now `catalogue/f02`. Where a sentence above says `src/app` or `languages`, read these entries. The entry behind each edge it keeps, as it now stands: `p6-f02-03-quote-tests` (done); `p6-f02-08-form-complete-and-pages` (done); `p6-f02-map-sync` (done); `p6-f02-17-local-order-makes-the-book` (done); `p6-f08-06-my-library-list` (`orders`); `p6-languages-catalogue-per-feature` (it moves the words into the catalogue folders named here, ADR 0011 Follow-ups).

## Acceptance criteria

- [ ] AC1 — Given `p6-f02-03`'s orders-level tests, when this card ends, then each passes, unchanged.
- [ ] AC2 — Given a complete, in-range order whose topic is not refused, when the user goes on, then the summary (A08
  `#s-summary`) shows its fields, its book language and the per-book price from `catalog.quote`, in rupees, and nothing
  is charged (f02 AC14, money part).
- [ ] AC3 — Given two orders differing only in extras or book language, when priced, then the prices are equal; given a
  tier change, or a page change into another of the tier's ranges, then the new price shows before any payment
  (f02 AC15).
- [ ] AC4 — Given a seen price that the admin then changes, when the user goes on to pay without changing the order or
  leaving the form, then the quote held is the one seen (f02 AC16, the order's side); given the order changed, or the
  form left and reopened, then the current price shows again before pay (f02 AC17).
- [ ] AC5 — Given English or Hindi and a 360 px window, when the summary shows, then its words come from `languages`
  and its phone view has no sideways scroll, as `p6-f02-01` AC5.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Determinism over cleverness | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-02-order.md` §Phase table, §Risks row 10 | where this card sits; currency |
| `projects/ebook-generator/specs/features/feature-02-order.md` §Acceptance criteria (AC14-AC17), §Open questions (Q5, Q6) | the behaviour |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `orders`, `catalog`), §Rules every module keeps (5) | boundaries; a price charged as quoted |
| `projects/ebook-generator/design/app/direction-2/a08-order-summary-and-price.html` (`#s-summary`) | the screen |
| `projects/ebook-generator/specs/features/known-issues-f02.md` INDEX only | every entry is accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f12.md` whole | by the rule (its header names `languages`); no entry is this card's criterion, each is accounted in the plan |

Known-issues lists by the rule for `orders`, `languages`, `app` (re-run 2026-12-29): `known-issues-f12.md` above; no section of any other list is tagged with them.

## Out of scope

- The price in credits, the $ quote by billing country → later (plan §Feature criteria covered, AC14).
- The sensitive tick → `p6-f02-10`; paying → `p6-f02-11`; previews on this screen → the later previews plan.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `medium`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: written by `p5-01-plan-f02-order` (plan `plans/feature-02-order.md`). Not claimed.
- 2026-12-29 coordinator: coordinator edit 2026-12-29 (p6-f02-map-sync round 1): the module map changed what this card builds or calls; see `architecture/known-issues-architecture.md` §p6-f02-map-sync row 1: `orders` is built as `createOrders({now, catalog, accounts})`, `billing` optional and used only by `accept`, so `draft`, `reopen`, `summary` and `held` are built and tested before `p6-f02-07`. No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-speedup-milestones` AC1): `ebook-app/test` in `modules:` replaced by the exact test files this card creates or edits, so cards on other test files can run beside it (`claim.sh` compares exact strings). The new test file is named `ebook-app/test/orders-price.test.ts`. The shared helpers `test/helpers/conditionals.ts`, `explore.ts`, `rendered.ts` and `test/rendered-words.test.ts` stay named (the coordinator's note above: `KNOWN` and the drive); the module's existing test files are named because this card already holds that module. A test file or helper not in `modules:` is an undeclared module: claim-protocol §Module exclusivity. No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-replan-milestones-a-f`): `milestone: C`. `depends_on` adds `p6-f02-17-local-order-makes-the-book` (A), the last A card on `src/app`, `orders` and `languages`, so the f02 payment chain, and every open card that follows it on those modules, starts after A (collision check, `plans/milestones.md` §A). No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73 (planner, `p5-reorder-milestones-b-to-e` round 2): re-cut into `p5-reorder-milestones-b-to-e`'s `modules:` (round 2): depends_on += `p6-f08-07` (B's last card on `src/app` and `languages`: B before C). Why rewritten; no criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-6ecbcbef (planner, `p5-reorder-milestones-b-to-e.f2-f08-07-needs-notifications`): depends_on `p6-f08-07` → `p6-f08-06` (B's last card on `src/app`, `languages`, `orders` now that `p6-f08-07` is C, after `p6-f09-10`; the old edge would be a cycle). Why rewritten; no criterion changed. Not claimed.
- 2026-12-30 coordinator: when closing, remove both `p6-f02-09…` and the done `p6-f02-06-catalog-quote` from the `tests/f02-quote` line in `ebook-app/tests/PENDING`; the line then goes (p0f-63 round 2 finding 1).
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a (planner, `p5-a22-remodule-screens` AC3, AC5, AC6; ADR 0011 and ADR 0013 accepted): modules: `src/app`, `languages` → `src/app/new`; `catalogue/f02`. depends_on: + `p6-languages-catalogue-per-feature`. Why gains the entry behind each edge. No criterion changed.
- 2026-12-31 s-Prashants-MacBook-Pro-8ed7bbeb (implementer, `p6-f02-01-order-form.m2-gathered` AC5): the list of conditionals that draw words moved out of `test/helpers/conditionals.ts` into a list each module owns: `src/modules/<m>/conditionals.known.ts`, and for `src/app` one `src/app/<route>/conditionals.known.ts` in each route folder that has one (never at `src/app`'s root). A conditional this card adds goes in the list of the module or route folder it is in, which this card already holds. `ebook-app/test/helpers/conditionals.ts` is off `modules:`, and the coordinator's 2026-12-29 line (m1 round 2 finding 3) is removed, as that AC asks. `explore.ts`, `rendered.ts` and `rendered-words.test.ts` stay: the drive, the seeded orders and the sample addresses of a new route are still edited there. No criterion changed.
