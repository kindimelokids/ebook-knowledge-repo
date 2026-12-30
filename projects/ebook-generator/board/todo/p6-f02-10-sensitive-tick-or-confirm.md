---
id: p6-f02-10-sensitive-tick-or-confirm
title: "Tick the sensitive box, or confirm the book is not sensitive, before paying for a topic judged so"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/app/new, ebook-app/src/modules/languages/catalogue/f02, ebook-app/src/modules/orders, ebook-app/test/orders-sensitive.test.ts, ebook-app/test/orders-draft.test.ts, ebook-app/test/orders-form.test.ts, ebook-app/test/order-form-app.test.ts, ebook-app/test/languages.test.ts, ebook-app/test/helpers/explore.ts, ebook-app/test/helpers/rendered.ts, ebook-app/test/rendered-words.test.ts]
depends_on: [p6-f02-09-price-shown-and-held, p6-languages-catalogue-per-feature]
milestone: C
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p6-f02-10-sensitive-tick-or-confirm — Tick the box, or confirm the book is not sensitive, before paying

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

When the topic check judged an unticked order medical, legal or financial, payment is not offered until the user
ticks the box or confirms the book is not; the choice is recorded with the order. Otherwise nothing is asked. No path
reaches payment past this step (N7).

## Why these dependencies

`p6-f02-09-price-shown-and-held` (the summary this step sits on, and the same modules). The check's kind is stored on
the draft by `p6-f02-05`.

Re-moduled 2026-12-30 by `p5-a22-remodule-screens` (ADR 0011, ADR 0013): `src/app` is now `src/app/new`; `languages` is now `catalogue/f02`. Where a sentence above says `src/app` or `languages`, read these entries. The entry behind each edge it keeps, as it now stands: `p6-f02-09-price-shown-and-held` (`languages/catalogue/f02`, `orders`, `src/app/new` and 8 shared test files); `p6-languages-catalogue-per-feature` (it moves the words into the catalogue folders named here, ADR 0011 Follow-ups).

## Acceptance criteria

- [ ] AC1 — Given an unticked order whose check found a kind (medical, legal or financial), when the user tries to pay,
  then payment is not offered until they tick the box or confirm the book is not medical, legal or financial (A08
  `#s-summary`, F2.13; f02 AC11).
- [ ] AC2 — Given the user ticks or confirms on the summary, when they go on, then the choice and its time are recorded
  on the order (f02 AC11).
- [ ] AC3 — Given the box ticked on the form, when the user goes on, then no confirmation is asked and the tick is
  recorded on the order (f02 AC12; the disclaimer page in the book is feature 04's and 05's).
- [ ] AC4 — Given an unticked order whose check found no kind, when the user goes on to pay, then no tick or
  confirmation is asked (f02 AC13).
- [ ] AC5 — Given an order whose check found a kind, when every route to the pay step is tried (button, direct link,
  back and forward), then none reaches it without a recorded tick or confirmation (N7); words from `languages`, phone
  view as `p6-f02-01` AC5.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-02-order.md` §Phase table | where this card sits |
| `projects/ebook-generator/specs/features/feature-02-order.md` §Acceptance criteria (AC11-AC13, AC24's last sentence), §Assumptions (A3) | the behaviour |
| `projects/ebook-generator/specs/SPEC.md` §Non-functional requirements (N7), §Constraints and decisions (C6) | the target |
| `projects/ebook-generator/design/app/direction-2/a08-order-summary-and-price.html` (`#s-summary`) | the screen |
| `projects/ebook-generator/specs/features/known-issues-f02.md` INDEX only | every entry is accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f12.md` whole | by the rule (its header names `languages`); no entry is this card's criterion, each is accounted in the plan |

Known-issues lists by the rule for `orders`, `languages`, `app` (re-run 2026-12-29): `known-issues-f12.md` above; no section of any other list is tagged with them.

## Out of scope

- The disclaimer page and its wording → feature 04's and 05's plans (`p5-03`, `p5-04`).
- Spending credits after the tick → later (credits).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `medium`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: written by `p5-01-plan-f02-order` (plan `plans/feature-02-order.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-speedup-milestones` AC1): `ebook-app/test` in `modules:` replaced by the exact test files this card creates or edits, so cards on other test files can run beside it (`claim.sh` compares exact strings). The new test file is named `ebook-app/test/orders-sensitive.test.ts`. The shared helpers `test/helpers/conditionals.ts`, `explore.ts`, `rendered.ts` and `test/rendered-words.test.ts` stay named (the coordinator's note above: `KNOWN` and the drive); the module's existing test files are named because this card already holds that module. A test file or helper not in `modules:` is an undeclared module: claim-protocol §Module exclusivity. No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-replan-milestones-a-f`): `milestone: C`. This card lifts A's refusal: `p6-f02-16-form-refuses-what-a-cannot-make` AC1 refuses a topic the check calls sensitive until the tick or the confirmation exists; this card's tests replace that refusal's. No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a (planner, `p5-a22-remodule-screens` AC3, AC5, AC6; ADR 0011 and ADR 0013 accepted): modules: `src/app`, `languages` → `src/app/new`; `catalogue/f02`. depends_on: + `p6-languages-catalogue-per-feature`. Why gains the entry behind each edge. No criterion changed.
- 2026-12-31 s-Prashants-MacBook-Pro-8ed7bbeb (implementer, `p6-f02-01-order-form.m2-gathered` AC5): the list of conditionals that draw words moved out of `test/helpers/conditionals.ts` into a list each module owns: `src/modules/<m>/conditionals.known.ts`, and for `src/app` one `src/app/<route>/conditionals.known.ts` in each route folder that has one (never at `src/app`'s root). A conditional this card adds goes in the list of the module or route folder it is in, which this card already holds. `ebook-app/test/helpers/conditionals.ts` is off `modules:`, and the coordinator's 2026-12-29 line (m1 round 2 finding 3) is removed, as that AC asks. `explore.ts`, `rendered.ts` and `rendered-words.test.ts` stay: the drive, the seeded orders and the sample addresses of a new route are still edited there. No criterion changed.
