---
id: p6-f05-11-case-and-picture-off-sale
title: "Hold case and picture books off sale until the owner puts them on: a per-type for-sale term, refused at the price and the payment"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/modules/catalog, ebook-app/src/modules/orders, ebook-app/src/app/new, ebook-app/src/modules/languages/catalogue/f05, ebook-app/tests/f05-on-sale]
depends_on: [p6-f04-12-passed-and-disclaimer-shown, p6-languages-catalogue-per-feature]
milestone: C
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p6-f05-11-case-and-picture-off-sale — Case and picture books held off sale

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

Feature-05 D10: case and picture books are built now but sold only once the owner picks their price, page range or
picture count, because at every listed image price they cost more to make than either tier's price (plan Risk 4). This
card enforces it. `catalog` gains a dated for-sale term per book type, `typeForSale(type)` and the admin setter
`setTypeForSale(type, forSale, {by})`, written as `p6-f02-06`'s dated rows. The seed data puts Course and how-to on sale
and case and picture books off. The order form marks an off-sale type "not on sale yet", and the order API refuses to
price it or start its payment. Test-first: the card writes `ebook-app/tests/f05-on-sale` failing first.

## Why these dependencies

`p6-f04-12-passed-and-disclaimer-shown` is the last open card on `src/app`, `orders` and `languages` before this one, and through it this card follows `p6-f02-09` and `p6-f02-11`, whose quote and payment-start routes AC3 refuses, and every `p6-f02` screen this card changes; `catalog`: `p6-f02-06` is done, `p6-f09-06` is upstream. Milestone C: AC3 tests C's routes, so this card cannot come before C (AC2 of `p5-reorder-milestones-b-to-e`). AC5's list named this card's closure when it was planned; `p6-f11-02` and `p6-f03-16` (E) are written after this card, against off-sale types already, so they are no longer earlier groups. Until this card lifts it, `p6-f02-16` (A) refuses every type but Course at the form and in a crafted request, so no case or picture book can be ordered before the hold exists.

Re-moduled 2026-12-30 by `p5-a22-remodule-screens` (ADR 0011, ADR 0013): `src/app` is now `src/app/new`; `languages` is now `catalogue/f05`. Where a sentence above says `src/app` or `languages`, read these entries. The entry behind each edge it keeps, as it now stands: `p6-f04-12-passed-and-disclaimer-shown` (`orders`); `p6-languages-catalogue-per-feature` (it moves the words into the catalogue folders named here, ADR 0011 Follow-ups).

## Acceptance criteria

