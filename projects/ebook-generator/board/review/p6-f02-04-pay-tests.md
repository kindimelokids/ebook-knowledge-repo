---
id: p6-f02-04-pay-tests
title: "Write failing tests for a per-book payment confirmed once accepting its order once"
phase: 6
agent: test-writer
reviewer: reviewer-code
status: review
modules: [ebook-app/tests/f02-pay]
depends_on: [p6-f02-01-order-form.f1-no-word-outside-t]
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-c8968afb
claimed_at: 2026-12-29T13:28:37+0530
branch: card/p6-f02-04-pay-tests
created: 2026-12-29
review_round: 1
review_lines: 1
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

- [x] AC1 — Given the criteria of `p6-f02-07` and `p6-f02-11`, when the suite runs, then each has a test named after it,
  and each fails with a message naming the missing behaviour, not an import error.
- [x] AC2 — Given the invariants, then the suite states and asserts them: a provider event whose event id is recorded
  does nothing; a `PaymentConfirmed` published in a `db.tx` that rolls back is never delivered (ADR 0002 Decision 3);
  `billing.claim` returns true once per payment; the amount sent to the provider is the quote's, never the current
  price (f02 AC16; map rule 5).
- [x] AC3 — Given the fixtures (fake checkout completed, failed, cancelled; a confirmation delivered twice; a capture
  after `failed`, Razorpay's late authorisation; the worker killed between the capture and the acceptance), when the
  suite runs, then each ends with one accepted order or none, and no payment is captured without its order accepted
  or held `unclaimed` (f02 AC26, AC28).
- [x] AC4 — Given a job whose first run is still going when a retry of it starts (ADR 0002 prototype case P9b), when the
  first run succeeds, then the suite expects no `giveUp` and no `jobs_lost` row, so `p6-f02-07` AC3 has its test
  (`adr/known-issues-adr.md` §ADR 0002 fix card .f1-retention-sweep, finding 1).
- [x] AC5 — Given the finished suite, then the exact command to run it (with the local Postgres it needs) and the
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

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (test-first card) on 2026-12-29, 3 items fixed: the
  orders tests failed with a `.tsx` import error (now a named missing-behaviour message); a TypeScript check of the suite
  found 5 type errors (fixed, `tsc --noEmit` clean); a worker-down test sat in a file whose own worker would have
  handled the job (moved to `worker-kill.test.ts`, whose world is web-only).

Evidence: app branch `card/p6-f02-04-pay-tests`, commit `21470bb` (tests, VERIFY.md), pushed, not merged. 59 tests in six files
under `tests/f02-pay/`. Run, expected failures and the table below are in the handoff log. The SQL the suite relies on was
checked against a real pg-boss 12.43.0 on a throwaway Postgres 17 in scratch (not committed): `forceRetry` makes a second
run start while the first still runs, with `retry_count` 1; the delete-and-insert of one id in one statement fires the
guard trigger and leaves the row; the `pgboss.queue` columns and `create database` work. No reference implementation was
written, so the passing side of each test is unproven until `p6-f02-07` and `p6-f02-11` run it.

| AC | Evidence (test file, test name prefix) | Met? |
|---|---|---|
| AC1 each criterion of `p6-f02-07` and `p6-f02-11` has a test named after it, failing with a message naming the missing behaviour | 07 AC2: `billing-pay.test.ts` "p6-f02-07 AC2: ..." (20 tests: completed, failed, cancelled, capture after failed, failure after capture, event id recorded, racing events, reused id, unknown order, malformed events, claim x3, tampered quote, bad amounts, retry, record shape, no network, no vendor type). 07 AC3-AC5: `jobs.test.ts` "p6-f02-07 AC3/AC4/AC5: ..." (8). 11 AC2-AC4: `orders-pay.test.ts` "p6-f02-11 AC2/AC3/AC4: ..." (8); 11 AC5 kill half: `worker-kill.test.ts`. 07 AC1 and 11 AC1 ("tests pass unchanged") are for the implementers. Failure messages: "billing ... is not implemented yet: src/modules/billing/index.ts does not exist (p6-f02-07 makes this pass)", the same for `jobs`, and "orders does not export createOrders(...) in a form this suite can load (p6-f02-11)" | yes (11 AC5's "run command starts a new worker" has no test: no such command exists; see VERIFY.md) |
| AC2 invariants stated and asserted: recorded event id does nothing; a rolled-back `PaymentConfirmed` never delivered; `claim` true once; amount is the quote's | VERIFY.md §Invariants 1-10. `billing-pay.test.ts` "an event id already recorded does nothing"; `billing-events.test.ts` "ADR 0002 Decision 3: ... rolls back is never delivered" (+3); `billing-pay.test.ts` "billing.claim returns true once per payment, even when many callers race"; "f02 AC16: the amount sent to the provider is the quote" (+2); `billing-invariants.test.ts` (5 seeds x 6 payments, six orders of capture/failure/cancel, 25 random quotes) | yes |
| AC3 fixtures: completed, failed, cancelled, confirmation twice, capture after failed, worker killed between capture and acceptance; one accepted order or none, no capture without an accepted order or held unclaimed | `orders-pay.test.ts` "p6-f02-11 AC2" (completed), "AC4" failed / cancelled / late capture / delivered twice (event twice and handler twice) / second payment, and `assertNoStrayCapture` after each; `worker-kill.test.ts` "a capture while no worker runs" and "a worker killed while it holds the confirmation" (real child process, SIGKILL) | yes |
| AC4 first run still going when a retry starts: no `giveUp`, no `jobs_lost` row | `jobs.test.ts` "p6-f02-07 AC3: a first run that succeeds while its retry is waiting ..." and "... while its retry is already running does not delete the retry's row" (the second also asserts the row stays `active`, `retry_count` 1) | yes |
| AC5 exact command and expected failures in the handoff log | handoff log below | yes |

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `xhigh` (payment code). Author: `test-writer`, Sonnet 5.5 at `high`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb (test-writer, Sonnet 5.5, high): tests written, branch `card/p6-f02-04-pay-tests` commit `21470bb`
  pushed to `ebook-app`, not merged. **Run** (from the worktree or the merged tree, `ebook-app`):
  `node --test --test-concurrency=1 tests/f02-pay/*.test.ts`. It needs a local Postgres 17: the `embedded-postgres`
  package (`p6-f02-02` adds it; `support.ts` starts it on a free port in a temp folder) or any Postgres 17 in
  `F02_PAY_DATABASE_URL`; no key, no network, fake provider only. `npm test` globs `test/` only, so `p6-f02-07` must
  widen it. `worker-kill.test.ts` waits out the 22 s restart bound (about a minute). **Expected failures today: 59 of 59
  fail, 0 pass** (59 = `billing-pay` 24, `jobs` 17, `orders-pay` 8, `billing-events` 5, `billing-invariants` 3,
  `worker-kill` 2): 31 with "billing (per-book payment on the fake provider) is not implemented yet:
  src/modules/billing/index.ts does not exist (p6-f02-07 makes this pass)"; 15 with the same for `jobs`; 10 with
  "orders does not export createOrders(...) in a form this suite can load (p6-f02-11): src/modules/orders/index.ts reaches a
  .tsx file, which plain Node cannot import"; 3 static checks name `jobs` or `billing` the same way. None is an import
  error. As each module lands the failures move to the next missing piece (the fake provider, the migrations, the
  behaviour); the DB-dependent tests have not run yet and were checked only as SQL against a real pg-boss (see Pre-flight).
- **Interface assumptions the map does not fix** (VERIFY.md §Output contract, one table): `createJobs/createBilling/
  createOrders` factories with injected `now`; `jobs` roles `web`/`worker`, `start/stop/sweepLost`, a test-only
  `retryDelaySecondsForTests`; `billing.subscribe`, `pay` returning `{paymentId}` or `{refused}`, `handleProviderEvent(request)
  → Response`; the fake provider's `createFakeProvider({now,onCall})` with `orders()` and `webhook(...)`; `orders.draft/
  summary/accept/order/listFor`; `orders/index.ts` must load under plain Node (today it re-exports a `.tsx` screen). The
  implementer of `p6-f02-07`/`-11` meets them or amends test and VERIFY.md together, with a note here. **Reviewer, check
  these first.**
- **Gaps found, not decided** (no rule in ADR 0001, the map or f02 says): what a capture whose amount differs from the
  payment's must do (only "the recorded amount never changes" is asserted); how the sweep and `jobs_lost` columns are named
  (only counts are used). `p6-f02-11` AC5's "the run command starts a new worker" cannot be tested until the command
  exists: the end-to-end walk of `p6-f02-11` must do it.
- Note on attribution: the brief asked for a `Claude Opus 5.5` co-author trailer; the commits carry the harness's
  `Claude Sonnet 5.5` line, the model that wrote them.

- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: written by `p5-01-plan-f02-order` (plan `plans/feature-02-order.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: `depends_on` now names `p6-f02-01-order-form.f1-no-word-outside-t`, the open card of the split chain, in place of the closed `p6-f02-01-order-form` (split-code-cards.md §The held scope step 2). No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb: released to review/ (round 1). tests committed 21470bb on card/p6-f02-04-pay-tests; 59 of 59 fail naming the missing module
