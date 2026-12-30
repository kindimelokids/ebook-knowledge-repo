---
id: p6-f09-05-owner-resolves-refund
title: "The owner issues a stopped refund again, or closes it as paid outside, never paying twice"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/modules/billing]
depends_on: [p6-f09-04-refund-sweep-and-stop, p6-f09-01-refund-tests.m1-gathered, p6-f09-01-refund-tests.m2-gathered]
milestone: C
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p6-f09-05-owner-resolves-refund — The owner issues a stopped refund again, or closes it as paid outside, never paying twice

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

`billing.resolveRefund` gives the owner the two calls on a `stopped` or `owner-fix` refund (provider-calls.md §The
owner's call): issue it again, or close it as refunded outside the provider, by an intent row (`closing`) whose note
`billing.refunds` writes at the fake provider after the commit. Whatever the timing, the user is refunded once. A
surface split (`task-sizing.md` §Splitting, 3): verified by `p6-f09-01`'s tests; the admin's screen is `p5-09`'s plan.

## Why these dependencies

`p6-f09-04-refund-sweep-and-stop`: the `stopped` and `owner-fix` states, the sweep that finishes a close, and the same
module (`billing`).

## Acceptance criteria

- [ ] AC1 — Given `p6-f09-01`'s tests for this card, when it ends, then each passes, unchanged.
- [ ] AC2 — Given a `stopped` or `owner-fix` row, when `resolveRefund(paymentId, {reissue}, ownerId)` runs, then the row
  goes `owed` with the next attempt, recorded as the failure bound's new floor with the owner's id, and its step's read
  first records any refund the owner made at the provider meanwhile; on any other state it is refused and changes nothing.
- [ ] AC3 — Given `{closedOutside: note}`, when it runs, then in one `db.tx` the row goes `closing` by compare-and-set
  with the owner's id, note and time, and `<provider key>:close:<time>` is enqueued; the step writes `rf_closed_by_owner`
  outside any `db.tx`, reads it back, and only then records `closed-by-owner` and `refunded-by-owner`; a failed first
  read, write or read-back leaves `closing` (arch KI §risk-001…f1, finding 1); 24 hours `closing` alerts once (§risk-001…m1 round 2, finding 3).
- [ ] AC4 — Given an `owner-fix` row whose entry has passed its read, when the owner closes it before that entry's call,
  then no refund is sent after the close commits, or the close is refused with the reason, so the user is never
  refunded twice (arch KI §risk-001…m1 round 2, finding 2); a `pending` row is never closed (§risk-001…m1 round 1, finding 3).
- [ ] AC5 — Given provider-calls.md §The stop's regression step 8 and step 7's not-erased variant, when run as tests,
  then each passes; a `closing` or `closed-by-owner` row offers no reissue.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Error handling | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-09-payments.md` §Phase table, §Billing interface, §Risks row 8 | the shapes; owner alerts, raised through `p6-f09-03`'s alert with its worded reasons (this card adds no words) |
| `projects/ebook-generator/architecture/provider-calls.md` §Refunds: the billing.refunds queue (Issuing step 2), §Keys, attempts and job keys, §The stop and the failure bound | the behaviour |
| `projects/ebook-generator/architecture/module-map.md` §Modules (row `billing`, `resolveRefund`), §Rules every module keeps (3, 9) | boundaries |
| `projects/ebook-generator/architecture/known-issues-architecture.md` §risk-001…m1 round 2, findings 2-5; §risk-001…f1-close-note-intent round 1; §risk-001…m1 round 1, findings 2-5 | loaded by the rule (`billing`); AC3, AC4 |
| `projects/ebook-generator/specs/features/known-issues-f02.md` §p5-01-plan-f02-order round 1, findings 4-7 | loaded by the rule (tagged `billing`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f09.md` §p5-05-plan-f09-payments round 1, findings 2-10; §p5-05-plan-f09-payments round 2, findings 11-15 | loaded by the rule (both tagged `billing`); no finding names this card; recorded issues, not this card's criteria |

## Out of scope

- Any owner-alert wording → `p6-f09-03` adds every reason this card raises; this card edits no `languages`.
- The admin's payments screen and its audit log → `p5-09`'s plan. A restore's replay of a close → later (account deletion).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `xhigh` (refund code). Author: `implementer`, Sonnet 5.5 at `high`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: written by `p5-05-plan-f09-payments` (plan `plans/feature-09-payments.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: `p5-05-plan-f09-payments` round 2 (PASS, finding 14): Files to load gains `known-issues-f09.md` §round 1, findings 2-10 and §round 2, findings 11-15, the sections the rule selects for this card's modules. Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-f266b915: `depends_on` gains `p6-f09-01-refund-tests.m1-gathered` (coordinator's instruction): its findings 6 and 7 touch the double-refund window (a close committed between a refund entry's read and its POST), so the suite must settle them before this card starts. Not claimed.
