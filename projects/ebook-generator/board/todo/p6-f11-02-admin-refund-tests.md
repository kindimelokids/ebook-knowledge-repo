---
id: p6-f11-02-admin-refund-tests
title: "Failing tests: the admin refunds a delivered book once, never while it runs, never twice, and the user is told"
phase: 6
agent: test-writer
reviewer: reviewer-code
status: todo
modules: [ebook-app/tests/f11-refund]
depends_on: [p6-f02-15-failed-order-refund, p6-f09-05-owner-resolves-refund]
milestone: M4
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p6-f11-02-admin-refund-tests — Failing tests: the admin refunds a delivered book once, never while it runs, never twice, and the user is told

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

A test-first card: a failing suite in `ebook-app/tests/f11-refund/` that pins down the admin's refund of a book before
`p6-f11-05` builds it. The invariants are not obvious (one refund per order across F3 and the admin, none while a run may
refund itself, none inside the deciding transaction), so they are written first, against
`orders.adminRefund(orderId, adminId, {now})` and `billing.refundableNow(paymentId, now)` exactly as
`plans/feature-11-admin.md` §Admin interface gives them, and `billing`'s calls as `plans/feature-09-payments.md`
§Billing interface gives them. Every group is card 05's; no group needs any other card's code.

## Why these dependencies

`p6-f02-15-failed-order-refund`: F3's refund of a failed order, which the suite races against the admin's; through it
`orders`, `generation`'s events, `notifications` (`p6-f03-09`), `library` (`p6-f03-02`) and `billing.refund`
(`p6-f09-03`) exist. `p6-f09-05-owner-resolves-refund`: `billing`'s refund rows end to end on the fake provider.

## Acceptance criteria

- [ ] AC1 — Given card 05's criteria AC2-AC4, when the suite runs, then each has a test named after it and the f11 AC it
  checks (AC23, AC24 core part, AC25, AC33, AC34), and each fails with a message naming the missing behaviour
  (`orders.adminRefund` or `billing.refundableNow` absent), not an import error: every module imported exists upstream.
- [ ] AC2 — Given fixtures of a delivered order paid in money; an accepted order still being made; a failed order F3
  refunded; an order the admin already refunded; the admin's own order; a payment past the age mark (`now` injected); a
  payment never captured; two admin refunds of one order at once; and an admin refund of a running order racing its
  `JobEnded`, when the suite runs, then it asserts each answer of §Admin interface, and that a refusal changes nothing.
- [ ] AC3 — Given the invariants, then the suite states and asserts them: per order at most one refund is decided across
  F3 and the admin; the fake provider records no call before `adminRefund`'s transaction commits; after it `billing.refunds`
  issues once and the payment ends `refunded`; the book and its versions read back unchanged through `library.version`.
- [ ] AC4 — Given a refund decided, then exactly one `admin-refund` notice is asserted, key `admin-refund:<orderId>`, by
  email in the local log and in the app, in the user's app language, with the amount and the bank time; a repeated call
  sends none (f11 AC23).
- [ ] AC5 — Given the finished suite, then the exact command to run it and the expected failures are in this card's
  handoff log.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/test-writer.md` | role |
| `factory/standards/definition-of-done.md` §Per-card-kind gates (**Code — a test-first card**) | the gate |
| `factory/standards/design-principles.md` §Tests first | rules the tests are reviewed against |
| `projects/ebook-generator/board/todo/p6-f11-05-admin-refunds-a-book.md` §Acceptance criteria | what the tests pin down |
| `projects/ebook-generator/plans/feature-11-admin.md` §Admin interface (rows `orders.order`, `orders.adminRefund`, `billing.refundableNow`, Notice `admin-refund`), §Risks rows 2-4 | the exact shapes and choices |
| `projects/ebook-generator/plans/feature-09-payments.md` §Billing interface | `refund`, `payment`, the fake provider's answers |
| `projects/ebook-generator/architecture/provider-calls.md` §The rule, §The stop and the failure bound (the 6-month limit) | no call in the transaction; the age mark |
| `projects/ebook-generator/specs/features/feature-11-admin.md` §Acceptance criteria (AC23-AC25, AC33, AC34) | the behaviour |
| `projects/ebook-generator/board/done/p6-f02-15-failed-order-refund.md` §Acceptance criteria | F3's refund the suite races |
| `projects/ebook-generator/specs/features/known-issues-f11.md` whole | the feature's list; every entry is accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f09.md` §p5-05-plan-f09-payments round 1, findings 2-10 | finding 5 (imports before their module exists) is AC1's rule |
| `projects/ebook-generator/architecture/known-issues-architecture.md` §risk-001…m1 round 2, findings 2-5; §risk-001…m1 round 1, findings 2-5 | `billing`'s refund rows the fixtures drive; accounted in the plan |

## Out of scope

- The admin's refund screen and its notice words → `p6-f11-05`. Credits refunds (AC23's credits, AC24's credits) → the
  credits slice (plan Risk 11). Fixes, rewrites and checks → features 10 and 07.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `xhigh` (refund invariants). Author: `test-writer`, Sonnet 5.5 at `high`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: written by `p5-09-plan-f11-admin` (plan `plans/feature-11-admin.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator edit 2026-12-29 (p5-11 round 1, High 2): Files to load names this upstream card in `board/done/`, not `board/todo/` (`p6-f02-15`; each is upstream, so it is in `done/` when this card can be claimed). No criterion changed.
