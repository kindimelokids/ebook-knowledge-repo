---
id: p6-f02-11-pay-accepts-order
title: "Pay the per-book price on the pay screen: the order is accepted, or kept as entered if payment fails"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/app/new, ebook-app/src/app/pay, ebook-app/src/app/api/payments, ebook-app/src/app/composition.ts, ebook-app/src/worker, ebook-app/src/modules/languages/catalogue/f02, ebook-app/src/modules/orders, ebook-app/test/orders-pay.test.ts, ebook-app/test/orders-draft.test.ts, ebook-app/test/orders-form.test.ts, ebook-app/test/order-form-app.test.ts, ebook-app/test/languages.test.ts, ebook-app/test/instrumentation.test.ts, ebook-app/test/startup-refusal.test.ts, ebook-app/test/helpers/server.ts, ebook-app/test/helpers/explore.ts, ebook-app/test/helpers/rendered.ts, ebook-app/test/rendered-words.test.ts, ebook-app/src/instrumentation.ts]
depends_on: [p6-f02-07-per-book-payment, p6-f02-07-per-book-payment.m2-gathered, p6-f02-07-per-book-payment.m4-gathered, p6-f02-10-sensitive-tick-or-confirm, p6-f02-map-sync-2, p6-f04-01-dated-disclaimer-wording.m2-gathered, p5-generation-interface-decisions, p6-languages-catalogue-per-feature]
milestone: C
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p6-f02-11-pay-accepts-order — Pay on the pay screen: the order is accepted, or kept if payment fails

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

From the summary the user chooses the per-book price, pays on the pay screen against the local fake provider, and the
order is accepted once the payment is confirmed, with no further step asked; a failed or cancelled payment leaves the
order as entered, to try again. It wires what `app` owns: the fake provider's event route, the worker entry (ADR 0002:
its own process, every queue's handler) and `orders`' subscription to `billing.PaymentConfirmed` / `PaymentFailed`.

## Why these dependencies

`p6-f02-07-per-book-payment` (`billing.pay`, `claim`, the events, `jobs`), `p6-f02-10-sensitive-tick-or-confirm`
(no order reaches pay unchecked; the same modules). Through `p6-f02-07` it follows `p6-f02-04`'s tests.

Re-moduled 2026-12-30 by `p5-a22-remodule-screens` (ADR 0011, ADR 0013): `src/app` is now `src/app/new`, `src/app/pay`, `src/app/api/payments`, `src/app/composition.ts`; `languages` is now `catalogue/f02`. Where a sentence above says `src/app` or `languages`, read these entries. The entry behind each edge it keeps, as it now stands: `p6-f02-07-per-book-payment` (done); `p6-f02-07-per-book-payment.m2-gathered` (done); `p6-f02-07-per-book-payment.m4-gathered` (done); `p6-f02-10-sensitive-tick-or-confirm` (`languages/catalogue/f02`, `orders`, `src/app/new` and 8 shared test files); `p6-f02-map-sync-2` (done); `p6-f04-01-dated-disclaimer-wording.m2-gathered` (done); `p5-generation-interface-decisions` (done); `p6-languages-catalogue-per-feature` (it moves the words into the catalogue folders named here, ADR 0011 Follow-ups).

## Acceptance criteria

- [ ] AC1 — Given `p6-f02-04`'s orders-level tests, when this card ends, then each passes, unchanged.
- [ ] AC2 — Given a priced, checked order, when the user chooses the per-book price and completes the fake checkout
  (B05), then on `PaymentConfirmed` `orders`, in one `db.tx`, calls `billing.claim` and only if it returns true
  accepts the order; the user lands on the accepted order with no further step asked (f02 AC26, acceptance part; map
  `orders` subscriptions). The making it starts carries the order's author name as `jobSpec.author`, as `p6-f02-17` does.
- [ ] AC3 — Given the admin changed the price after the user saw it, when the user pays without changing the order,
  then the amount charged is the held quote's (f02 AC16).
- [ ] AC4 — Given a payment that fails or is cancelled, when the user returns to the order, then nothing is charged, no
  order is accepted, every field is as entered and they may try again (f02 AC28; A08 `#s-recov`, F2.25); and given a
  confirmation delivered twice, then the order is accepted once.
