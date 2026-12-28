---
id: 0002
title: Run the app, a pg-boss worker and Postgres as three local processes on this Mac; defer hosting to p4-07
status: accepted
date: 2026-12-29
deciders: s-Prashants-MacBook-Pro-f266b915 (author), amit (accepts or rejects at the Phase 4 gate)
modules: [jobs, render, db]   # module-map.md rank 0 and 4; constrains every module that defines a queue
supersedes:
---

# ADR-0002 — Run the app, a pg-boss worker and Postgres as three local processes on this Mac; defer hosting to p4-07

## INDEX
1. [Decision](#decision) — read this alone if you only need the outcome
2. [Queues, capacity and the scheduler](#queues-capacity-and-the-scheduler) — when building `jobs` or any queue (AC4-AC9)
3. [The core-first slice, traced](#the-core-first-slice-traced) — where each step runs, and what a restart does (AC3)
4. [Hosting: deferred](#hosting-deferred) — what `p4-07` must measure, and what keeps the move cheap
5. [Cost at 100 and 1,000 books a month](#cost-at-100-and-1000-books-a-month) — measured or `UNVERIFIED` (AC2)
6. [Alternatives rejected](#alternatives-rejected) — each with what would change our mind
7. [Consequences](#consequences) — what this costs us, and what later cards may no longer do
8. [Context](#context) — the forces
9. [Evidence](#evidence) — every measurement and source
10. [Revisit when](#revisit-when)

Who chose what: the owner chose **local first, outside services later**, and that the Phase 4 gate passes with `p4-07`
deferred (2026-12-28, `board/HANDOFF.md` §Decisions). SPEC C1 locks Next.js on Vercel for production. **Every other
choice is the author's**, pending the gate. `E<n>`: an [Evidence](#evidence) row; `P<n>`: a job-runner prototype question.

## Decision

One decision, in two halves: **where the app and its long jobs run**. Now: on this Mac. Hosting: deferred, with the
choices below made so that the move is cheap.

1. **Three local processes, one command.** (a) **web**: the Next.js app (`next dev` while building, `next start` for an
   end-to-end run) on `localhost`; it serves pages and routes and **never runs a long job in a request**: it enqueues,
   through a pg-boss instance built with `supervise: false` and `schedule: false` that never calls `work()`.
   (b) **worker**: one Node process, its own entry file, that starts the job runner (**the only process that runs
   pg-boss's supervision**: monitor, retention, maintenance), registers every queue's handler, runs the scheduler,
   and does every long job: writing (`writer` → `ai-text`), images (`images`), rendering
   (`render`), and every queue in module-map.md's `jobs` row. (c) **Postgres 17**, local, one database for the app's
   tables and the runner's. Files go to `blob-store`'s local-folder adapter in a git-ignored folder. Every outside
   service is the local stand-in HANDOFF's 2026-12-28 row names (DeepSeek or any provider by setting; placeholder
   pictures; Razorpay test mode or a fake; email and texts to a local log).
2. **The job runner is pg-boss 12** (MIT), inside `jobs/adapters/pg-boss/`, behind the `jobs` port; no pg-boss type
   leaves the adapter (module-map rule 3). Its tables live in the app's Postgres (schema `pgboss`), so every queue entry
   is a row in the same database as `messaging_queued` and is backed up and restored with it (AC8; ADR 0006 Decision 4).
3. **Enqueue joins the caller's transaction.** `jobs.enqueue` inside a `db.tx` writes its key row and its job with the
   tx's own connection: both commit or neither (P1: 20 of 20 committed trials enqueued, 20 of 20 rolled back left none).
   **One entry per key, ever**: a `jobs_keys` table owned by `jobs` holds every key; an enqueue whose key is there does
   nothing (P2). The payload (pg-boss's job row) is deleted by `jobs` when the entry ends, on every path, after its
   last step ([Queues](#queues-capacity-and-the-scheduler), P7); the key row is never deleted.
4. **A job survives a restart.** Every queue entry and every delayed enqueue (`runAt`) is a row, so stopping and
   starting Postgres loses nothing (P3b: 10 of 10). `jobs.step(name, fn)` records each finished step in `jobs_steps`
   (owned by `jobs`); a retried job skips them. A worker killed mid-job loses its heartbeat; settings `heartbeatSeconds`
   10, `monitorIntervalSeconds` 10, `superviseIntervalSeconds` 10, polling 2 s bound the resume at 22 s (P3a: **14.6 s**
   measured, finished steps run once, the unfinished one again). So **every step must be safe to repeat** (provider
   keys, ADR 0001; never-overwritten blob keys, ADR 0006), and CPU-heavy work (a render) runs in a child process so the
   heartbeat, sent from the worker's event loop, never stalls.
5. **Rendering runs in the worker**, as a step of the job that needs it, calling the engine `p4-13` picks as a child
   process through the `render` port. No render runs in the web process or inside a `db.tx` (module-map rule 9).
6. **Postgres on this Mac comes from the `embedded-postgres` npm package** (real Postgres 17 binaries, no system install,
   no daemon), started by the same command; any Postgres 17 reached by `DATABASE_URL` works in its place.
7. **Hosting is deferred** (owner, 2026-12-28) to `p4-07`, which must take the measurements in
   [Hosting: deferred](#hosting-deferred) before launch. Until a new ADR settles it, no card may depend on a host.

## Queues, capacity and the scheduler

**Every entry ends through its last step, on every path.** pg-boss 12.43.0 removes or ends a job in these ways
(`dist/plans.js`, E16, E17); each has its answer:

| Path | pg-boss code | What runs the last step |
|---|---|---|
| Last try fails: handler throws, `expireInSeconds` passes, heartbeat lapses (a killed or sleeping worker) | `failJobsById`, `failJobsByTimeout`, `failJobsByHeartbeat`, all via `failJobsBody` | the dead letter: the job is copied to `jobs.giveup` in the same statement (P7: one copy each, last step once) |
| Waiting (`created`, `retry`) past `keep_until` | `deletion()`, the retention sweep of the supervising instance; writes no dead-letter copy (P9e) | none needed in practice: every queue's retention is 10 years (P9d) and only the worker supervises (P9c). If it fires anyway: the guard below (P9a, P9b) |
| Completed or failed past `deleteAfterSeconds` | `deletion()` | never fires: `deleteAfterSeconds` 0 on every queue |
| Delete of a waiting job by an API call: `deleteJob`, `deleteQueuedJobs`, `deleteAllJobs`, `deleteQueue`; `cancel` (no delete) | called by our code only | the adapter calls none of them on a waiting entry; if anything does, the guard |
| A retry: the active row is deleted and re-inserted | `failJobsBody` | not an end: an active row is not copied, and a re-inserted id is skipped (P9f) |

- **The dead letter.** Every queue but one sets `deadLetter: 'jobs.giveup'`, a queue owned by `jobs` (standard
  policy, so no copy is ever refused). Its worker reads each copy's `sourceName`, `sourceId` and payload, runs the
  source queue's **last step** (`giveUp`, given at `defineQueue`), and only once that succeeds deletes the original row
  and the copy. If `giveUp` throws, the copy is retried (its row below) and the owner is alerted at its first failure.
- **The guard.** `jobs`' migration adds a table `jobs_lost` and a `BEFORE DELETE` row trigger on `pgboss.job` that,
  for a row deleted while `created` or `retry`, copies its id, queue and payload there. A `jobs` sweep (every 10
  minutes, table below) runs the source queue's `giveUp` for each `jobs_lost` row whose id is no longer in
  `pgboss.job`, then deletes the row; a failing `giveUp` keeps it and alerts the owner. P9 (sweep every 1 s): a waiting
  job deleted by retention had its last step run once; a `retry` job of a killed worker too, 76.2 s after the kill
  (its 60 s retry delay moves `keep_until`); normal retries, completions and the dead letter made 0 `jobs_lost` rows.
- **Retention never ends an entry**: 10 years (315,360,000 s; pg-boss sets no maximum) on every queue. Entries end by
  their handlers' age marks (an expired code, `messaging`'s 3 days, the 14-day mandate mark), their retry limit (then
  the dead letter) or their caller's deadline (`generation`'s `endAt`, map A4). A handler that declares its entry final
  runs `giveUp` itself and completes; on any success `jobs` deletes the job row and keeps the key.

**Retry limits are always set.** pg-boss's default is 2 (P8: a queue created without one reads back 2; E2), which
would end an event or a send within minutes. The adapter refuses a `defineQueue` without a limit. Every queue below
also sets `heartbeatSeconds` 10, `deleteAfterSeconds` 0, and `deadLetter` `jobs.giveup` (except that queue itself). P8
created seven of them (`messaging.signin`, `messaging.send`, `billing.events`, `closure.steps`, `billing.mandates`,
`billing.refunds`, `generation.attempts`) with these settings, at the shorter retentions an earlier draft gave, and read every value
back as set; P9d read back the 10-year retention. Where a limit has a time
meaning: at the 540 s cap, 1,000 tries ≥ 1,000 × 540 s = 6.25 days and 5,000 ≥ 31.25 days (the earlier, shorter
backoff steps only add to this).

| Queue (owner) | Work | Retry: limit, delay, cap | Retention, expiry | Last step (`giveUp`) | Needs |
|---|---|---|---|---|---|
| `messaging.signin` | 2, its own | 240, every 15 s, no backoff | 10 years, 60 s | handler: the code (10 min) or link (1 h) expired: `messaging` drops the entry and its `messaging_queued` row | AC4; ADR 0008 Decision 4 |
| `messaging.send` | 2 | 1,000, 60 s backoff, 540 s (≥ 6.25 days) | 10 years, 300 s | handler: 3 days from the first try with no delivery: `Dropped(key)`; the runner's limit comes later | ADR 0008 Decision 6, map `Dropped` (3 days) |
| `billing.events`, `generation.events`, `messaging.events`, `accounts.events` | 2 each | 5,000, 60 s backoff, 540 s (≥ 31 days) | 10 years, 900 s | an owner alert naming the event's key and the ids it carried (events hold ids, never a contact) | map: events at least once; N4 |
| `library.remake`, `billing.renewals` | 2 each | 5,000, 60 s backoff, 540 s | 10 years, 900 s | the owning module's alert to the owner | the owning feature |
| `closure.steps` | 1 | 5,000, 60 s backoff, 540 s | 10 years, 900 s | an owner alert; the 10-minute sweep below re-enqueues a lagging closure anyway. A step backing off under its used key is tried again ≤ 540 s + one 2 s poll after its last try (P6: largest gap = cap + 2 s), so within 10 minutes of the store answering | AC6 |
| `billing.mandates` | 1 | 5,000, 60 s backoff, 540 s | 10 years, 900 s | handler: 14 days from the first try: billing writes `cancel-unconfirmed` and alerts the owner | AC7 |
| `billing.refunds` | 2 | 20, 60 s backoff, 540 s | 10 years, 900 s | none needed: the `billing_refunds` row stays `owed` and the sweep re-enqueues it under a new key (provider-calls.md) | AC9 |
| `generation.attempts` | 2 (two books at once) | 2 (crash retries only; attempts are the caller's policy, map A4), no delay | 10 years, 3,600 s | `generation` records the attempt failed and publishes `JobEnded`, so the caller retries or refunds (N4) | AC3; N4 |
| `jobs.giveup` | 1 | 5,000, 60 s backoff, 540 s | 10 years, 900 s | none: a copy whose last step never succeeds stays, listed for the owner | Decision 3 |

**Capacity.** Each queue has its own pg-boss `work()` with its own concurrency; no queue shares workers with another
(P4: with `messaging.send`'s 2 workers busy and 6 queued, 5 sign-in jobs each started **0.94 s** after enqueue).
`defineQueue` gains `giveUp`, a retry limit and a capacity option (a follow-up for the map).

**Every timed duty** in the proposed designs and architecture docs, and how it runs. Schedules are pg-boss's (stored in Postgres,
cron in UTC, one send per occurrence however many workers run, P5); each scheduled job enqueues through
`jobs.enqueue` with a key naming its slot, so a repeat is a no-op. pg-boss checks schedules every 30 s (E5).

| Duty | Source | How | Job keys |
|---|---|---|---|
| Refund sweep: `owed`, `owner-fix` and `closing` rows (the last to finish an owner's close); the 24-hour `owed` alert and the 7-day `owner-fix` stop are its checks | provider-calls.md §Keys, §The stop | schedule `*/10 * * * *` | `<provider key>:sweep:<10-minute slot>` |
| Daily refund jobs: retry `refused` rows; read `pending` rows | provider-calls.md §Keys | schedule `0 0 * * *` (UTC date) | `<provider key>:day:<date>` |
| Refund decided; payment-in nudge (oldest `refused` rows on any capture); owner's close note; restore step | provider-calls.md §Keys | enqueue in the deciding `db.tx`, in `handleProviderEvent`'s, in `resolveRefund`'s, in the restore replay's | `:decided`, `:cap:<capture event id>`, `:close:<close time>`, `:restored:<done record id>` |
| Daily read of payments left open after a restore (`created`, `failed`, `authorized`, `refund-pending`) | deletion-payments.md §After a restore | the daily schedule above | `billing`'s, by payment id and date |
| `closure.steps` sweep: rows whose steps lag their state | account-deletion.md C6 | schedule `*/10 * * * *` | `<closure id>:sweep:<slot>` |
| `jobs_lost` sweep: last step for each waiting entry deleted outside `jobs` | this ADR, §Queues | schedule `*/10 * * * *` | `jobs:lost:<slot>` |
| Erasure-record sweep: every row with `recordDue` (`closure/erasures/`, `library/erasures/`) | ADR 0006 restore rule 2; account-deletion.md | schedule `*/10 * * * *` | per row and slot |
| Late notice and end of an attempt; a renewal's notice and debit dates; a sign-in retry | map A4; f09; ADR 0008 | delayed enqueue (`runAt`), a row like any other | the caller's |

The restore runbook's "job runner paused" (ADR 0006 rule 3) is: stop the worker process. A sweep that runs late after
an outage catches up at its next slot; nothing depends on a missed slot running.

## The core-first slice, traced

Owner's slice: order, pay, download the PDF, in English and Hindi (map §Core-first slice). Each step, the process it
runs in, and what a restart at that step does.

| # | Step | Process | A restart here |
|---|---|---|---|
| 1 | Order form, topic check, quote (`orders`, `content-policy`, `catalog`) | web | nothing is lost: the web keeps no state |
| 2 | Pay (`billing.pay`) against the fake or Razorpay test mode. The fake posts its event to the app's own route; Razorpay test mode's webhook cannot reach `localhost` without a tunnel (`UNVERIFIED`; ADR 0001's adapter, not this ADR) | web | the payment is the provider's; its event is redelivered or read by `recheck` |
| 3 | `billing.handleProviderEvent`: one `db.tx` records the capture and enqueues `PaymentConfirmed` on `billing.events` | web | the event is in the tx or not at all (P1) |
| 4 | `orders` handler: one `db.tx` claims, accepts, calls `generation.start` (enqueues `generation.attempts`; `runAt` rows for `lateAt` and `endAt`) | worker | redelivery does nothing (map: transition-only handlers); timers are rows (P3b) |
| 5 | The attempt: steps per chapter (`writer` → `ai-text`), `images` (placeholders), fit renders (`render`, engine as child process), `validator`, then `library.addVersion` (own short `db.tx`; files to `blob-store`) | worker | resumes ≤ 22 s after a kill; finished steps skipped (P3a) |
| 6 | `JobSucceeded` → `orders` → `notifications.notify` → `messaging.send` (local log) | worker | keyed sends, so a redelivery sends nothing twice (map) |
| 7 | Download: `library.download` checks the database, then `blob-store.signedUrl` → the local adapter's route streams the file | web | the file is on disk; the link is checked again |

**Time.** The demo (same Mac, DeepSeek, no pictures) made 24, 60 and 120-page books in **23, 66 and 91 s**, one Chrome
run per fit render (E6); a restart adds at most 22 s (P3a). Within N2's 30 minutes for those sizes. A 300-page book
with pictures is not measured (`UNVERIFIED`; `p4-08`, and `p4-09` when it runs).

## Hosting: deferred

**What `p4-07` must measure before launch** (the decision then follows; research rows 1-3, R1, R2):

| # | Measure | Settles |
|---|---|---|
| M1 | Run the job-runner prototype (`prototypes/job-runner/`) from each candidate worker host against a Supabase project in Mumbai, through session mode (ADR 0006 E5: the transaction pooler drops `listen`/`notify`): P1-P9 pass, kill-to-resume time | whether the runner holds off this Mac |
| M2 | P1 from a Vercel function through the transaction pooler: an enqueue inside the function's tx | whether web enqueues work on Vercel |
| M3 | `p4-13`'s engine on the 200-page book, in a function at 2 GB and 4 GB and on the worker host: time, memory, cold start, file size; 20 cold calls | where rendering runs (R2) |
| M4 | The longest single step of a 300-page illustrated book against 300 s (Hobby and Pro default, E7) | whether steps can run as functions |
| M5 | Monthly cost of each shape at 100 and 1,000 books; Postgres load from polling every queue on Micro compute | the cost lines left `UNVERIFIED` below |

Candidate shapes for the worker: **H1** a Vercel Daemon (beta; Hobby quotas stop it, E8, and Hobby is non-commercial,
E9); **H2** a container host near Mumbai; **H3** no long-lived worker: functions fed by a schedule drain pg-boss, each
step within the function limit (E7, E10). H2 runs part of the app off Vercel: **OQ-H1** (for the owner at `p4-07`):
"Does SPEC C1 allow the worker, not the web app, on a second host?" Recommended: yes, C1 read as the web app.
*owner-delegated 2026-12-28: recommended option*, weighed against no (H1 or H3 only, so a beta or a step limit decides).

**Choices that keep the move cheap** (binding on Phase 5 and 6 cards):
1. The queue lives in Postgres, so it moves with the database (ADR 0006); no second store to migrate.
2. The worker is one process with one entry file, configured only by environment (`DATABASE_URL`, adapters, keys).
3. **No step may run longer than 300 s** (E7), so H3 stays open; a step that might is split.
4. No state crosses steps in memory or on local disk: step results are rows or `blob-store` files.
5. The web process never runs a long job; it only enqueues.
6. Engines are called only through `render`, as a child process; the host must provide the binary.
7. The scheduler is pg-boss's, in the database: no OS cron, no Vercel cron for app duties.
8. Times and schedule slots in UTC.

## Cost at 100 and 1,000 books a month

Local now: no cash cost beyond the owner's Mac (its power not measured, `UNVERIFIED`). Capacity: 1,000 books of 120
pages at the demo's 91 s each = 91,000 s ≈ 25.3 h of worker time a month, under an hour a day (E6; pictures and longer
books `UNVERIFIED`). Hosted, `UNVERIFIED` until M5; rendering priced from laptop seconds at research's Mumbai function
rate, $0.3264 an hour at 4 GB and 2 vCPUs (E11), for the 200-page bench book, times 3 runs (the demo's 2 fit renders and
a contents render, E6):

| Line | Per book | 100 books | 1,000 books | Status |
|---|---|---|---|---|
| Render, Chrome: 9.79 s × 3 | 3 × $0.000888 = $0.00266 | $0.27 | $2.66 | `UNVERIFIED` (laptop seconds) |
| Render, Typst: 4.38 CPU s ÷ 2 vCPU × 3 | 3 × $0.000199 = $0.00060 | $0.06 | $0.60 | `UNVERIFIED` (laptop seconds) |
| Database and queue | in ADR 0006's $25 a month | — | — | ADR 0006's; queue rows' share `UNVERIFIED` |
| Worker host (H1, H2 or H3) | — | not priced | not priced | `UNVERIFIED`: M5 |

## Alternatives rejected

| Alternative | Why rejected | What would change our mind |
|---|---|---|
| A1 Graphile Worker (Postgres, MIT) | A crashed worker's jobs "remain locked for up to 4 hours" without the paid Pro edition (E12): a sign-in code (10 min) or N2's 30 minutes would pass. Its `job_key` replaces or dedupes only while a job exists (E13), so it needs `jobs_keys` too | Its free edition recovers a crashed worker's jobs in minutes, or pg-boss fails a P1-P9 property in Phase 6 |
| A2 BullMQ on Redis (Redis is on this Mac) | Entries outside Postgres: no enqueue inside a `db.tx` (AC5) without an outbox and a relay, and not backed up or restored with `messaging_queued` (AC8); a second store to host later | Volume beyond what one Postgres queue carries, measured; not at 1,000 books a month |
| A3 Jobs inside the web process, in memory (the demo's way) | A restart loses every job: the demo keeps jobs in a `Map` and answers "The server may have been restarted" (E6); `next dev` reloads restart it often | Never, for paid work |
| A4 Vercel Workflows or Queues now | Needs a Vercel account (owner: later); entries outside our Postgres (AC8) and no enqueue inside our tx (AC5); a Node run fails at 25,000 events (E10) | M1 fails on every host and Vercel offers an enqueue that commits with our tx |
| A5 Our own queue table with `SKIP LOCKED` | Heartbeats, backoff caps, schedules sent once across instances and retention would be ours to write and test; pg-boss passed all nine (P1-P9) | pg-boss's frequent releases break the adapter; the port makes the swap one module |
| A6 A hosted job service (Inngest, Trigger.dev) | An account and a key before end to end runs locally (owner: later); entries outside our Postgres (AC8) | The owner wants no worker to run at all, and M1 rules out H2 |
| A7 Render inside a web request | A fit loop takes up to 6 renders (E14), 6 × 9.79 s with Chrome on the bench book (E11); a restart mid-request loses the order's progress | Never for orders; a live page count in the editor (F7) is a later card's call |
| A8 Rendering as its own local service (Gotenberg in Docker) | A second process and an HTTP hop for nothing locally; Docker's daemon was not running on this Mac (`docker info`, 2026-12-29) | M3 shows the engine cannot run on the worker host |
| A9 Decide hosting now | No measurement exists (R1, R2 are `narrowed`, research/INDEX.md); the owner deferred `p4-07` | `p4-07`'s measurements exist (M1-M5) |
| A10 The round-1 wrapper only: the handler runs `giveUp` on its last failure | pg-boss ends a job by expiry or lost heartbeat without calling the handler (E16), so a killed or sleeping worker's last try would leave the payload in `pgboss.job` and no last step (round 1, finding 2) | — (superseded by the dead letter, P7) |
| A11 A `jobs` sweep every 10 minutes over each queue's `failed` jobs | Works on every path, but reads pg-boss's job states directly and adds up to 10 minutes before a last step; the dead letter copy is written in the same statement that fails the job (E16) and was picked up within 22.6 s of a kill (P7) | pg-boss drops or changes `deadLetter`; the adapter can switch without touching any module |
| A13 Long retention alone, no guard | A waiting entry would still be deleted with no last step once its retention passed (P9e at 3 s); 10 years makes that remote, not impossible, and any API delete of a waiting row stays uncovered | pg-boss writes a dead-letter copy, or calls a hook, when its retention deletes a waiting job |
| A14 Turn pg-boss's supervision off everywhere and run deletion ourselves | `supervise: false` also stops the monitor, which fails expired and heartbeat-lost jobs into the dead letter (P7); 12.43.0's `MaintenanceOptions` has no switch for deletion alone (E17) | pg-boss adds such a switch |
| A15 A `jobs` sweep that pushes `keep_until` forward on waiting jobs | Writes pg-boss's own table while its maintenance runs, a race we would own; the guard only reads pg-boss's deletes | pg-boss offers a supported way to exempt a queue from retention |
| A12 No retry limit: handlers alone decide when an entry is final | A job that kills its worker every time (a poison payload) would retry forever, and the expiry and heartbeat paths end at the limit whatever the handler says; pg-boss's default limit, 2, applies when none is set (P8) | — |

## Consequences

**Accepted costs**
- Every step must be safe to repeat: a kill reruns the unfinished one (P3a).
- One more dependency in the core (pg-boss), on a fast release cadence (12.43.0 on 2026-12-17, E3).
- Postgres is polled by every queue's worker (every 2 s by default); its load is unmeasured (M5).
- Nothing runs while this Mac sleeps or the worker is down; waiting entries stay (10-year retention, P9d; no other
  process supervises, P9c) and run when it is back. An entry active across a sleep is known issue 3 (`known-issues-adr.md`).

**Constraints this imposes**
- No long job in a web request; no render or provider call inside a `db.tx` (rule 9 stands).
- A step never exceeds 300 s; CPU-heavy work runs in a child process (heartbeat).
- Every queue sets its retry limit (the adapter refuses one without), `deadLetter` `jobs.giveup`, retention 10 years and
  `deleteAfterSeconds` 0; only the worker's pg-boss instance supervises; `giveUp` runs before any payload of an
  unfinished entry goes, on every path. The `jobs_lost` trigger is re-checked (P9) at every pg-boss upgrade.

**Follow-ups**
- Map: `defineQueue` gains `giveUp`, a retry limit and a capacity option; `jobs` owns `jobs_keys`, `jobs_steps`,
  `jobs_lost`, its trigger and the queue `jobs.giveup` (next p4-01 card).
- `p4-07`: M1-M5 and OQ-H1, before launch (deferred card).
- ADR 0001's adapter: how a Razorpay test-mode webhook reaches this Mac (not yet carded).

## Context

- **R1, R2** (research/INDEX.md, `narrowed`): a function stops at 300 s, or 800 s on Pro (E7); work after the response
  shares that limit (E10). Long jobs must be split or run outside a function.
- **N2** 30 minutes to files; **N4** nothing left hanging within 24 hours: a lost job is a broken promise.
- **Module map**: `jobs` must give an enqueue that commits with its `db.tx`, one entry per key ever, payloads deletable
  with keys kept (rule 9, `jobs` row); provider-calls.md, account-deletion.md and ADR 0006 need 10-minute sweeps.
- **Local first** (owner, 2026-12-28): end to end on this Mac before any account. No ADR is accepted yet; ADRs 0001,
  0006, 0007 and 0008 are proposed, and none is contradicted: ADR 0006's case (b), a Postgres-backed queue whose worker
  needs session mode, is the one taken here.

## Evidence

| # | Claim | Source / measurement | Date |
|---|---|---|---|
| P1-P6 | Transactional enqueue; one key ever; resume after `SIGKILL` (54.6 s at supervise 60, 14.6 s at 10); survives a Postgres restart; sign-in capacity 0.94 s; schedule once per slot with two instances; backoff cap | `prototypes/job-runner/README.md`, `run1.json`, `run2.json`; code on app branch `card/p4-06-hosting-jobs` | 2026-12-29 |
| P7-P8 | Dead letter on all three last-try paths (handler throws, expiry, killed worker): one copy each, last step once, 0 rows left; 22.6 s kill → last step. Default retry limit 2; the ADR's settings read back as set | `prototypes/job-runner/README.md` §Q7-Q8, `run3-q7-q8.json`; app branch `card/p4-06-hosting-jobs` (question `cba0abe`, code `6fb6316`, results `13b459d`) | 2026-12-29 |
| P9 | No job ends without its last step: retention deletion of a `created` job and of a killed worker's `retry` job each ran the last step once (guard); a web-built instance (`supervise: false`) deleted nothing; 10-year retention read back and kept the job; the no-guard control lost it; normal paths made no false loss | `prototypes/job-runner/README.md` §Q9, `run4-q9.json`; app branch `card/p4-06-hosting-jobs.f1-retention-sweep` (question `3fe4321`, amended `dd16799`, code `83b889b`, results `5a717c8`) | 2026-12-29 |
| E1 | `send()`'s `db` option; "If the transaction rolls back, the job rolls back with it" | https://pgboss.io/api/adapters | 2026-12-29 |
| E2 | `retryLimit` default 2; `expireInSeconds` default 15 min; `heartbeatSeconds`; `retentionSeconds` default 14 days; `deleteAfterSeconds` default 7 days | https://pgboss.io/api/jobs | 2026-12-29 |
| E3 | pg-boss 12.43.0, modified 2026-12-17; Node ≥ 22.12, Postgres ≥ 13 | `npm view pg-boss`; https://pgboss.io/ | 2026-12-29 |
| E4 | Retention "counted from when it may start and again at each retry"; the monitor runs in the supervise pass | pg-boss 12.43.0 `dist/types.d.ts`, `dist/boss.js` | 2026-12-29 |
| E5 | Schedules checked every 30 s; two instances never send one occurrence twice | https://pgboss.io/api/scheduling | 2026-12-29 |
| E6 | Demo: 24/60/120 pages in 23/66/91 s on this Mac, DeepSeek, 2 or 3 Chrome runs a book; jobs in a `Map` | `ebook-app/demo/README.md` §Proof books, §How the page count is met (app `12a8379`); `demo/src/server.js` | 2026-12-28 |
| E7 | Function limit 300 s default; 800 s max on Pro | `pdf-rendering` C1.1 (`CONFIRMED`) | 2026-12-20 |
| E8 | Vercel Daemons: beta; Hobby quotas stop them | `pdf-rendering` C9.5 (`PARTIAL`, safe form) | 2026-12-20 |
| E9 | Hobby is for "personal or non-commercial use" | `pdf-rendering` C1.7 (`CONFIRMED`) | 2026-12-20 |
| E10 | Work after the response shares the limit; Workflows: steps keep the limit, a Node run fails at 25,000 events | `pdf-rendering` C9.1, C9.2 (`CONFIRMED`) | 2026-12-20 |
| E11 | Render on this Mac, 200 pages: Chrome 9.79 s, Typst 0.96 s (4.38 CPU s), Chrome tree 1,773 MB; $0.3264/h rate | `prototypes/renderer-bench/README.md`, `summary.json` | 2026-12-25 |
| E12 | Graphile Worker: a crashed worker's jobs "remain locked for up to 4 hours"; Pro adds heartbeats | https://worker.graphile.org/docs/pro/recovery | 2026-12-29 |
| E13 | Graphile `job_key`: replace (default), `preserve_run_at`, `unsafe_dedupe` against an existing job | https://worker.graphile.org/docs/sql-add-job | 2026-12-29 |
| E14 | Fit loop: at most 5 renders at ±15% writer bias, 6 at +25%; a render 1.40-2.28 s with Chrome | `prototypes/page-fit/README.md` §Answers | 2026-12-25 |
| E16 | Expiry and heartbeat failures use the same statement as a handler's failure; a job failed for the last time is re-inserted `failed` and copied to its `deadLetter`; "When a job fails after all its retries, pg-boss copies its payload into the queue named here" | pg-boss 12.43.0 `dist/plans.js` (`failJobsByTimeout`, `failJobsByHeartbeat`, `failJobsBody`); https://pgboss.io/api/queues | 2026-12-29 |

| E17 | `deletion()`: deletes jobs `state < 'active' AND keep_until < now()`, and completed ones past `deletion_seconds` when above 0; `retentionSeconds` has a minimum (1) and no maximum; `supervise` is one switch for monitor and maintenance | pg-boss 12.43.0 `dist/plans.js` (`deletion`), `dist/attorney.js`, `dist/types.d.ts` (`MaintenanceOptions`) | 2026-12-29 |

## Revisit when

- `p4-07` runs (before launch): a new ADR decides hosting from M1-M5; this one's local half stays.
- On any host, kill-to-resume exceeds 60 s, or a sign-in job waits over 5 s behind other queues.
- A book on this Mac waits more than N2's 30 minutes from acceptance to files.
- pg-boss changes `send`'s `db` option, scheduling or heartbeats (a major release), or fails P1-P9 when re-run.
- Postgres load from polling shows on Micro compute (M5), or volume passes 1,000 books a month.
