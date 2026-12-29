---
id: p6-f09-11-pay-and-refund-e2e
title: "End to end on the fake provider: a book paid, receipted and refunded; every captured payment delivered or refunded"
phase: 6
agent: e2e-tester
reviewer: reviewer-code
status: todo
modules: [ebook-app/tests/f09-e2e]
depends_on: [p6-f09-10-pending-and-extra-payment-failed]
milestone: M4
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p6-f09-11-pay-and-refund-e2e — End to end on the fake provider: a book paid, receipted and refunded; every captured payment delivered or refunded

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

Walk the running app on this Mac (web and worker processes, local Postgres, the fake provider, email to the local log)
through the core-first payment paths and show that every captured payment ends delivered or refunded (SPEC N4). No key,
no real money.

## Why these dependencies

`p6-f09-10-pending-and-extra-payment-failed`, the last card of this plan; through the chain it follows `p6-f02-15` (a
failed order's refund) and `p6-f03-15`.

## Acceptance criteria

- [ ] AC1 — Given a new local user in India, when they order a Basic book and complete the fake checkout, then they pick
  India once, pay the quote in ₹, see the accepted order with its receipt link, and find the receipt in the app and in
  the local log (f09 AC2, AC5, AC6).
- [ ] AC2 — Given a user who picks another country, when they order and pay, then the quote, the charge and the receipt
  are in $, as the admin set it (f09 AC1, AC2, AC4).
- [ ] AC3 — Given an order whose making is forced to fail (the fake text AI failing every attempt), when it ends, then
  its payment ends `refunded` on the fake provider, the user is told with the bank's time, and the order page shows the
  record beside the refund (SPEC F3; `p6-f02-15`).
- [ ] AC4 — Given two completed checkouts for one order, and a refund the fake refuses for low balance until a later
  capture, when the run ends, then the first payment is kept, the second refunded, and the refused refund issued after
  the capture; a refund scripted to fail three times is `stopped` and listed for the owner (f09 AC22; provider-calls.md).
- [ ] AC5 — Given the run's database at its end, when every captured payment is counted, then each is `delivered`,
  `refunded`, or `refund-owed` with a row `stopped` and listed for the owner, and none is captured with neither; the
  exact commands and the counts are in this card's handoff log.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/e2e-tester.md` | role |
| `factory/standards/definition-of-done.md` §End-to-end card | the gate |
| `projects/ebook-generator/plans/feature-09-payments.md` §Phase table, §Feature criteria covered | what this run checks |
| `projects/ebook-generator/specs/features/feature-09-payments.md` §Acceptance criteria (AC1-AC6, AC20-AC22) | the behaviour |
| `projects/ebook-generator/specs/SPEC.md` §F3 (failure modes), §Non-functional requirements (N4) | the bound |
| `projects/ebook-generator/architecture/provider-calls.md` §The stop and the failure bound | what a stopped refund looks like |
| `projects/ebook-generator/adr/0002-hosting-and-jobs.md` §The core-first slice, traced | the processes run |
| `projects/ebook-generator/specs/features/known-issues-f09.md` INDEX only | every entry is accounted in the plan |

Known-issues lists by the rule: the suite is no module of the map; none applies beyond the feature's list.

## Out of scope

- Razorpay test mode → the switch-in card (plan Risk 2). Packs, the plan, account deletion → later slices.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high` (a walk of code already reviewed at `xhigh`; it ships no code). Author: `e2e-tester`, Sonnet 5.5 at `medium`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: written by `p5-05-plan-f09-payments` (plan `plans/feature-09-payments.md`). Not claimed.