- [ ] AC5 — Given the worker process exits with an error while the local run command runs, when it does, then a new
  worker starts and a pending confirmation is still handled once (`adr/known-issues-adr.md` §ADR 0002 round 1,
  finding 5). *(Re-cut 2026-12-29.)* Given either process starting, then `src/instrumentation.ts` `register` adds
  `billing.setup()` after `p6-f02-05a`'s four `setup()` calls and starts a `web` `jobs` instance for the event route's
  enqueue (ADR 0002 Decision 1a), and the worker entry, created at `src/worker/index.ts` (map row `app`), gets its database the same way (`DATABASE_URL`, or the local
  `embedded-postgres` the web process started, reused on its port), runs the same `setup()` calls and then
  `p6-f04-01-dated-disclaimer-wording.m2-gathered`'s exported start-up check (that card's AC6), each shown by a test.
- [ ] AC6 — Finding 1 (Medium), verbatim: `src/modules/jobs/index.ts:18; src/modules/db/index.ts:17; callers: master 5fb0163 src/app/composition.ts:22 and p6-f02-11's worker entry` — `alertOwner` and `poolMax` are built, but no caller passes them and no card is set to. `p6-f02-11`, which creates the worker entry and the web `jobs`, names neither. *Concrete failure:* Once p6-f02-11 lands as carded, the worker's `createJobs({now, role: 'worker'})` has no `alertOwner`. A `billing.events` last step that keeps failing is then only logged for about 31 days (parent Medium 8, still live in the running app). The web's `connect(url)` (composition.ts:22) and the worker's `connect` both take the default 50. That is 100, Postgres's default `max_connections`, so at full use a third client is refused (parent Medium 7).
  Met when (a) the worker's `createJobs` is given an `alertOwner` that sends the owner's alert through `messaging` and **dedupes by `alert.key`, durably**: `jobs` remembers delivered keys only in memory (`pg-boss/index.ts`), so the sender's own record, or `messaging.send`'s one-email-per-key, must hold across a worker restart (a test restarts the worker with the same failing entry and shows one email); (b) the web process's `connect` passes a smaller `poolMax` than the worker's default 50, with the budget written beside the call (for example web 20 + worker 50 = 70 of Postgres's default 100, leaving 30 for a psql or a migration), and a test shows the web's pool never exceeds it; (c) each is shown by a test.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Error handling | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-02-order.md` §Phase table, §Risks row 11 | where this card sits; a second payment |
| `projects/ebook-generator/specs/features/feature-02-order.md` §Acceptance criteria (AC16, AC26, AC28), §States and edge cases | the behaviour |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `orders`, `billing`, `app`), §Allowed calls (`orders` row, subscriptions), §Rules every module keeps (9) | the handler's one `db.tx` |
| `projects/ebook-generator/adr/0002-hosting-and-jobs.md` §Decision (item 1(b), the worker), §The core-first slice, traced (steps 2-4) | where each step runs |
| `projects/ebook-generator/design/app/direction-2/b05-pay.html` | the pay screen |
| `projects/ebook-generator/design/app/direction-2/a08-order-summary-and-price.html` (`#s-recov`) | payment failed |
| `projects/ebook-generator/adr/known-issues-adr.md` §ADR 0002 round 1, findings 3-9 (finding 5) | AC5 |
| `projects/ebook-generator/specs/features/known-issues-f02.md` INDEX only | every entry is accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f12.md` whole | by the rule (its header names `languages`); no entry is this card's criterion, each is accounted in the plan |

Known-issues lists by the rule for `orders`, `languages`, `app` (re-run 2026-12-29): `known-issues-f12.md` above; no section of any other list is tagged with them.

## Out of scope

- The receipt (f02 AC26), Razorpay test mode, refunding a second payment (`billing.refundUnclaimed`) → `p5-05`'s plan
  (plan Risk 11). Starting the book's making → `p6-f02-14`. `accounts.markPaid` → feature 01's plan (it matters only to
  text-message pools, not in the core).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `xhigh` (payment code). Author: `implementer`, Sonnet 5.5 at `high`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: written by `p5-01-plan-f02-order` (plan `plans/feature-02-order.md`). Not claimed.
- 2026-12-29 coordinator: coordinator edit 2026-12-29 (p6-f02-map-sync round 1): the module map changed what this card builds or calls; see `architecture/known-issues-architecture.md` §p6-f02-map-sync rows 5, 6 and 13: `app` keeps the wiring, in the worker entry, as `billing.on('PaymentConfirmed', orders.onPaymentConfirmed)` and `billing.on('PaymentFailed', orders.onPaymentFailed)`; event registration is `on`, not `subscribe` (the plan's start); `orders` registers nothing itself. No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb (coordinator edit): now depends on `p6-f02-map-sync-2` (the map rows for `createOrders`' content-policy instance, `listFor`, `refundUnclaimed`, and `jobs`/`db`); added to `depends_on`. No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb (architect, `p6-f02-map-sync-2`): this card builds `orders.listFor(userId)` (f08 plan row 6's shape; the pay suite's orders tests call it); its `PaymentConfirmed` handler leaves a second payment for an accepted order `unclaimed` and calls no `refundUnclaimed` (`p6-f09-09` adds it). Map `orders` row and Subscribes to. No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb (planner, `p6-f02-recut-05`): `ebook-app/src/instrumentation.ts` appended to `modules:`. `p6-f02-05a-order-draft-kept` makes the web process's start-up connect `db` and run each module's `setup()`; when this card wires `billing` and `jobs` into the web process, it adds `billing.setup()` to that list (and `jobs.start()` for a `web` instance, if the web process enqueues), and the worker entry it creates does the same connect-and-setup, then calls `p6-f04-01-dated-disclaimer-wording.m2-gathered`'s exported start-up check (that card's AC6). `orders.setup()` and `createOrders` exist from 05a. No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb (planner, `p6-f02-recut-05` round 1 fixes): AC5 now names `src/instrumentation.ts` and the worker entry's start-up (round 1 finding 7: map §Files no module owns needs an AC to name the file); `p6-f04-01-dated-disclaimer-wording.m2-gathered` added to `depends_on`, as its exported guard is called here. The earlier log note's work is now this criterion.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb (planner, `p6-f02-recut-05` closure): round 2 findings 6 and 7 of that card (known-issues-f02 §p6-f02-recut-05 round 2). (6) A `web` `jobs` instance started in `register` is module state the routes may not share, and 05a's `register` closes its pool: build the web `jobs` instance in `app`'s composition, as 05 does for `db`, unless a test shows the route sees `register`'s; and the worker must get its database by itself (`DATABASE_URL`, or the local `embedded-postgres` of this checkout's `LOCAL_PG_DIR`), surviving a web restart and starting before the web process. (7) Wiring `render`'s Typst adapter and `blob-store`'s local-folder adapter into the worker has no carrier: not this card's criterion; the coordinator gives it to the f03 card that first runs a render in the worker. No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-speedup-milestones` AC1): `ebook-app/test` in `modules:` replaced by the exact test files this card creates or edits, so cards on other test files can run beside it (`claim.sh` compares exact strings). The new test file is named `ebook-app/test/orders-pay.test.ts`. The shared helpers `test/helpers/conditionals.ts`, `explore.ts`, `rendered.ts` and `test/rendered-words.test.ts` stay named (the coordinator's note above: `KNOWN` and the drive); the module's existing test files are named because this card already holds that module. A test file or helper not in `modules:` is an undeclared module: claim-protocol §Module exclusivity. No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-2f0ca3a9 (implementer, `p6-f04-01-dated-disclaimer-wording.m2-gathered` AC6): this card creates the worker entry, so it calls `guardDraftsAtStart({mode: process.env.APP_MODE, now: Date.now})` from `content-policy` (exported by that card, on branch `card/p6-f04-01-dated-disclaimer-wording.m2-gathered` until it merges) after the entry's `db.connect` and `setup()` calls and before the entry takes work; it warns in local mode and throws in any other, so the entry must not catch it. Web `register` already calls it. No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-fe54cef2 (closer, `p6-f02-07-per-book-payment.m1-gathered` round 1 PASS): AC6 added: row 1 of that round, verbatim, by coordinator decision 2026-12-30 (owner-delegated). The worker's `createJobs` must pass an `alertOwner` that dedupes by `key` across restarts (row 4's duty), and the web `connect` a smaller `poolMax` with the budget stated. `ebook-app/src/app/composition.ts` is under `ebook-app/src/app`, already in `modules:`, so `modules:` is unchanged. `depends_on` gains `p6-f02-07-per-book-payment.m2-gathered` (the map rows for `db.inTx`, `poolMax`, `alertOwner`, `LastStepAlert` and the throwing `handleProviderEvent`), which must land before this card is claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-5f62ec3d (planner, `p5-generation-interface-decisions`, coordinator decision D1 of 2026-12-30, owner-delegated; `p6-f03-08` round 1 finding 4): the worker entry this card creates is `ebook-app/src/worker/index.ts`; AC5 names it, `ebook-app/src/worker` added to `modules:`, and `depends_on` gains `p5-generation-interface-decisions`. Its `generation` wiring, when a later card adds it, follows map row `generation` (`createGeneration`, three queues).
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-replan-milestones-a-f`): `milestone: C`. The worker entry `src/worker/index.ts` now exists before this card: `p6-f03-17a-worker-entry-and-dev` (A, upstream through `p6-f02-09`) creates it and `p6-f03-17c-render-in-worker` adds `render` (corrected 2026-12-30, `p5-replan-milestones-a-f.f1-render-in-worker`), so AC5 adds to it. `p6-f02-17-local-order-makes-the-book` (A) accepts a local-mode order with no payment and is refused in any other mode; this card's paid path leaves that refusal in place. No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-b497c1a2 (planner, `p5-author-name-on-the-book`; owner-delegated 2026-12-30: recommended option): AC2's `jobSpec` carries `author`, the order's author name (feature-02 D4), which `generation.start` requires from `p6-f03-17` on.
- 2026-12-30 coordinator (p0f-63-test-first-branches-merge-with-implementer.m1-gathered round 1 PASS, finding 2; recorded as a coordinator exception to rule 6): the `tests/f02-pay` line in `ebook-app/tests/PENDING` still names `p6-f02-07-per-book-payment`, a card in `done/`. On closing, this card removes its own id and also that leftover id from the line, and deletes the line if no id is left. `p0f-63-test-first-branches-merge-with-implementer.m1-gathered.f1-clean-pending-leftovers` then drops the `tests/f02-pay:p6-f02-07-per-book-payment` pair from `LEFTOVERS` in `pending-rule.sh`. No criterion changed.
- 2026-12-30 coordinator: m3 round 1 Medium 1 must land before the route wires handleProviderEvent inside a tx. Added `p6-f02-07-per-book-payment.m4-gathered` to `depends_on`.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a (planner, `p5-a22-remodule-screens` AC3, AC5, AC6; ADR 0011 and ADR 0013 accepted): modules: `src/app`, `languages` → `src/app/new`, `src/app/pay`, `src/app/api/payments`, `src/app/composition.ts`; `catalogue/f02`. depends_on: + `p6-languages-catalogue-per-feature`. Why gains the entry behind each edge. No criterion changed.
- 2026-12-31 s-Prashants-MacBook-Pro-8ed7bbeb (implementer, `p6-f02-01-order-form.m2-gathered` AC5): the list of conditionals that draw words moved out of `test/helpers/conditionals.ts` into a list each module owns: `src/modules/<m>/conditionals.known.ts`, and for `src/app` one `src/app/<route>/conditionals.known.ts` in each route folder that has one (never at `src/app`'s root). A conditional this card adds goes in the list of the module or route folder it is in, which this card already holds. `ebook-app/test/helpers/conditionals.ts` is off `modules:`, and the coordinator's 2026-12-29 line (m1 round 2 finding 3) is removed, as that AC asks. `explore.ts`, `rendered.ts` and `rendered-words.test.ts` stay: the drive, the seeded orders and the sample addresses of a new route are still edited there. No criterion changed.
