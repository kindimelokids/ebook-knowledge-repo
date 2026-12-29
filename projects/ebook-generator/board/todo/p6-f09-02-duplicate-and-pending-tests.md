---
id: p6-f09-02-duplicate-and-pending-tests
title: "Failing tests: the first confirmed payment applies, a later one is refunded, a pending one ends by the provider's answer"
phase: 6
agent: test-writer
reviewer: reviewer-code
status: todo
modules: [ebook-app/tests/f09-duplicates]
depends_on: [p6-f02-11-pay-accepts-order]
milestone: M3
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p6-f09-02-duplicate-and-pending-tests — Failing tests: the first confirmed payment applies, a later one is refunded, a pending one ends by the provider's answer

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

A test-first card: a failing suite in `ebook-app/tests/f09-duplicates/` for `p6-f09-09` and `-10`, before they exist.
Its invariants are not obvious: several payments may be open for one order (delegated Q12), events come at least once
and in any order, a capture can follow a failure (owner G10), and the first payment confirmed is never refunded.

## Why these dependencies

`p6-f02-11-pay-accepts-order`: `orders`' `PaymentConfirmed` handler, the pay screen and the fake checkout exist, so the
suite drives them; it is written against this plan's §Billing interface for what 09 and 10 add.

## Acceptance criteria

- [ ] AC1 — Given the criteria of `p6-f09-09` and `-10`, when the suite runs, then each has a test named after it, and
  each fails with a message naming the missing behaviour, not an import error.
- [ ] AC2 — Given the invariants, then the suite asserts them: of two payments for one order, the first confirmed is
  claimed and never refunded, the second goes through `refundUnclaimed` once, in either arrival order; a redelivered
  confirmation does nothing; a pending payment shows pending until the provider answers, with no app timer (f09 D1).
- [ ] AC3 — Given the fixtures (two fake checkouts for one order, both completed; a capture after `failed`, with the
  order unpaid and with it paid; a pending payment that fails, with no other confirmed and with one confirmed; an extra
  payment cancelled on the pay screen), when the suite runs, then each ends with one accepted order and every other
  captured payment refunded, and with the notices f09 AC20-AC22 name, once per payment key.
- [ ] AC4 — Given the notices, then each test reads them from the local log and the in-app list by key
  (`payment-extra-refunded`, `payment-failed`, `payment-extra-failed`), so a second send fails the test.
- [ ] AC5 — Given the finished suite, then the exact command to run it and the expected failures are in this card's
  handoff log.
- [ ] AC6 — `billing.refundUnclaimed` is tested here and nowhere earlier (coordinator note 2026-12-29, owner-delegated:
  recommended option; `p6-f02-04-pay-tests` round 2 High 1; plan `feature-02-order.md` Risk 11): `p6-f02-04-pay-tests` takes its
  two `refundUnclaimed` tests out, so this card holds them. (a) Of a race between `claim` and `refundUnclaimed` on one
  captured payment, exactly one wins, five rounds; afterwards both answer false (`tests/f02-pay/billing-pay.test.ts:194-204` at
  ebook-app `card/p6-f02-04-pay-tests` `2ab29a2`). (b) `refundUnclaimed` decides the refund as `billing.refund` does: it
  answers true, the payment is `refund-owed`, a refund row `owed` with attempt 1 exists, one entry `rf-<paymentId>-1:decided`
  is on `billing.refunds`, and a second call answers false and writes nothing (same file :206-221). (c) A second payment of an
  order already accepted reaches `refundUnclaimed` through `orders`' handler and ends `refund-owed` with its refund row
  (what `tests/f02-pay/orders-pay.test.ts` no longer requires).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/test-writer.md` | role |
| `factory/standards/definition-of-done.md` §Code — a test-first card | the gate |
| `projects/ebook-generator/plans/feature-09-payments.md` §Phase table, §Billing interface, §Risks rows 3, 4 | the cards and shapes |
| `projects/ebook-generator/board/todo/p6-f09-09-duplicate-payment-refunded.md` §Acceptance criteria | criteria to test |
| `projects/ebook-generator/board/todo/p6-f09-10-pending-and-extra-payment-failed.md` §Acceptance criteria | criteria to test |
| `projects/ebook-generator/specs/features/feature-09-payments.md` §Acceptance criteria (AC20-AC22), §Open questions (Q12, Q14, D1) | the behaviour |
| `projects/ebook-generator/architecture/deletion-payments.md` §The handoff to orders | claim or refundUnclaimed, first commit decides |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `billing`, `orders`), §Allowed calls (`orders` row) | the interfaces under test |
| `projects/ebook-generator/specs/features/known-issues-f09.md` §Medium (m6-pending-without-end), §Medium (f1.m1-fatal-row-try-again) | the two entries these tests carry |
| `projects/ebook-generator/specs/features/known-issues-f02.md` INDEX only | every entry is accounted in the plan |

## Out of scope

- Making them pass → `p6-f09-09`, `-10`. Refund issuing → `p6-f09-01`. Packs and plan months → later slices.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `xhigh` (payment code's tests). Author: `test-writer`, Sonnet 5.5 at `high`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: written by `p5-05-plan-f09-payments` (plan `plans/feature-09-payments.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3 (coordinator edit, `p6-f02-04-pay-tests` round 2 High 1): AC6 added: this card holds the two `refundUnclaimed` tests that the pay suite drops.
