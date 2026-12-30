---
id: p6-f02-04-pay-tests.m1-gathered
title: "Pay tests follow-ups: stale output contract, wrong counts, a row count the sweep can disturb, two loose checks"
phase: 6
agent: test-writer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/tests/f02-pay]
depends_on: [p6-f02-04-pay-tests.f1-refunds-out-and-alert-key]
milestone: side
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-99bafb33
claimed_at: 2026-12-30T15:13:01+0530
branch: card/p6-f02-04-pay-tests.m1-gathered
created: 2026-12-29
---

# p6-f02-04-pay-tests.m1-gathered — Pay tests follow-ups

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Source: review of `p6-f02-04-pay-tests` round 2, 2026-12-29 (Lows 7-10, verbatim below), and of `p6-f02-04-pay-tests.f1-refunds-out-and-alert-key` round 1, 2026-12-29 (findings 2 and 3, AC5-AC6). The Mediums 3-6 of the same
review are fixed in `p6-f02-04-pay-tests.f1-refunds-out-and-alert-key`, which this card follows (it edits the same files).
Finding 8 is in the parent card's Pre-flight AC table: the parent is closed, so fix the count in the fix card's table or
in `tests/f02-pay/VERIFY.md`, and state which.

## Acceptance criteria

- [ ] AC1 — Low 7, as the reviewer wrote it:
  > | 7 | Low | tests/f02-pay/VERIFY.md:82-93, :124 | §Output contract is stale. It still lists `createBilling({now, jobs, catalog, provider})` and `webhook(..., {eventId})`, while §Settled interfaces and support.ts use the map's `messaging`/`config` and `amount`/`currency`. :124 says the event payload is "not in the map", but the map's `billing` row states `PaymentConfirmed {paymentId, ref}`. | An implementer who reads §Output contract builds the old signatures and has to find the right ones in support.ts. |
- [ ] AC2 — Low 8, as the reviewer wrote it:
  > | 8 | Low | card p6-f02-04-pay-tests.md:108 (Pre-flight AC table) | The per-file test counts are round 1's numbers. | The table says "about 24", "(8)" and "(8)". The files have 28 (billing-pay), 18 (jobs) and 11 (orders-pay). A reader checking AC1 coverage is given the wrong totals. |
- [ ] AC3 — Low 9, as the reviewer wrote it:
  > | 9 | Low | tests/f02-pay/jobs.test.ts:201-204, :217-222, :239-242 | These tests count every row of `jobs_keys`. The map's `jobs.lost` schedule enqueues keys `jobs:lost:<slot>` every 10 minutes. | If a slot key is written while one of these counts is being taken (around a :x0 boundary), P1, P2 or the payload test fails on a correct `jobs`. Rare. |
- [ ] AC4 — Low 10, as the reviewer wrote it:
  > | 10 | Low | tests/f02-pay/billing-events.test.ts:83; billing-pay.test.ts:340-345 | Two checks are looser than the map. The enqueue-fault test accepts a thrown error ("an error is an answer too"), but the map says `handleProviderEvent` "never throws". The alert test doesn't check `lang` `'en'` or the params `providerPaymentId` and `rowState`. | A `handleProviderEvent` that throws on an enqueue failure, or an alert without `providerPaymentId` or `rowState`, passes. |
- [ ] AC5 — `p6-f02-04-pay-tests.f1-refunds-out-and-alert-key` round 1 finding 2 (Medium), as the reviewer wrote it:
  > | 2 | Medium | tests/f02-pay/billing-pay.test.ts:336-338; VERIFY.md:80 | The alert key must contain billing's own `paymentId`. This card's AC2 says "that payment's own id (the provider payment id the alert carries)". KI §p6-f02-map-sync round 2 finding 1 makes p6-f09-03 the card that defines "a key for a held capture". The check at :344-346, that the keys differ, is all the HANDOFF decision ("one key per payment and reason") needs. | Scratch run: the key `alert:<providerPaymentId>:capture-mismatch` is unique per payment and meets the decision, yet it fails "the key … does not hold this payment's id pay_…". If p6-f09-03 builds the key from the provider payment id, as AC2's wording suggests, this test fails on a billing that keeps the decision. 09-03 must then bend its key or edit a suite it does not hold. |
- [ ] AC6 — `p6-f02-04-pay-tests.f1-refunds-out-and-alert-key` round 1 finding 3 (Low), as the reviewer wrote it:
  > | 3 | Low | tests/f02-pay/jobs.test.ts:156-181 | Medium 5 is closed for "no worker", but nothing proves that the cron actually sends an occurrence. AC5 allowed triggering the worker by hand, so this is not against the card. | Mutant: pg-boss built with `schedule: false`. The schedule row is still written, the worker sweeps any entry it is given, and all 19 jobs tests pass (6 of 6 under the name filter). In the running app no `jobs.lost` occurrence is ever sent, so a waiting entry that retention deletes never gets its `giveUp`. |
- [ ] AC7 — Run with ADR 0010's command on `tests/f02-pay/*.test.ts`: every failure names a missing module, no import
  error; `tsc --noEmit` on the suite is clean.

## Files to load

| Path | Why |
|---|---|
| `ebook-app/tests/f02-pay/` (VERIFY.md, jobs.test.ts, billing-events.test.ts, billing-pay.test.ts) | the lines |
| `projects/ebook-generator/architecture/module-map.md` rows `billing`, `jobs` | `PaymentConfirmed {paymentId, ref}`, "never throws", the `jobs.lost` schedule |

## Out of scope

- Anything else in the suite. Making it pass.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`.
- Round 1: pending
- Round 2: pending — fresh

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: written from `p6-f02-04-pay-tests` round 2 Lows 7-10. Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb: AC5 and AC6 added from `p6-f02-04-pay-tests.f1-refunds-out-and-alert-key` round 1 findings 2 and 3 (verbatim).
- 2026-12-30 coordinator: after `p6-f02-18`, `orders` refuses a form with a blank author. When this suite is turned back on, its form builders (`tests/f02-quote/support.ts` `formOf`, `tests/f02-pay/orders-pay.test.ts` `form`) must fill `author`.
- 2026-12-30 s-Prashants-MacBook-Pro-99bafb33: claimed.
