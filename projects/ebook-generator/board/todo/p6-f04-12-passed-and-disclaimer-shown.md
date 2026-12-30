---
id: p6-f04-12-passed-and-disclaimer-shown
title: "See that the book passed the validator, and be told why a disclaimer page was added"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/app/orders, ebook-app/src/modules/orders, ebook-app/src/modules/notifications, ebook-app/src/modules/languages/catalogue/f04, ebook-app/src/modules/ui-kit]
depends_on: [p6-f04-07-version-validation-record, p6-f08-07-remake-a-missing-file, p6-f09-10-pending-and-extra-payment-failed, p6-languages-catalogue-per-feature]
milestone: C
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p6-f04-12-passed-and-disclaimer-shown — The pass and the disclaimer, shown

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

On the progress page of a delivered order the user sees "Passed our quality checks" (A10 `#s-success`), read from the version's record; and when the AI judge added a disclaimer page to an unticked book, the user gets a notice by email and in the app saying it was added and why (A18, F3.12; feature-04 AC24, AC28). A ticked book's page and a confirmed book's finding bring no notice.

## Why these dependencies

`p6-f04-07` keeps the record read here; through it and `p6-f05-09`, B's type cards on `languages` are upstream. `p6-f08-07` is the card before this one on `notifications` (it extends `notify` with `inAppOnly`). `p6-f09-10-pending-and-extra-payment-failed` is the card before this one on `orders` and `src/app/orders`, and follows every f01, f02, f03 and f09 screen card; it is a direct edge now that `p6-f08-07` no longer waits on it (README §Edge list, ADR 0013). Through them, `p6-f01-07` on `ui-kit` and `p6-f03-14` on `notifications` (`p5-reorder-milestones-b-to-e.f2-f08-07-needs-notifications`). `p6-f04-11` (D) and the f11 cards (E) now follow this card (`p5-reorder-milestones-b-to-e`).

Re-moduled 2026-12-30 by `p5-a22-remodule-screens` (ADR 0011, ADR 0013): `src/app` is now `src/app/orders`; `languages` is now `catalogue/f04`. Where a sentence above says `src/app` or `languages`, read these entries. The entry behind each edge it keeps, as it now stands: `p6-f04-07-version-validation-record` (no shared entry: the need above); `p6-f08-07-remake-a-missing-file` (`notifications`); `p6-f09-10-pending-and-extra-payment-failed` (`orders`, `src/app/orders`); `p6-languages-catalogue-per-feature` (it moves the words into the catalogue folders named here, ADR 0011 Follow-ups).

## Acceptance criteria

