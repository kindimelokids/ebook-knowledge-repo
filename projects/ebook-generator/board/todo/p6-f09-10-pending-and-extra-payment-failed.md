---
id: p6-f09-10-pending-and-extra-payment-failed
title: "See a payment pending and pay again; be told when a pending or an extra payment fails"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/app/orders, ebook-app/src/app/pay, ebook-app/src/app/api/payments, ebook-app/src/modules/billing, ebook-app/src/modules/orders, ebook-app/src/modules/languages/catalogue/f09]
depends_on: [p6-f09-09-duplicate-payment-refunded, p6-languages-catalogue-per-feature]
milestone: C
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p6-f09-10-pending-and-extra-payment-failed — See a payment pending and pay again; be told when a pending or an extra payment fails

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

A payment whose answer has not come shows "pending" on the order, which may be paid again meanwhile; when a pending
payment fails by the provider's own answer the user is told, and may try again if nothing else paid the order; an extra
payment for an order already paid that fails takes nothing, and the user is told the order is already paid, with no
offer to pay again (f09 AC20, AC21; D1, Q12, Q14).

## Why these dependencies

`p6-f09-02-duplicate-and-pending-tests` (the failing tests, through `p6-f09-09`). `p6-f09-09-duplicate-payment-refunded`:
the card before this one on `billing`, `orders` and `languages`; through it this card follows `p6-f09-08` (`src/app`).

Re-moduled 2026-12-30 by `p5-a22-remodule-screens` (ADR 0011, ADR 0013): `src/app` is now `src/app/orders`, `src/app/pay`, `src/app/api/payments`; `languages` is now `catalogue/f09`. Where a sentence above says `src/app` or `languages`, read these entries. The entry behind each edge it keeps, as it now stands: `p6-f09-09-duplicate-payment-refunded` (`billing`, `languages/catalogue/f09`, `orders`); `p6-languages-catalogue-per-feature` (it moves the words into the catalogue folders named here, ADR 0011 Follow-ups).

## Acceptance criteria

- [ ] AC1 — Given `p6-f09-02`'s tests for this card, when it ends, then each passes, unchanged.
- [ ] AC2 — Given a payment with no answer yet, when the user waits or leaves, then the order shows "pending" (B05
  `#s-progress`) and nothing is accepted; while pending they may pay again, with the same or another method, each a new
  provider order of the held quote (f09 AC21, Q12; ADR 0001 Decision 2).
- [ ] AC3 — Given a pending payment, when the provider's own answer is `failed` (no app timer, f09 D1) and no other
  payment for the order is confirmed, then the user is told by email and in the app, once (`failed:<paymentId>`), that
  it did not go through, with the reason where given, and may try again from the same order (AC20 first case, A10).
- [ ] AC4 — Given an order already paid, when an extra payment fails, is declined or cancelled, on the pay screen or
  after pending, then it takes nothing, the order stands, and the user is told by email and in the app, once
  (`extra-failed:<paymentId>`), that it took nothing and the order is already paid, with no "try again"; a paid order's
  page offers no pay (AC20 second case, Q14; the States table's "extra payment ended" and "error (fatal)" rows).
- [ ] AC5 — Given English or Hindi and a 360 px window, when the pending state and both notices show, then their words
  come from `languages` and the phone view has no sideways scroll, as `p6-f02-01` AC5.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Error handling | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-09-payments.md` §Phase table, §Billing interface, §Risks row 3 | the notice keys; D1 |
| `projects/ebook-generator/specs/features/feature-09-payments.md` §Acceptance criteria (AC20, AC21), §Assumptions (A7, A10), §States and edge cases, §Open questions (Q12, Q14, D1) | the behaviour |
| `projects/ebook-generator/board/done/p6-f02-11-pay-accepts-order.md` §Acceptance criteria | the pay screen and handlers this card extends |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `billing`, `orders`), §Allowed calls (`orders` row) | boundaries |
| `projects/ebook-generator/adr/0001-payment-provider.md` §Decision (2) | one provider order per attempt |
| `projects/ebook-generator/design/app/direction-2/b05-pay.html` (`#s-progress`, `#s-recov`, `#s-phone`) | the screen |
| `projects/ebook-generator/design/app/direction-2/a18-notices.html` (`#s-catalogue`) | the notices |
| `projects/ebook-generator/specs/features/known-issues-f09.md` §Medium (m6-pending-without-end, f1.m1-fatal-row-try-again) | carried by AC3, AC4 (spec edited by `p5-05`) |
| `projects/ebook-generator/architecture/known-issues-architecture.md` §risk-001…m1 round 2, findings 2-5; §risk-001…f1-close-note-intent round 1; §risk-001…m1 round 1, findings 2-5 | loaded by the rule (`billing`); about refunds, not built here |
| `projects/ebook-generator/specs/features/known-issues-f03.md` §p5-02-plan-f03-generation round 1, findings 4-9; round 2, findings 3-7 | loaded by the rule (tagged `app`; `orders`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f02.md` whole | by the rule (header: `orders`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f12.md` whole | by the rule (its header names `languages`); no entry is this card's criterion |
| `projects/ebook-generator/specs/features/known-issues-f09.md` §p5-05-plan-f09-payments round 1, findings 2-10; §p5-05-plan-f09-payments round 2, findings 11-15 | loaded by the rule (tagged `billing`, `orders` (round 1), `languages`, `app` (round 2)); finding 4 (AC3) names this card; recorded issues, not this card's criteria |

## Out of scope

- Pending pack and plan payments → their slices. The admin's list of payments still open at the 14-day window's end
  (`billing.recheck`) → account deletion's plan (the f11 plan leaves it there: its Risks 10-11).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `xhigh` (payment code). Author: `implementer`, Sonnet 5.5 at `high`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: written by `p5-05-plan-f09-payments` (plan `plans/feature-09-payments.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: `p5-05-plan-f09-payments` round 2 (PASS, finding 14): Files to load gains `known-issues-f09.md` §round 1, findings 2-10 and §round 2, findings 11-15, the sections the rule selects for this card's modules. Not claimed.
- 2026-12-29 p5-10-pre-build-coordinator-edits: Out of scope pointer: `billing.recheck` goes to account deletion's plan (f11 plan Risks 10-11). No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator edit 2026-12-29 (p5-11 round 1, High 2): Files to load names this upstream card in `board/done/`, not `board/todo/` (`p6-f02-11`; each is upstream, so it is in `done/` when this card can be claimed). No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a (planner, `p5-a22-remodule-screens` AC3, AC5, AC6; ADR 0011 and ADR 0013 accepted): modules: `src/app`, `languages` → `src/app/orders`, `src/app/pay`, `src/app/api/payments`; `catalogue/f09`. depends_on: + `p6-languages-catalogue-per-feature`. Why gains the entry behind each edge. No criterion changed.
