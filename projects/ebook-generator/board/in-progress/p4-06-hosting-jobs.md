---
id: p4-06-hosting-jobs
title: "ADR: where the app runs and how long jobs (writing, images, rendering) run"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: in-progress
modules: [projects/ebook-generator/adr/0002-hosting-and-jobs.md, projects/ebook-generator/adr/INDEX.md, projects/ebook-generator/prototypes/job-runner/, projects/ebook-generator/prototypes/INDEX.md]
depends_on: []
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-f266b915
claimed_at: 2026-12-29T00:03:24+0530
branch: 
created: 2026-12-23
review_round: 1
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

- [ ] AC1 — One implementable decision: hosting for the web app, the background job runner, and the render service, with the measured limits from `p4-07` it rests on.
- [ ] AC2 — Rejected alternatives with reasons and triggers; costs at 100 and 1,000 books a month, measured or UNVERIFIED with Revisit-when.
- [ ] AC3 — The core-first slice runs on it end to end (the path traced through it).
- [ ] AC4 — The runner gives `messaging.signin` its own capacity, so a sign-in retry never waits behind `messaging.send`, and retries within the code's life (10 minutes) or link's (1 hour), deleting the entry when sent or expired (ADR 0008 Decision 4; p4-18…m1 review finding 2).
- [ ] AC5 — From module-map rule 9 (`p4-01-module-map.m4-gathered` round-1 finding 5): the chosen job runner gives an enqueue inside a `db.tx` that takes effect only if it commits (or an outbox in the same tx), at most one entry per key ever, and a payload deletable while its key is kept; `billing.mandates` and the other queues in module-map.md's `jobs` row are named. Load architecture/module-map.md (rule 9, the jobs row).
- [ ] AC6 — From `p4-01-module-map.m6-gathered` round-1 finding 5: the chosen runner (or a sweep beside it) restarts a `closure.steps` step that is backing off under an already-used key within 10 minutes of the store answering again, as account-deletion.md §Accepted limitations requires; if it cannot, the map's bound is revised on the next p4-01 card.
- [ ] AC7 — From `p4-01-module-map.m7-gathered` round-1 finding 1: the runner retries a `billing.mandates` entry for at least 14 days, and never abandons an entry or deletes its payload without first running the queue's own last step (billing writes cancel-unconfirmed and alerts the owner); if the chosen runner cannot, the map's bound is revised on the next p4-01 card.
- [ ] AC8 — From `p4-01-module-map.m7-gathered` round-1 finding 2: the runner's queue entries live in the same Postgres as messaging_queued and are backed up and restored with it; if the chosen runner keeps them elsewhere, the map's restore of queued messages is redesigned on the next p4-01 card.
- [ ] AC9 — From `risk-001-provider-refund-outside-tx` round-1 finding 1: an enqueue on `billing.refunds` inside a `db.tx` takes effect only if that tx commits; each enqueue carries its own job key (the refund's provider key plus its trigger: `:decided`, `:cap:<capture event id>`, `:day:<date>`, `:sweep:<10-minute slot>`), so the capture nudge, the daily retry and the 10-minute sweep are never dropped as a duplicate key; the runner may end an entry after its own retry limit, because the `billing_refunds` row stays `owed` and the sweep re-enqueues it, and the scheduler runs billing's 10-minute sweep and daily retry; if the chosen runner cannot, the refund design in architecture/provider-calls.md is revised on the next p4-01 card.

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
| AC1 | ADR:29-61 (Decision 1 web, worker, Postgres; 2 runner; 5 rendering in the worker; 7 hosting deferred). The limits it rests on are local measurements (P1-P6, E6, E11), not `p4-07`'s: hosting is deferred by the owner's 2026-12-28 decision, and ADR:121-147 lists what `p4-07` must measure (M1-M5) | yes for the local setup; the hosting half deferred by owner decision, as the 2026-12-28/29 handoff rows direct |
| AC2 | ADR:164-176 (A1-A9, each with reason and trigger); ADR:149-162 (cost at 100 and 1,000: arithmetic, render rows from `prototypes/renderer-bench/summary.json`, host cost `UNVERIFIED` with M5); ADR:227-233 Revisit when | yes |
| AC3 | ADR:102-119 (seven steps, process per step, restart effect; time from the demo's 23/66/91 s, E6) | yes, for text-only books up to 120 pages; 300 pages with pictures `UNVERIFIED` |
| AC4 | ADR:72-77 (own `work()`, concurrency 2; retry every 15 s up to 1 h; dropped at code or link expiry; deleted when sent); README P4: 0.94 s wait with `send` saturated | yes |
| AC5 | ADR:45-48 (enqueue in the tx; `jobs_keys`; payload deleted, key kept); ADR:65-70 wrapper; README Q1 (20/20, 0/20) and Q2; queues named ADR:75-83 | yes |
| AC6 | ADR:79 (`closure.steps`: cap 540 s, so ≤ 542 s after the last try; P6 largest gap = cap + one poll); ADR:95 10-minute sweep | yes |
| AC7 | ADR:80 (`billing.mandates`: final at 14 days, `giveUp` = cancel-unconfirmed + alert before the payload goes; limit 5,000 × 540 s ≥ 31 days); ADR:65-70 (no payload deleted without `giveUp`; retention above the retry span, E4) | yes |
| AC8 | ADR:42-44 (pg-boss tables in the app's Postgres, backed up and restored with it, ADR 0006 Decision 4) | yes |
| AC9 | ADR:45-48 and README Q1 (tx enqueue); ADR:91-93 (job keys `:decided`, `:cap:`, `:day:`, `:sweep:`, and also `:close:` and `:restored:`); ADR:81 (runner may end an entry; row stays `owed`); ADR:91-92 (10-minute sweep of `owed`, `owner-fix` and `closing` rows; daily retry of `refused` and read of `pending`); README Q5 | yes, and covers everything `architecture/provider-calls.md` (master `dbd6d28`) lists for the scheduler, not only AC9's text |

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

- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed by the Phase 4 plan (`board/HANDOFF.md` §Next action), started beside the Phase 3 gate by the owner's speed-up decision of 2026-12-23.
- 2026-12-28 s-Prashants-MacBook-Pro-312bee73: owner decision "local first, outside services later" (HANDOFF §Decisions). Decide the local setup now (job runner and rendering on this Mac); hosting is recorded as deferred, to be decided when `p4-07` runs.
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: removed the deferred `p4-07`/`p4-09` from `depends_on`, per the owner's 2026-12-28 decision that the gate passes with them deferred (HANDOFF §Decisions); the deferred card is recorded as an open input, not a prerequisite.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: wrote ADR 0002 (proposed) and the job-runner prototype (`prototypes/job-runner/`, code on app branch `card/p4-06-hosting-jobs`: question `b1faea0` before the code `6ab75bf` and results `e3ae6ac`). Local decision: web, a pg-boss worker and Postgres 17 as three processes on this Mac; hosting deferred to `p4-07` with M1-M5. On the coordinator's input (risk-001 close-note fix, master `2ee21a6`), pulled master and made the scheduler and job-key tables cover everything provider-calls.md lists, not only AC9's text: `:close:<close time>` and `:restored:<done record id>` keys, `owner-fix` and `closing` rows in the 10-minute sweep, the daily `pending` read, and deletion-payments.md's daily read of open payments. OQ-H1 (worker off Vercel at `p4-07`) taken as owner-delegated 2026-12-28: recommended option.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: released to review/ (round 1). ADR 0002 proposed: local web + pg-boss worker + Postgres 17 on this Mac; hosting deferred to p4-07 (M1-M5); job-runner prototype P1-P6 pass
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: released to in-progress/. round 1 FAIL: fix Highs 1-2
