---
id: p6-f09-04-refund-sweep-and-stop
title: "An owed or refused refund is sent again until processed; one that will not clear stops once, with the owner"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/app/composition.ts, ebook-app/src/worker, ebook-app/src/modules/jobs, ebook-app/src/modules/billing]
depends_on: [p6-f09-03-refund-decided-and-issued, p6-f01-06-sign-in-screens]
milestone: C
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p6-f09-04-refund-sweep-and-stop — An owed or refused refund is sent again until processed; one that will not clear stops once, with the owner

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

However long an outage or a low balance lasts, a refund `billing` owes is sent again until the provider shows it
processed, and one that will not clear ends `stopped`, alerted once and listed for the owner, never resent and never
sent twice (provider-calls.md §The stop and the failure bound; N4). It adds the schedules ADR 0002 names: the 10-minute
sweep and the daily jobs. If it will not finish in a day, split by the drift protocol (plan Risk 6).

## Why these dependencies

`p6-f09-03-refund-decided-and-issued` (the row, the entry, the answer table's non-stop rows; `billing`).
`p6-f01-06-sign-in-screens`: this card edits `src/app/composition.ts` and `src/worker` (the worker entry registers the
schedules), and `p6-f01-06` is the card before it on both (plan Risk 9). `p6-f01-07` no longer comes first (README §Edge
list, ADR 0013): the two shared only `src/app`, and `p6-f01-07` now holds `sign-in`, `account` and `api/auth`, which this
card does not. Through `p6-f09-03` it follows `p6-f02-07` (`jobs`).

Re-moduled 2026-12-30 by `p5-a22-remodule-screens` (ADR 0011, ADR 0013): `src/app` is now `src/app/composition.ts`. Where a sentence above says `src/app`, read these entries. The entry behind each edge it keeps, as it now stands: `p6-f09-03-refund-decided-and-issued` (`billing`, `src/app/composition.ts`, `src/worker`); `p6-f01-06-sign-in-screens` (`src/app/composition.ts`, `src/worker`).

## Acceptance criteria

- [ ] AC1 — Given `p6-f09-01`'s tests for this card, when it ends, then each passes, unchanged.
- [ ] AC2 — Given `jobs.schedule` (added behind the port, cron in UTC, unless `p6-f02-07` exposed one), when the worker
  runs, then the 10-minute sweep enqueues every `owed`, `owner-fix` and `closing` row as `<provider key>:sweep:<slot>`,
  the daily job retries `refused` rows and reads `pending` ones as `:day:<date>`, and each capture enqueues the oldest
  `refused` rows as `:cap:<event id>` (provider-calls §Keys; arch KI §risk-001…f1 finding 2, §risk-001…m1 round 1 finding 4).
- [ ] AC3 — Given a row, when its step runs, then it goes `stopped`, nothing sent, the owner alerted once and the row
  listed by `payments({refundRows: 'owner'})`, if the payment is past its age mark (`created_at` + 6 months + 14 days),
  it has 3 failed refunds above the owner's floor, someone else made a part refund, or the answer is one the table
  stops at once, the 6-month 400 included (arch KI §risk-001…m1 round 1, finding 2).
- [ ] AC4 — Given an account or key fault or an answer the table does not name, then the row is `owner-fix`, alerted at
  once, resent by the sweep, and `stopped` after 7 days; a row `owed` for 24 hours alerts once; a `pending` row whose
  daily read fails stays `pending`, its payment `refund-pending` (§risk-001…m1 round 1, finding 3); the owner's close note found by step 1's
  read closes the row `closed-by-owner` with nothing sent (§Issuing step 2).
- [ ] AC5 — Given ADR 0002's table of timed duties, when the schedules are created, then their cron and slot keys read
  back from pg-boss equal its two refund rows; provider-calls.md §The stop's regression steps 1-6 pass as tests.
- [ ] AC6 — two entries for one row at once send one refund (finding 3). (Moved from `p6-f09-03` AC5 by the coordinator, 2026-12-30: `p6-f09-01-refund-tests` round 2, Medium 1; `adr/known-issues-adr.md` §ADR 0002 round 1, finding 3.)

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Determinism over cleverness, §Error handling | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-09-payments.md` §Phase table, §Billing interface, §Risks rows 6-8 | where this card sits; `jobs.schedule`; owner alerts, raised through `p6-f09-03`'s alert with its worded reasons (this card adds no words) |
| `projects/ebook-generator/architecture/provider-calls.md` §Refunds: the billing.refunds queue (Issuing), §Keys, attempts and job keys, §What each provider answer does, §The stop and the failure bound | the behaviour |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `jobs`, `billing`), §Ports the map does not decide (job runner), §Rules every module keeps (3, 4, 9) | boundaries |
| `projects/ebook-generator/adr/0002-hosting-and-jobs.md` §Decision, §Queues, capacity and the scheduler | schedules, slots, UTC |
| `projects/ebook-generator/prototypes/job-runner/README.md` (case P5) | a schedule sent once across instances |
| `projects/ebook-generator/architecture/known-issues-architecture.md` §risk-001…m1 round 2, findings 2-5; §risk-001…f1-close-note-intent round 1; §risk-001…m1 round 1, findings 2-5 | loaded by the rule (`billing`); AC2-AC4 |
| `projects/ebook-generator/adr/known-issues-adr.md` §ADR 0002 round 1, findings 3-9; §ADR 0002 fix card .f1-retention-sweep, findings 1-6 | loaded by the rule (`jobs`); add no delete path |
| `projects/ebook-generator/specs/features/known-issues-f02.md` §p5-01-plan-f02-order round 1, findings 4-7 | loaded by the rule (tagged `jobs`, `billing`, `app`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f03.md` §p5-02-plan-f03-generation round 1, findings 4-9 | loaded by the rule (tagged `app`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f09.md` §p5-05-plan-f09-payments round 1, findings 2-10; §p5-05-plan-f09-payments round 2, findings 11-15 | loaded by the rule (tagged `billing` (both), `app` (round 2)); findings 7, 12 and 15 (AC3, AC4) name this card; recorded issues, not this card's criteria |

## Out of scope

- Any owner-alert wording → `p6-f09-03` adds every reason this card raises; this card edits no `languages`.
- The owner's reissue and close → `p6-f09-05`; the admin's screen → `p5-09`'s plan. A restore's `:restored:` entries and
  the daily read of payments left open after a restore → later (account deletion). Mandates' and renewals' schedules → the plan slice.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `xhigh` (refund code). Author: `implementer`, Sonnet 5.5 at `high`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: written by `p5-05-plan-f09-payments` (plan `plans/feature-09-payments.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: `p5-05-plan-f09-payments` round 2 (PASS, finding 14): Files to load gains `known-issues-f09.md` §round 1, findings 2-10 and §round 2, findings 11-15, the sections the rule selects for this card's modules. Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-5f62ec3d (planner, `p5-generation-interface-decisions` round 1 finding 1; coordinator decision D1 of 2026-12-30, owner-delegated): the worker entry is `ebook-app/src/worker/index.ts` (map row `app`), not in `src/app`; this card registers the refund schedules there, so `ebook-app/src/worker` is added to `modules:`; §Why corrected (`p6-f09-03`, before it, holds `src/worker` too). No criterion's behaviour changed.
- 2026-12-30 coordinator (via s-Prashants-MacBook-Pro-f266b915): AC6 added, moved word for word from `p6-f09-03` AC5 ("two entries for one row at once send one refund (finding 3)"): its test, `p6-f09-04 invariant (AC2, …finding 3…)` in `tests/f09-refund/invariants.test.ts`, is named for this card and needs the sweep (`p6-f09-01-refund-tests` round 2, Medium 1). Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a (planner, `p5-a22-remodule-screens` AC3, AC5; ADR 0011 and ADR 0013 accepted): modules: `src/app` → `src/app/composition.ts`. depends_on: − `p6-f01-07-refusals-and-sign-out`, + `p6-f01-06-sign-in-screens` (README §Edge list, ADR 0013). Why gains the entry behind each edge. No criterion changed.
