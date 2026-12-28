---
id: p4-06-hosting-jobs
title: "ADR: where the app runs and how long jobs (writing, images, rendering) run"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: done
modules: [projects/ebook-generator/adr/0002-hosting-and-jobs.md, projects/ebook-generator/adr/INDEX.md, projects/ebook-generator/prototypes/job-runner/, projects/ebook-generator/prototypes/INDEX.md]
depends_on: []
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-f266b915
claimed_at: 2026-12-29T00:03:24+0530
branch: 
created: 2026-12-23
review_round: 2
review_lines: 1
---

# p4-06-hosting-jobs — ADR: where the app runs and how long jobs (writing, images, rendering) run

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

R1 and R2. A book takes minutes to write and render; serverless functions have time and memory limits. This decides the hosting, the job runner and where rendering runs, from `p4-07`'s measurements.

## Acceptance criteria

- [x] AC1 — One implementable decision: hosting for the web app, the background job runner, and the render service, with the measured limits from `p4-07` it rests on.
- [x] AC2 — Rejected alternatives with reasons and triggers; costs at 100 and 1,000 books a month, measured or UNVERIFIED with Revisit-when.
- [x] AC3 — The core-first slice runs on it end to end (the path traced through it).
- [x] AC4 — The runner gives `messaging.signin` its own capacity, so a sign-in retry never waits behind `messaging.send`, and retries within the code's life (10 minutes) or link's (1 hour), deleting the entry when sent or expired (ADR 0008 Decision 4; p4-18…m1 review finding 2). **Not met: split to `p4-06-hosting-jobs.f1-retention-sweep`** — signin entries past their retention are deleted with no last step, leaving `messaging_queued` rows (round 2 finding 1). (corrected 2026-12-29 by p0f-59: met through the split; `p4-06-hosting-jobs.f1-retention-sweep` closed with round 1 VERDICT: PASS)
- [x] AC5 — From module-map rule 9 (`p4-01-module-map.m4-gathered` round-1 finding 5): the chosen job runner gives an enqueue inside a `db.tx` that takes effect only if it commits (or an outbox in the same tx), at most one entry per key ever, and a payload deletable while its key is kept; `billing.mandates` and the other queues in module-map.md's `jobs` row are named. Load architecture/module-map.md (rule 9, the jobs row). **Not met: split to `p4-06-hosting-jobs.f1-retention-sweep`** — a payload can go without its last step through pg-boss retention (round 2 finding 1). (corrected 2026-12-29 by p0f-59: met through the split; `p4-06-hosting-jobs.f1-retention-sweep` closed with round 1 VERDICT: PASS)
- [x] AC6 — From `p4-01-module-map.m6-gathered` round-1 finding 5: the chosen runner (or a sweep beside it) restarts a `closure.steps` step that is backing off under an already-used key within 10 minutes of the store answering again, as account-deletion.md §Accepted limitations requires; if it cannot, the map's bound is revised on the next p4-01 card.
- [x] AC7 — From `p4-01-module-map.m7-gathered` round-1 finding 1: the runner retries a `billing.mandates` entry for at least 14 days, and never abandons an entry or deletes its payload without first running the queue's own last step (billing writes cancel-unconfirmed and alerts the owner); if the chosen runner cannot, the map's bound is revised on the next p4-01 card. **Not met: split to `p4-06-hosting-jobs.f1-retention-sweep`** — a waiting `billing.mandates` entry past its retention would be deleted without the last step (round 2 finding 1). (corrected 2026-12-29 by p0f-59: met through the split; `p4-06-hosting-jobs.f1-retention-sweep` closed with round 1 VERDICT: PASS)
- [x] AC8 — From `p4-01-module-map.m7-gathered` round-1 finding 2: the runner's queue entries live in the same Postgres as messaging_queued and are backed up and restored with it; if the chosen runner keeps them elsewhere, the map's restore of queued messages is redesigned on the next p4-01 card.
- [x] AC9 — From `risk-001-provider-refund-outside-tx` round-1 finding 1: an enqueue on `billing.refunds` inside a `db.tx` takes effect only if that tx commits; each enqueue carries its own job key (the refund's provider key plus its trigger: `:decided`, `:cap:<capture event id>`, `:day:<date>`, `:sweep:<10-minute slot>`), so the capture nudge, the daily retry and the 10-minute sweep are never dropped as a duplicate key; the runner may end an entry after its own retry limit, because the `billing_refunds` row stays `owed` and the sweep re-enqueues it, and the scheduler runs billing's 10-minute sweep and daily retry; if the chosen runner cannot, the refund design in architecture/provider-calls.md is revised on the next p4-01 card.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF: individual seller, core first, current usage limit |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited, KICKOFF §9 risks, the open questions this card settles |
| `projects/ebook-generator/research/pdf-rendering.md` | R1, R2 claims |

## Out of scope

- The renderer choice itself, beyond what `p4-04` measured.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist (ADR card; the map, schema and cost-model items are n/a: the map is not edited, its changes are a follow-up) and `factory/standards/definition-of-done.md` §Architecture — an ADR card on 2026-12-29, 3 items fixed: A9's change-our-mind trigger was empty; the README's restart bound (run 1's `results.json` says 22 s, computed without the supervise pass; corrected to 72 s, measured 54.6 s, and run 2 added at supervise 10 s: bound 22 s, measured 14.6 s); the README's polling note named Q3 among the 0.5 s questions.

Paths below are under `projects/ebook-generator/`. ADR = `adr/0002-hosting-and-jobs.md`; README = `prototypes/job-runner/README.md`.

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | ADR:29-62 (Decision 1 web, worker, Postgres; 2 runner; 5 rendering in the worker; 7 hosting deferred). The limits it rests on are local measurements (P1-P6, E6, E11), not `p4-07`'s: hosting is deferred by the owner's 2026-12-28 decision, and ADR:141-167 lists what `p4-07` must measure (M1-M5) | yes for the local setup; the hosting half deferred by owner decision, as the 2026-12-28/29 handoff rows direct |
| AC2 | ADR:184-199 (A1-A12, each with reason and trigger); ADR:169-182 (cost at 100 and 1,000: arithmetic, render rows from `prototypes/renderer-bench/summary.json`, host cost `UNVERIFIED` with M5); ADR:252-258 Revisit when | yes |
| AC3 | ADR:122-139 (seven steps, process per step, restart effect; time from the demo's 23/66/91 s, E6) | yes, for text-only books up to 120 pages; 300 pages with pictures `UNVERIFIED` |
| AC4 | ADR:91 and :101-103 (own `work()`, concurrency 2; retry limit 240, every 15 s, up to 1 h; dropped at code or link expiry; deleted when sent); README P4: 0.94 s wait with `send` saturated | yes |
| AC5 | ADR:45-49 (enqueue in the tx; `jobs_keys`; payload deleted on every path, key kept); ADR:66-79 (one end path via `jobs.giveup`, README Q7); README Q1 (20/20, 0/20) and Q2; queues named ADR:89-99 | yes |
| AC6 | ADR:95 (`closure.steps`: cap 540 s, so ≤ 542 s after the last try; P6 largest gap = cap + one poll); ADR:115 10-minute sweep | yes |
| AC7 | ADR:96 (`billing.mandates`: final at 14 days, `giveUp` = cancel-unconfirmed + alert before the payload goes; limit 5,000 × 540 s ≥ 31 days); ADR:66-79 (no payload deleted without `giveUp` on any path, README Q7; retention above the time between tries, E4) | yes |
| AC8 | ADR:42-44 (pg-boss tables in the app's Postgres, backed up and restored with it, ADR 0006 Decision 4) | yes |
| AC9 | ADR:45-49 and README Q1 (tx enqueue); ADR:111-113 (job keys `:decided`, `:cap:`, `:day:`, `:sweep:`, and also `:close:` and `:restored:`); ADR:97 (runner may end an entry after 20 tries; row stays `owed`); ADR:111-112 (10-minute sweep of `owed`, `owner-fix` and `closing` rows; daily retry of `refused` and read of `pending`); README Q5 | yes, and covers everything `architecture/provider-calls.md` (master `dbd6d28`) lists for the scheduler, not only AC9's text |

Numbers re-run: the prototype ran twice from a clean folder (`run1.json`, `run2.json`); every README and ADR figure was checked against those files, `prototypes/renderer-bench/summary.json` and `ebook-app/demo/README.md`. Arithmetic in ADR §Cost recomputed (3 × 0.000888 = 0.00266; 3 × 0.000199 = 0.00060; 91,000 s = 25.3 h; 5,000 × 540 s = 31.25 days).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: FAIL (reviewer-architecture, fresh, high, 2026-12-29)

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | adr/0002-hosting-and-jobs.md:78, :83 | Five queues have no retry limit: `messaging.send`, `<module>.events`, `library.remake`, `billing.renewals` and `accounts.events`. Their rows say only "backoff, cap 540 s", plus a retention of 4 or 30 days. pg-boss 12.43.0 defaults `retry_limit` to 2 (`node_modules/pg-boss/dist/plans.js` QUEUE_DEFAULTS), and E2 cites the defaults without this one. So a jobs adapter built to the ADR ends these entries after 3 tries. | Example 1: SES has a one-minute outage. A renewal notice on `messaging.send` fails 3 times within seconds, the last step publishes `Dropped`, and billing voids the debit date. ADR 0008 Decision 6 retries until 3 days have passed. Example 2: a `billing.events` `PaymentConfirmed` handler fails 3 times during a Postgres restart (the case the prototype's Q3b tests), the entry fails, and the paid order is never accepted. That breaks N4 and the map's "events at least once". |
| 2 | High | adr/0002-hosting-and-jobs.md:48, :65-70, :82 | The wrapper runs `giveUp` and deletes the payload only when a handler fails. pg-boss itself ends a job on its last try when it times out (`expireInSeconds`) or loses its heartbeat (`failJobsByTimeout` / `failJobsByHeartbeat` in plans.js set state `failed` without calling the handler). The ADR names nothing that runs the last step or deletes the payload on that path, and with `deleteAfterSeconds` 0 the row is never deleted. | `generation.attempts` allows 2 crash retries. A third worker kill or heartbeat loss during one attempt (for example a Mac sleep, see #3) leaves the job `failed` with its payload in `pgboss.job` forever. No last step runs and the owner is not told. That contradicts Decision 3 ("the payload is deleted by `jobs` when the entry ends") and the map's `jobs` row ("deletes an entry's payload once it is done or abandoned"). The same applies to any queue whose last try times out, including `messaging.*` entries that hold a contact, against messaging's "keeps no contact". |
| 3 | Medium | adr/0002-hosting-and-jobs.md:184 | "Jobs wait, and resume when it wakes" is credited to P3b. P3b only covers queued jobs while Postgres was stopped. An active job across a sleep loses its heartbeat (10 s), and the job can be retried while the original run is still going. | The Mac sleeps mid-generation. On wake, the monitor fails the job by heartbeat and a second worker slot (concurrency 2) runs the same unfinished step at the same time. That uses up one of the 2 crash retries and repeats AI or render cost. The ADR says only "a sleep itself not tested". |
| 4 | Medium | adr/0002-hosting-and-jobs.md:79, :95 | The AC6 bound (≤ 542 s) is shown for one entry (P6). But `closure.steps` runs at concurrency 1, and the sweep adds a new entry per lagging closure every 10 minutes (`<closure id>:sweep:<slot>`). Each of those entries retries for up to 31 days. | After a store outage of some hours, dozens of entries per closure become due on one worker when the store answers. A closure whose step is far down the queue restarts more than 10 minutes after the store answers, against account-deletion.md's bound. |
| 5 | Medium | adr/0002-hosting-and-jobs.md:52-53, :113 | "Resumes ≤ 22 s after a kill" assumes a new worker process starts at once, as `run.mjs` does. Decision 1's "one command" names nothing that restarts a worker that has died. | The worker crashes at night with an uncaught exception. Jobs wait until the owner restarts it, so sign-in codes expire and N2's 30 minutes pass. |
| 6 | Low | adr/0002-hosting-and-jobs.md:117-118 | The ADR says the demo "made" a 120-page book in 91 s. The demo README (app `12a8379`) records that book as "125, missed", i.e. it failed N3. A book that passes takes more fit renders. | A reader takes 91 s as a passing 120-page book. The margin to 30 minutes is large, so no NFR is at risk. |
| 7 | Low | adr/0002-hosting-and-jobs.md:154-160 | The render cost per book counts 3 runs. E14 (cited in A7) says a fit loop takes up to 5-6. | The per-book render line is understated by up to 2×. The line is `UNVERIFIED` and tiny next to N1. |
| 8 | Low | prototypes/job-runner/README.md:65-70 | Q5 ran two pg-boss instances in one process, while QUESTION.md says "two worker processes". The README says so. Q6 read back `retryLimit` 2,100 and `retryDelayMax` 600, not the ADR's `billing.mandates` values of 5,000 and 540. | The exact settings the ADR binds were never shown to be accepted. Small risk. |
| 9 | Low | adr/0002-hosting-and-jobs.md:91, :95-96 | Sweep keys get a new `jobs_keys` row per row per 10-minute slot, and keys are never deleted. | A refund that stays `owed` or `owner-fix` for 7 days adds about 1,008 key rows. The table grows without bound, which is harmless at 1,000 books a month. |

Notes: AC1-AC9 and the ADR checklist checked. One decision; alternatives A1-A9 each have a reason and a trigger; unmeasured figures are UNVERIFIED with M1-M5 and Revisit-when; no accepted ADR contradicted. Hosting deferred to p4-07 and OQ-H1 marked owner-delegated are not findings. Re-ran the prototype in a temp copy with run 2's settings (supervise 10): all six questions pass, kill → resume 14.5 s (committed 14.6 s), sign-in wait 0.94 s, Q1/Q2/Q3b/Q5 counts repeat, Q6 max gap 6 s. Run 1's settings not re-run. Git order holds: question b1faea0, code 6ab75bf, then results. Cost arithmetic recomputes; inputs match renderer-bench/summary.json. Findings 1 and 2 come from reading pg-boss 12.43.0's dist/ code, not a run. account-deletion.md read only for AC6's text.
````

**Round 1 fixes** (2026-12-29, s-Prashants-MacBook-Pro-f266b915; Highs only, Mediums and Lows 3-9 copied to `adr/known-issues-adr.md` §ADR 0002 round 1).

- **High 1 — retry limits.** Before (ADR at `bc380d9`, :78, :83): `messaging.send`, `<module>.events`, `library.remake`, `billing.renewals`, `accounts.events` had "backoff, cap 540 s" and no limit, so pg-boss's default of 2 applied: reproduced in the prototype, Q8 (run 3): a queue created without `retryLimit` reads back 2. Change: ADR §Queues now says limits are always set and the adapter refuses a queue without one (ADR:81-88), and the table (ADR:89-99) gives every queue its limit, delay, cap, retention and expiry, matched to its consumer: `messaging.send` 1,000 tries (≥ 6.25 days) with the handler ending it at ADR 0008's and the map's 3 days; every events queue, `library.remake`, `billing.renewals`, `closure.steps`, `billing.mandates` 5,000 (≥ 31 days, events at least once); `messaging.signin` 240 (1 h); `billing.refunds` 20; `generation.attempts` 2 with a last step that ends the attempt so the caller's policy runs. A12 records "no limit" as rejected. After: Q8 created seven of these queues with exactly these settings and read every value back as set (`prototypes/job-runner/run3-q7-q8.json`).
- **High 2 — last step on pg-boss's own failures.** Before (:48, :65-70, :82): only a throwing handler ran `giveUp` and deleted the payload; pg-boss's expiry and heartbeat failures (`failJobsByTimeout`, `failJobsByHeartbeat`) end a job without the handler. Change: every queue sets `deadLetter: 'jobs.giveup'`; pg-boss copies a terminally failed job there in the same statement on all three paths (`dist/plans.js` `failJobsBody`, E16); the `jobs.giveup` worker runs the source queue's `giveUp`, then deletes the original row and the copy; a failing `giveUp` keeps the copy and alerts the owner (ADR:66-79, Decision 3 at :48-49). Rejected: the round-1 handler-only wrapper (A10), a 10-minute sweep over `failed` jobs (A11). After: prototype Q7 (question `cba0abe` and code `6fb6316` committed before results `13b459d`): handler throw, expiry and killed worker each gave one copy with `sourceName`, `sourceId` and the data; the last step ran once each; 0 original rows and 0 copies left; 22.6 s from the kill to all three done.

Numbers re-run for this round: Q7 and Q8 in one run (run 3); ADR 258 lines, README 138, known-issues-adr 51, all three updated in their INDEX rows; 1,000 × 540 s = 540,000 s = 6.25 days; 5,000 × 540 s = 2,700,000 s = 31.25 days.

- Round 2: FAIL (reviewer-architecture, fresh, high, 2026-12-29)

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | adr/0002-hosting-and-jobs.md:66, :78-79, :98 (also :91-92, :207, :212) | Round-1 High 2 is only partly fixed. The fix says "Every entry ends through one path: its last step, then deletion" and "pg-boss deletes nothing on its own". Both are false. pg-boss's retention sweep deletes any job in `created` or `retry` state once `keep_until` passes (12.43.0 `dist/plans.js:4392-4396`, `deletion()`: `state < 'active' AND keep_until < now()`). Fetch does not check `keep_until`, and this path writes no dead-letter copy. I confirmed that with a probe in a scratch copy: a queue with retention 3 s and `deadLetter` `jobs.giveup` had its job deleted by the sweep, and 0 copies appeared. The ADR's guard is "retention above the time between two tries", which holds only while a worker drains the queue. The fix also gave `generation.attempts` a retention of 1 day (round 1 set none, so pg-boss's 14 days applied) and weakened the round-1 rule ("above its whole retry span"). `messaging.signin` (2 h) and `messaging.send` (4 days) are also short. | Example 1: the Mac is closed over a weekend (the ADR's own case, ":207 jobs wait, and resume when it wakes"). A third book's `generation.attempts` entry is queued behind the 2 running ones, or is in `retry`. On wake, the worker's supervise pass runs the retention sweep, and it races the fetch. The entry is deleted with no `giveUp`, so `generation` never records the attempt failed and never publishes `JobEnded`. The paid order stays accepted forever: no book, no refund, no owner alert (N4). Example 2 (no race): the worker crashes (known issue 5: nothing restarts it) while the web's pg-boss instance keeps supervising (pg-boss default `supervise: true`; the ADR does not turn it off). That instance's monitor fails the active attempt into `retry`. One day later its sweep deletes the attempt with no last step. After 2 h it deletes `messaging.signin` entries, leaving their `messaging_queued` rows. After 4 days it deletes `messaging.send` entries, and no `Dropped(key)` is ever published. |
| 2 | Low | adr/0002-hosting-and-jobs.md:85-87 | "The earlier, shorter backoff steps only add to this" has the sign wrong. The first four retry delays are 60-120, 120-240, 240-480 and 480-540 s (`failJobsBody` backoff in `plans.js`, then capped by `LEAST(retry_delay_max, …)`). So 1,000 retries take at least 538,740 s = 6.24 days, not ≥ 6.25, and 5,000 take at least 31.24 days. | A reader relying on "≥ 6.25 days" is off by about 0.01 day. Nothing depends on it: the 3-day and 14-day marks are enforced by the handlers, with a wide margin. |

Round-1 fixes: High 1 (retry limits): fixed — every queue the map names has a limit, delay, cap, retention and expiry at ADR:89-99; the adapter refuses a queue without a limit (:81-82); limits leave consumers' end points to the handlers (ADR 0008's 3 days, AC7's 14 days, AC6's ≤ 542 s, AC9's 20 tries with the sweep). High 2 (expiry and heartbeat paths): fixed for those two paths — failJobsByTimeout and failJobsByHeartbeat go through failJobsBody, whose dlq_jobs copies every terminally failed job; dead-letter policy stays `standard`. Finding 1 is the path still open.

Notes: Scope: commit 6299a63, README §Q7-Q8, run3-q7-q8.json, known-issues-adr.md, both INDEX rows (ADR 258 lines). Q7-Q8 git order holds (cba0abe, 6fb6316, 13b459d). Re-ran q7.mjs (supervise 10): Q8 all as set, default limit 2; Q7 1 copy, 1 last step, 0 rows left on each path, kill to last step 22.0 s (committed 22.6 s). Finding 1 verified by code and probe; the web process supervising is pg-boss's default, not stated in the ADR. Findings 3-9 not re-raised; finding 1 makes known issues 3 and 5 worse. Probe: scratchpad/jr.X2dh/job-runner/retention-probe.mjs.
````


## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed by the Phase 4 plan (`board/HANDOFF.md` §Next action), started beside the Phase 3 gate by the owner's speed-up decision of 2026-12-23.
- 2026-12-28 s-Prashants-MacBook-Pro-312bee73: owner decision "local first, outside services later" (HANDOFF §Decisions). Decide the local setup now (job runner and rendering on this Mac); hosting is recorded as deferred, to be decided when `p4-07` runs.
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: removed the deferred `p4-07`/`p4-09` from `depends_on`, per the owner's 2026-12-28 decision that the gate passes with them deferred (HANDOFF §Decisions); the deferred card is recorded as an open input, not a prerequisite.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: wrote ADR 0002 (proposed) and the job-runner prototype (`prototypes/job-runner/`, code on app branch `card/p4-06-hosting-jobs`: question `b1faea0` before the code `6ab75bf` and results `e3ae6ac`). Local decision: web, a pg-boss worker and Postgres 17 as three processes on this Mac; hosting deferred to `p4-07` with M1-M5. On the coordinator's input (risk-001 close-note fix, master `2ee21a6`), pulled master and made the scheduler and job-key tables cover everything provider-calls.md lists, not only AC9's text: `:close:<close time>` and `:restored:<done record id>` keys, `owner-fix` and `closing` rows in the 10-minute sweep, the daily `pending` read, and deletion-payments.md's daily read of open payments. OQ-H1 (worker off Vercel at `p4-07`) taken as owner-delegated 2026-12-28: recommended option.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: released to review/ (round 1). ADR 0002 proposed: local web + pg-boss worker + Postgres 17 on this Mac; hosting deferred to p4-07 (M1-M5); job-runner prototype P1-P6 pass
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: released to in-progress/. round 1 FAIL: fix Highs 1-2
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: round 1 FAIL recorded; Highs 1-2 fixed (retry limit on every queue; dead letter `jobs.giveup` runs the last step on every last-try path, prototype Q7-Q8 added and passed); findings 3-9 to `adr/known-issues-adr.md`.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: released to review/ (round 2). round 1 Highs 1-2 fixed (retry limits on every queue; jobs.giveup dead letter on every last-try path, prototype Q7-Q8); findings 3-9 to known-issues-adr

## Review — round 2 outcome: SPLIT

VERDICT: FAIL (round 2). The surviving finding(s) were moved to their own
cards with fresh review loops. This card's remaining scope passed and is
closed — it is **not** parked.

| Surviving finding | Fix card |
|---|---|
| retention-sweep | `p4-06-hosting-jobs.f1-retention-sweep` |

See standards/review-loop.md#the-split.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: round 2 FAIL; split into 1 fix card(s). Remaining scope closed, not parked.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: round 2 FAIL (1 High, 1 Low). High 1 split to `p4-06-hosting-jobs.f1-retention-sweep` (filled in; start from app branch `card/p4-06-hosting-jobs` commit `78216dc`, which holds the reviewer's retention probe as the reproduction); Low 2 to `adr/known-issues-adr.md` §ADR 0002. AC4, AC5, AC7 unticked with the fix card's id; the rest ticked. Closed as split.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: released to done/. Split: round 2 outcome SPLIT -> p4-06-hosting-jobs.f1-retention-sweep
- 2026-12-29 p0f-59: ticked AC4, AC5, AC7 with a dated note; the split fix card `p4-06-hosting-jobs.f1-retention-sweep` passed round 1, and the pre-flight table already said yes. Review section untouched.