- [ ] AC1 — Given the local seed, when it runs, then `catalog.typeForSale(type)` is true for course / workbook and how-to
  / guide and false for reference / case book and children's picture book, each with its date (feature-05 D10). Given
  `setTypeForSale(type, forSale, {by})`, it adds a dated row inside the caller's `db.tx` and overwrites none, and the
  next call reads the new value. `catalog`'s code holds no type's for-sale value (`p6-f02-06` AC2's test passes).
- [ ] AC2 — Given the order form in English and Hindi, when it opens, then every type is still offered with its fields
  (`p6-f02-01` AC2's tests pass unchanged), and an off-sale type is marked with the words "not on sale yet" from
  `languages`. Given a complete draft of an off-sale type, when the user goes on to the summary, then no price shows, no
  pay control shows, the reason shows, and the draft is kept as entered (f02 AC28's keep-as-entered). *(2026-12-29,
  `p6-f02-recut-05`.)* `orders.draft` refuses an off-sale type `{refused: 'type-not-for-sale', orderId}` before its
  topic check, so the try spends no `ai-text` call (known-issues-f05 §p5-04 round 2, finding 5; map row `orders`).
- [ ] AC3 — Given an off-sale type, when the order API is asked to quote it or to start its payment (the routes behind
  `p6-f02-09` and `p6-f02-11`, called directly, not through the form), then each refuses with `type-not-for-sale` and
  writes no quote, no payment and no order. Given a draft quoted while its type was on sale that is then taken off,
  then its payment cannot start. **Rule:** `orders`' `PaymentConfirmed` path never reads `typeForSale`, so a captured
  payment always ends delivered, refunded or refund-owed (`p6-f09-11` AC5), never captured with no order. A test turns
  the type off between payment start and capture: the confirmation still accepts the order once, as `p6-f02-11` says.
- [ ] AC4 — Given `tests/f05-on-sale`, written and failing before the code, then every test sets each type's state
  through `setTypeForSale` in its own fixture, except one test that checks AC1's seed, so turning a type on later
  changes only that test. The suite covers AC1-AC3 and runs in the full suite.
- [ ] AC5 — Given every earlier group in this card's `depends_on` closure (`p6-f02-03`, `-04`, `-13`, `p6-f03-08`, `-16`,
  `p6-f09-01`, `-02`, `p6-f11-02`, `p6-f04-03`), when this card ends, then each passes unchanged. None orders a case or picture
  book, because `p6-f03-10` writes Course only (plan Risk 12). If one fails only because it pays for an off-sale type,
  it is named in the handoff log and left unedited, and the coordinator is told.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Determinism over cleverness | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-05-book-types.md` §Phase table, §Risks rows 4, 9, 12 | why the hold; who turns it off |
| `projects/ebook-generator/specs/features/feature-05-book-types.md` §Open questions (D10) | the rule this card enforces |
| `projects/ebook-generator/specs/features/feature-02-order.md` §Acceptance criteria (AC14-AC17, AC26, AC28) | price, pay, keep as entered |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `catalog`, `orders`, `languages`), §Allowed calls (rows `catalog`, `orders`) | interfaces |
| `projects/ebook-generator/board/done/p6-f02-06-catalog-quote.md` §Acceptance criteria | dated rows, the seed file, Standard's "not for sale" |
| `projects/ebook-generator/board/done/p6-f11-03-tier-prices-and-limits.md` §Goal, §Acceptance criteria | the admin setters' shape |
| `projects/ebook-generator/board/done/p6-f02-01-order-form.md` §Acceptance criteria | the form, its types and fields |
| `projects/ebook-generator/board/done/p6-f02-09-price-shown-and-held.md` §Acceptance criteria | the summary and its quote |
| `projects/ebook-generator/board/done/p6-f02-11-pay-accepts-order.md` §Acceptance criteria | where payment starts and is accepted |
| `projects/ebook-generator/specs/features/known-issues-f05.md` §p5-04-plan-f05-book-types round 1, findings 3-10 | by the rule (tagged `catalog`) |
| `projects/ebook-generator/specs/features/known-issues-f02.md` §p5-01-plan-f02-order round 1, findings 4-7 | by the rule (tagged `orders`, `languages`) |
| `projects/ebook-generator/specs/features/known-issues-f09.md` §p5-05-plan-f09-payments round 1, findings 2-8; round 2, findings 11-15 | by the rule (tagged `catalog`, `orders`, `languages`) |
| `projects/ebook-generator/specs/features/known-issues-f12.md` whole | by the rule (header: `languages`) |
| `projects/ebook-generator/specs/features/known-issues-f05.md` §p5-04-plan-f05-book-types round 2, findings 2-5 | by the rule (tagged `orders`, `catalog`, `app`); findings 3-5 are this card |
| `projects/ebook-generator/specs/features/known-issues-f05.md` §p5-04-plan-f05-book-types.f1-off-sale-card-payment-depth round 1, findings 1-2 | by the rule (tagged `orders`, `billing`, `catalog`); both findings are about this card |

Known-issues lists by the rule for `catalog`, `orders`, `src/app`, `languages`: the four above (re-run 2026-12-29). The
f01, f04 and f11 sections tagged `app` or `orders` belong to cards this one follows.

## Out of scope

- Admin page for the switch → feature 11's later card (plan Risk 9). A price, page range or picture count per type →
  the owner's choice under D10 (plan Risk 4). Public price page wording → `p6-f09-06`.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `xhigh` (payment code: it decides whether a payment starts and must leave the confirmed path alone; HANDOFF §Decisions 2026-12-28, Review depth by risk; as `p6-f02-07`, `-11`, `p6-f09-08`, `-10`). Author: `implementer`, Sonnet 5.5 at `high`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: written by `p5-04-plan-f05-book-types` round 1 fix (High 1: D10 enforced by a card). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: `p5-04-plan-f05-book-types.f1-off-sale-card-payment-depth`: regraded to payment code (reviewer Opus 5.5 `xhigh`, author Sonnet 5.5 `high`); AC3 gains the rule that the `PaymentConfirmed` path never reads `typeForSale`, with its test. Still 5 criteria.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: coordinator-delegated loading edit after `p5-04-plan-f05-book-types.f1-off-sale-card-payment-depth` round 1 (PASS): Files to load gains `known-issues-f05.md` §p5-04-plan-f05-book-types.f1-off-sale-card-payment-depth round 1, findings 1-2. No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator edit 2026-12-29 (p5-11 round 1, High 1). Owner-delegated 2026-12-29: recommended option. AC5 walks only the groups of cards in this card's `depends_on` closure: `p6-f04-13`, `p6-f09-11` and `p6-f11-10` are dropped from its list (none is upstream; each may be claimed before, with or after this card, so their groups may not exist when it ends). The Files to load row for `board/todo/p6-f09-11-pay-and-refund-e2e.md` is dropped (a card in another chain). AC3's rule is unchanged. Owner bulk review item 22 (`plans/phase-5-gate.md` §1).
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb (planner, `p6-f02-recut-05` round 1 fixes): AC2 gains the order of `draft`'s refusals: an off-sale type is refused before the topic check (known-issues-f05 §p5-04 round 2, finding 5, decided by `p6-f02-recut-05` round 1; owner-delegated 2026-12-29: recommended option). `p6-f02-05a` makes the topic check `draft`'s last step.
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-replan-milestones-a-f`): `milestone: B`. This card lifts A's refusal: `p6-f02-16-form-refuses-what-a-cannot-make` AC2 refuses every type but the course book until B; this card's per-type for-sale term replaces it. No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73 (planner, `p5-reorder-milestones-b-to-e`): depends_on `p6-f04-12` (C) → `p6-f03-13` (the card before it on `src/app`, `orders`, `languages`); C's later screen cards and E's now follow it. Why rewritten; no criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73 (planner, `p5-reorder-milestones-b-to-e` round 2): milestone B → C (AC3 needs C's quote and payment-start routes); depends_on back to `p6-f04-12` (C's card before it on `src/app`, `orders`, `languages`). Why rewritten; no criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a (planner, `p5-a22-remodule-screens` AC3, AC5, AC6; ADR 0011 and ADR 0013 accepted): modules: `src/app`, `languages` → `src/app/new`; `catalogue/f05`. depends_on: + `p6-languages-catalogue-per-feature`. Why gains the entry behind each edge. No criterion changed.
