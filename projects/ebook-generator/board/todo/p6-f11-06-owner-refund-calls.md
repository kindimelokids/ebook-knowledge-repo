---
id: p6-f11-06-owner-refund-calls
title: "See every refund that needs the owner and issue it again, or close it as refunded outside, never paying twice"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/app/admin/payments, ebook-app/src/app/api/admin/payments, ebook-app/src/app/admin/page.tsx, ebook-app/src/modules/admin, ebook-app/src/modules/languages/catalogue/f11]
depends_on: [p6-f11-05-admin-refunds-a-book, p6-languages-catalogue-per-feature]
milestone: E
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p6-f11-06-owner-refund-calls — See every refund that needs the owner and issue it again, or close it as refunded outside, never paying twice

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

The admin's payments screen lists every refund the owner must decide (`stopped`, `owner-fix`) or that is closing, and
gives the owner's two calls of provider-calls.md §The owner's call: issue it again, or close it as refunded outside the
provider. It calls `billing.payments({refundRows: 'owner'})` and `billing.resolveRefund(paymentId, {reissue} |
{closedOutside: note}, ownerId)` as `p6-f09-05` built them (`plans/feature-09-payments.md` §Billing interface) and adds no
`billing` code: the refund rules stay `billing`'s.

## Why these dependencies

`p6-f11-05-admin-refunds-a-book`: the card before this one on `src/app`, `admin` and `languages`; through it this card
follows `p6-f09-05` (`resolveRefund`) and `p6-f09-04` (the stop and the owner alert).

Re-moduled 2026-12-30 by `p5-a22-remodule-screens` (ADR 0011, ADR 0013): `src/app` is now `src/app/admin/payments`, `src/app/api/admin/payments`, `src/app/admin/page.tsx`; `languages` is now `catalogue/f11`. Where a sentence above says `src/app` or `languages`, read these entries. The entry behind each edge it keeps, as it now stands: `p6-f11-05-admin-refunds-a-book` (`admin`, `languages/catalogue/f11`); `p6-languages-catalogue-per-feature` (it moves the words into the catalogue folders named here, ADR 0011 Follow-ups).

## Acceptance criteria

- [ ] AC1 — Given refund rows `stopped`, `owner-fix` and `closing`, when the admin opens "refunds that need you" (B16), then
  each row `billing.payments({refundRows: 'owner'})` returns is listed with the user's contact, a link to its order's page,
  the amount and currency, the provider's payment id, the row state and the first alert time; with none, the screen says so
  (B16 `#s-empty`; f11 AC15, core part).
- [ ] AC2 — Given a `stopped` or `owner-fix` row, when the admin presses "issue it again", then `admin.act` calls
  `resolveRefund(paymentId, {reissue}, adminId)` once and the row's new state shows; a refusal (the row moved meanwhile) is
  shown with its reason and nothing else changes; two presses at once resolve it once (`p6-f09-05` AC2).
- [ ] AC3 — Given a `stopped` or `owner-fix` row, when the admin chooses "close as refunded outside", then the screen asks
  for the close before any payment outside (provider-calls.md §The owner's call) and a note, refusing an empty one by
  name; it calls `resolveRefund(paymentId, {closedOutside: note}, adminId)`; a `closing` row shows "closing" with no
  action and stays listed until `closed-by-owner` (`known-issues-architecture.md` §risk-001…m1 round 2, finding 3's tail).
- [ ] AC4 — Given either call, then its `admin_actions` row holds the action and the payment id only, never the note
  (kept by `billing`; map rule 8), and no other `billing` call is made from this screen.
- [ ] AC5 — Given English or Hindi and a 360 px window, when the screen shows, then its words come from `languages` and the
  phone view has no sideways scroll (B16 `#s-phone`).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Per-card-kind gates (**Code — an implementation card**) | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-11-admin.md` §Admin interface (rows `admin.act`, Called, not changed) | the calls |
| `projects/ebook-generator/plans/feature-09-payments.md` §Billing interface (rows `billing.payments`, `billing.resolveRefund`, Owner alert), §Risks row 8 | the shapes |
| `projects/ebook-generator/board/done/p6-f09-05-owner-resolves-refund.md` §Acceptance criteria | what each call does |
| `projects/ebook-generator/architecture/provider-calls.md` §The stop and the failure bound (the owner's call) | the two calls; close before paying outside |
| `projects/ebook-generator/specs/features/feature-11-admin.md` §Acceptance criteria (AC15) | the behaviour |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `billing`, `admin`), §Rules every module keeps (8) | boundaries |
| `projects/ebook-generator/design/app/direction-2/b16-admin-payments-and-credits.html` (the refund rows) | the screen |
| `projects/ebook-generator/specs/features/known-issues-f11.md` whole; `known-issues-f12.md` whole | by the rule (`admin`, `languages`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f11.md` §p5-09-plan-f11-admin round 1, findings 1-7 | by the rule (tagged `admin`, `languages`; recorded issues, not this card's criteria) |
| `projects/ebook-generator/architecture/known-issues-architecture.md` §risk-001…m1 round 2, findings 2-5; §risk-001…f1-close-note-intent round 1, findings 1-2; §risk-001…m1 round 1, findings 2-5 | the owner's call's recorded issues; round 2 finding 3's tail is AC3 |
| `projects/ebook-generator/specs/features/known-issues-f09.md` §p5-05-plan-f09-payments round 1, findings 2-10; round 2, findings 11-15 | by the rule (round 2 tagged `languages`, `app`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f02.md` §p5-01-plan-f02-order round 1, findings 4-7; `known-issues-f01.md` §p5-07-plan-f01-accounts round 1, findings 4-6 and round 2, findings 3-6; `known-issues-f03.md` §p5-02-plan-f03-generation round 1, findings 4-9 | by the rule (tagged `app`, `languages`); accounted in the plan |

## Out of scope

- The full payments list (every payment, pack, plan and credit movement, f11 AC15) → the credits and plan slices.
  `billing.recheck` for a payment open at its window's end → the deletion plan (plan Risk 11).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `xhigh` (refund code). Author: `implementer`, Sonnet 5.5 at `high`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: written by `p5-09-plan-f11-admin` (plan `plans/feature-11-admin.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator-delegated loading edit after `p5-09-plan-f11-admin` round 1 (PASS): Files to load gains `known-issues-f11.md` §p5-09-plan-f11-admin round 1, findings 1-7, the section the rule selects for this card's modules. Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator edit 2026-12-29 (p5-11 round 1, High 2): Files to load names this upstream card in `board/done/`, not `board/todo/` (`p6-f09-05`; each is upstream, so it is in `done/` when this card can be claimed). No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a (planner, `p5-a22-remodule-screens` AC3, AC5, AC6; ADR 0011 and ADR 0013 accepted): modules: `src/app`, `languages` → `src/app/admin/payments`, `src/app/api/admin/payments`, `src/app/admin/page.tsx`; `catalogue/f11`. depends_on: + `p6-languages-catalogue-per-feature`. Why gains the entry behind each edge. No criterion changed.