- [ ] AC1 — Given a delivered order, when its owner opens its page, then the success state shows "Passed our quality checks" from `library.version(versionId)`'s record (`passed: true`), beside every stage done (feature-04 AC28; A10 `#s-success`).
- [ ] AC2 — Given its own job's `JobSucceeded` for a version whose record has `disclaimer.addedBecause: 'ai-judge'`, when `p6-f02-14`'s handler marks the order delivered, then in that handler `orders` calls `notifications.notify(userId, 'disclaimer-added', {title, kinds, link}, {key: '<orderId>:disclaimer'})` once, beside `p6-f03-14`'s ready notice (feature-04 AC24; plan §Validator interface).
- [ ] AC3 — Given a redelivered `JobSucceeded`, a ticked book, a book with no page, or a confirmed-not-sensitive book, then no `disclaimer-added` notice is sent (AC25).
- [ ] AC4 — Given the notices list (A18), then the notice says the book was not confirmed as not sensitive, that the check found it medical, legal or financial (the kinds named), and that a disclaimer page was added, linking to the book.
- [ ] AC5 — Given English or Hindi and a 360 px window, then every word comes from `languages` and the phone view has no sideways scroll, as `p6-f02-01` AC5.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Determinism over cleverness | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-04-validator.md` §Validator interface (rows `ValidationRecord`, notice), §Risks (row 6) | what is read and sent; what A12 shows later |
| `projects/ebook-generator/specs/features/feature-04-validator.md` §E. Disclaimer page (AC24, AC25), §F. Success and record (AC28) | the behaviour |
| `projects/ebook-generator/board/done/p6-f03-14-ready-notice.md` §Acceptance criteria | the handler and notice this card sits beside |
| `projects/ebook-generator/board/done/p6-f03-13-progress-page.md` §Acceptance criteria | the page this card extends |
| `projects/ebook-generator/design/app/direction-2/a10-order-progress.html` | A10 `#s-success` |
| `projects/ebook-generator/design/app/direction-2/a18-notices.html` | A18: the disclaimer notice (F3.12) |
| `projects/ebook-generator/design/app/direction-2/tokens.md` | the only values a screen uses |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `orders`, `notifications`, `library`) | interfaces |
| `projects/ebook-generator/specs/features/known-issues-f04.md` INDEX only | the feature's list; every entry is accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f04.md` §p5-03-plan-f04-validator round 1, findings 4-13 | by the rule (tagged `generation`, `app`, `orders`, `notifications`); the plan's review findings left open, accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f04.md` §p5-03-plan-f04-validator round 2, findings 3-6 | by the rule (tagged `generation`, `orders`, `notifications`, `languages`, `layout`); the plan's round 2 findings left open, accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f04.md` §p5-03-plan-f04-validator.f1-suite-walk-upstream-only round 1, findings 1-2 | by the rule (tagged `languages`); left open, accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f02.md` whole | by the rule (its header names `order`, so `orders`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f12.md` whole | by the rule (its header names `languages`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f01.md` §p5-07-plan-f01-accounts round 1, findings 4-6; §round 2, findings 3-6 | by the rule (tagged `app`, `orders`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f03.md` §4, §5 | by the rule (tagged `app`, `orders`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f09.md` §4, §5 | by the rule (tagged `orders`, `notifications`, `languages`, `app`); accounted in the plan |

Known-issues lists by the rule for `app`, `orders`, `notifications`, `languages`, `ui-kit` (re-run 2026-12-29): the eight above.

## Out of scope

- The book page A12 ("the version" and "in the library" of AC24, AC28) → `p5-06` (plan Risk 6).
- The admin's findings list (B19) and book record (B15) → feature 11's later slice.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high` (not payment, refund or deletion code: HANDOFF §Decisions 2026-12-28). Author: `implementer`, Sonnet 5.5 at `medium` (app code, HANDOFF §Decisions 2026-12-27, 2026-12-28).
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: written by `p5-03-plan-f04-validator` (plan `plans/feature-04-validator.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: Files to load gains the plan's round 1 known-issues section (`p5-03` round 1 fix); id kept (`p6-f05-04` depends on it). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: Files to load gains known-issues-f04 §p5-03-plan-f04-validator.f1-suite-walk-upstream-only round 1 (tagged `languages`): a loading edit the coordinator delegated; no criterion changed. Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator edit 2026-12-29 (p5-11 round 1, High 2): Files to load names these 2 upstream cards in `board/done/`, not `board/todo/` (`p6-f03-13`, `p6-f03-14`; each is upstream, so it is in `done/` when this card can be claimed). No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73 (planner, `p5-reorder-milestones-b-to-e`): depends_on `p6-f04-11` (D) → `p6-f09-10` (C's card before it on `src/app`, `orders`, `languages`); `p6-f04-11` now follows this card. Why rewritten; no criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-6ecbcbef (planner, `p5-reorder-milestones-b-to-e.f2-f08-07-needs-notifications`): depends_on `p6-f09-10` → `p6-f08-07` (moved to C between `p6-f09-10` and this card on `src/app`, `languages`, `notifications`; `p6-f09-10` stays in the closure). Why rewritten; no criterion changed. Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a (planner, `p5-a22-remodule-screens` AC3, AC5, AC6; ADR 0011 and ADR 0013 accepted): modules: `src/app`, `languages` → `src/app/orders`; `catalogue/f04`. depends_on: + `p6-f09-10-pending-and-extra-payment-failed` (README §Edge list, ADR 0013); + `p6-languages-catalogue-per-feature`. Why gains the entry behind each edge. No criterion changed.
