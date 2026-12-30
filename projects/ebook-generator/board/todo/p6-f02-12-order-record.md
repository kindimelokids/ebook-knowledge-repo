---
id: p6-f02-12-order-record
title: "See an accepted order's full record"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/app/orders, ebook-app/src/modules/languages/catalogue/f02, ebook-app/src/modules/orders, ebook-app/test/orders-record.test.ts, ebook-app/test/orders-draft.test.ts, ebook-app/test/orders-form.test.ts, ebook-app/test/order-form-app.test.ts, ebook-app/test/languages.test.ts, ebook-app/test/helpers/explore.ts, ebook-app/test/helpers/rendered.ts, ebook-app/test/rendered-words.test.ts]
depends_on: [p6-f02-11-pay-accepts-order, p6-languages-catalogue-per-feature]
milestone: C
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p6-f02-12-order-record — See an accepted order's full record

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

The owner of an accepted order can open it and see everything the order recorded: what was asked for, the reader
level and whether it was the default, the sensitive tick or confirmation, and the price paid and how. The record is
stored on the order when it is accepted, so it never changes with later prices. No one else can see it.

## Why these dependencies

`p6-f02-11-pay-accepts-order`: an accepted order exists only after it; the same modules.

Re-moduled 2026-12-30 by `p5-a22-remodule-screens` (ADR 0011, ADR 0013): `src/app` is now `src/app/orders`; `languages` is now `catalogue/f02`. Where a sentence above says `src/app` or `languages`, read these entries. The entry behind each edge it keeps, as it now stands: `p6-f02-11-pay-accepts-order` (`languages/catalogue/f02`, `orders` and 8 shared test files); `p6-languages-catalogue-per-feature` (it moves the words into the catalogue folders named here, ADR 0011 Follow-ups).

## Acceptance criteria

- [ ] AC1 — Given an accepted order, when its owner opens it, then it shows topic, type, language, tier, pages, the author name, every
  extra, the reader level and whether it was chosen or the default, the sensitive tick or the confirmation, "not
  previewed", and the price paid and that it was paid in money (f02 AC29, core part; A10 record, F2.29).
- [ ] AC2 — Given another user's order id, when a user opens it, then it is refused as not found and nothing of it is
  shown (SPEC §Users and roles).
- [ ] AC3 — Given an order not yet accepted, when its owner opens it, then they see the form or the summary, not a
  record.
- [ ] AC4 — Given the admin changes a price after an order was accepted, when the owner opens the order, then the price
  shown is the one paid, read from `orders`' own table (map rule 2).
- [ ] AC5 — Given English or Hindi and a 360 px window, when the record shows, then its words come from `languages`
  and its phone view has no sideways scroll, as `p6-f02-01` AC5.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-02-order.md` §Phase table, §Risks row 6 | where this card sits; the admin's view later |
| `projects/ebook-generator/specs/features/feature-02-order.md` §Acceptance criteria (AC29), §Data in / data out | the behaviour |
| `projects/ebook-generator/architecture/module-map.md` §Modules (row `orders`), §Rules every module keeps (2) | own table only |
| `projects/ebook-generator/design/app/direction-2/a10-order-progress.html` (the order record section, F2.29) | the screen |
| `projects/ebook-generator/specs/features/known-issues-f02.md` INDEX only | every entry is accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f12.md` whole | by the rule (its header names `languages`); no entry is this card's criterion, each is accounted in the plan |

Known-issues lists by the rule for `orders`, `languages`, `app` (re-run 2026-12-29): `known-issues-f12.md` above; no section of any other list is tagged with them.

## Out of scope

- The progress stages on A10 → feature 03's plan (`p5-02`). The admin's view → `p6-f11-04-orders-and-order-page` (plan Risk 6; f11 plan Risk 10).
- "Previewed and kept the preview", "paid in credits" → later (previews, credits). The failed order's refund beside
  the record → `p6-f02-15`.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `medium`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: written by `p5-01-plan-f02-order` (plan `plans/feature-02-order.md`). Not claimed.
- 2026-12-29 p5-10-pre-build-coordinator-edits: Out of scope pointer: the admin's view of an order is `p6-f11-04` (f11 plan Risk 10). No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-speedup-milestones` AC1): `ebook-app/test` in `modules:` replaced by the exact test files this card creates or edits, so cards on other test files can run beside it (`claim.sh` compares exact strings). The new test file is named `ebook-app/test/orders-record.test.ts`. The shared helpers `test/helpers/conditionals.ts`, `explore.ts`, `rendered.ts` and `test/rendered-words.test.ts` stay named (the coordinator's note above: `KNOWN` and the drive); the module's existing test files are named because this card already holds that module. A test file or helper not in `modules:` is an undeclared module: claim-protocol §Module exclusivity. No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-replan-milestones-a-f` round 1, finding 9): milestone A's `p6-f02-17-local-order-makes-the-book` (done before this card) already builds a local order's page: the stage and counts from `generation.status`, refreshed while it runs, ready with a link, could-not-be-made with the failure, not found for another user's order, the form for an open one. Extend that page and its tests rather than creating a second one; the criteria here are unchanged.
- 2026-12-30 s-Prashants-MacBook-Pro-b497c1a2 (planner, `p5-author-name-on-the-book`; owner-delegated 2026-12-30: recommended option): AC1 shows the author name (feature-02 AC29, D4).
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a (planner, `p5-a22-remodule-screens` AC3, AC5, AC6; ADR 0011 and ADR 0013 accepted): modules: `src/app`, `languages` → `src/app/orders`; `catalogue/f02`. depends_on: + `p6-languages-catalogue-per-feature`. Why gains the entry behind each edge. No criterion changed.
- 2026-12-31 s-Prashants-MacBook-Pro-8ed7bbeb (implementer, `p6-f02-01-order-form.m2-gathered` AC5): the list of conditionals that draw words moved out of `test/helpers/conditionals.ts` into a list each module owns: `src/modules/<m>/conditionals.known.ts`, and for `src/app` one `src/app/<route>/conditionals.known.ts` in each route folder that has one (never at `src/app`'s root). A conditional this card adds goes in the list of the module or route folder it is in, which this card already holds. `ebook-app/test/helpers/conditionals.ts` is off `modules:`, and the coordinator's 2026-12-29 line (m1 round 2 finding 3) is removed, as that AC asks. `explore.ts`, `rendered.ts` and `rendered-words.test.ts` stay: the drive, the seeded orders and the sample addresses of a new route are still edited there. No criterion changed.
