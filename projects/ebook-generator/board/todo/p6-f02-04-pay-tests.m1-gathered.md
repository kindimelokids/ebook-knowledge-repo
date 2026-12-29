---
id: p6-f02-04-pay-tests.m1-gathered
title: "Pay tests follow-ups: stale output contract, wrong counts, a row count the sweep can disturb, two loose checks"
phase: 6
agent: test-writer
reviewer: reviewer-code
status: todo
modules: [ebook-app/tests/f02-pay]
depends_on: [p6-f02-04-pay-tests.f1-refunds-out-and-alert-key]
repo: ebook-app
claimed_by:
claimed_at:
branch:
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

Source: review of `p6-f02-04-pay-tests` round 2, 2026-12-29 (Lows 7-10, verbatim below). The Mediums 3-6 of the same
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
- [ ] AC5 — Run with ADR 0010's command on `tests/f02-pay/*.test.ts`: every failure names a missing module, no import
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
