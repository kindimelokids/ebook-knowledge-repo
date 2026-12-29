---
id: p6-f02-04-pay-tests
title: "Write failing tests for a per-book payment confirmed once accepting its order once"
phase: 6
agent: test-writer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/tests/f02-pay]
depends_on: [p6-f02-01-order-form.f1-no-word-outside-t]
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-c8968afb
claimed_at: 2026-12-29T13:28:37+0530
branch: card/p6-f02-04-pay-tests
created: 2026-12-29
---

# p6-f02-04-pay-tests — Write failing tests for a payment confirmed once accepting its order once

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

A test-first card: a failing suite in `ebook-app/tests/f02-pay/` for the money path, before `jobs`, `billing`
(`p6-f02-07`) and the order's acceptance (`p6-f02-11`) exist. Its invariants are not obvious: provider events come
more than once, a capture can follow a failure, and a crash can fall between the capture and the acceptance.

## Why these dependencies

`p6-f02-01-order-form`: it sets up the test runner. The suite is written against module-map's interfaces of `jobs`,
`billing` and `orders` and ADR 0001's fake provider, which do not exist yet.

## Acceptance criteria

- [ ] AC1 — Given the criteria of `p6-f02-07` and `p6-f02-11`, when the suite runs, then each has a test named after it,
  and each fails with a message naming the missing behaviour, not an import error.
- [ ] AC2 — Given the invariants, then the suite states and asserts them: a provider event whose event id is recorded
  does nothing; a `PaymentConfirmed` published in a `db.tx` that rolls back is never delivered (ADR 0002 Decision 3);
  `billing.claim` returns true once per payment; the amount sent to the provider is the quote's, never the current
  price (f02 AC16; map rule 5).
- [ ] AC3 — Given the fixtures (fake checkout completed, failed, cancelled; a confirmation delivered twice; a capture
  after `failed`, Razorpay's late authorisation; the worker killed between the capture and the acceptance), when the
  suite runs, then each ends with one accepted order or none, and no payment is captured without its order accepted
  or held `unclaimed` (f02 AC26, AC28).
- [ ] AC4 — Given a job whose first run is still going when a retry of it starts (ADR 0002 prototype case P9b), when the
  first run succeeds, then the suite expects no `giveUp` and no `jobs_lost` row, so `p6-f02-07` AC3 has its test
  (`adr/known-issues-adr.md` §ADR 0002 fix card .f1-retention-sweep, finding 1).
- [ ] AC5 — Given the finished suite, then the exact command to run it (with the local Postgres it needs) and the
  expected failures are in this card's handoff log.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/test-writer.md` | role |
| `factory/standards/definition-of-done.md` §Code — a test-first card | the gate |
| `projects/ebook-generator/plans/feature-02-order.md` §Phase table, §Risks rows 11, 12 | the cards these tests are for |
| `projects/ebook-generator/board/todo/p6-f02-07-per-book-payment.md` §Acceptance criteria | criteria to test |
| `projects/ebook-generator/board/todo/p6-f02-11-pay-accepts-order.md` §Acceptance criteria | criteria to test |
| `projects/ebook-generator/specs/features/feature-02-order.md` §Acceptance criteria (AC16, AC26, AC28) | the behaviour |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `jobs`, `billing`, `orders`), §Allowed calls (`orders` row) | the interfaces under test |
| `projects/ebook-generator/adr/0001-payment-provider.md` §Decision | payments and the boundary |
| `projects/ebook-generator/adr/0002-hosting-and-jobs.md` §Decision, §The core-first slice, traced | enqueue in the tx, restarts |
| `projects/ebook-generator/prototypes/job-runner/README.md` | P1-P9: the cases already shown |
| `projects/ebook-generator/adr/known-issues-adr.md` §ADR 0002 round 1, findings 3-9; §ADR 0002 fix card .f1-retention-sweep, findings 1-6 | loaded by the rule (`jobs`) |
| `projects/ebook-generator/architecture/known-issues-architecture.md` §risk-001…m1 round 2; §risk-001…f1-close-note-intent round 1; §risk-001…m1 round 1 | loaded by the rule (`billing`); about refunds, which these tests do not cover |
| `projects/ebook-generator/specs/features/known-issues-f02.md` INDEX only | every entry is accounted in the plan |

## Out of scope

- Making them pass → `p6-f02-07`, `p6-f02-11`. Refunds of any kind → `p5-05`'s plan; receipts → `p5-05`.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `xhigh` (payment code). Author: `test-writer`, Sonnet 5.5 at `high`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: written by `p5-01-plan-f02-order` (plan `plans/feature-02-order.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: `depends_on` now names `p6-f02-01-order-form.f1-no-word-outside-t`, the open card of the split chain, in place of the closed `p6-f02-01-order-form` (split-code-cards.md §The held scope step 2). No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb: claimed.
