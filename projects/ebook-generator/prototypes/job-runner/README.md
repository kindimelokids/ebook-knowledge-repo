# Prototype: job runner — pg-boss 12 on a local Postgres 17, on this Mac

> Card `p4-06-hosting-jobs`. **Every number below was measured on this machine** on 2026-12-29 (local time; the
> files' timestamps are UTC, 2026-12-28 18:40 to 18:50 for runs 1 and 2, 21:30 for run 3, 21:55 for run 4): Intel Core i7-8850H 2.6 GHz, 12 threads, 16 GB, macOS 15.7.9,
> Node 24.14.0, Postgres 17.12 (the `embedded-postgres` npm package), pg-boss 12.43.0 (`machine.json`). Nothing ran
> on Vercel or any server, and nothing needed a key or an account. It informs ADR 0002; it decides nothing.

## INDEX
1. [Answers](#answers) — read first: nine questions, nine passes, and the restart bound
2. [What each question did](#what-each-question-did) — the trial, the numbers, what it does not show
3. [Settings](#settings) — fixed before the run; the one changed between runs, and why
4. [Not tested](#not-tested) — before relying on a number
5. [Re-run it](#re-run-it) — commands, and what repeats
6. [Question and stop rule](#question-and-stop-rule) — committed before the results

## Answers

| # | Question (QUESTION.md) | Run 1 | Run 2 | Pass? |
|---|---|---|---|---|
| Q1 | An enqueue inside our own `pg` transaction takes effect only if it commits | 20 committed → 20 jobs, each worked; 20 rolled back → 0 | same | yes, both |
| Q2 | One entry per key, ever; payload deletable, key kept | 2nd enqueue of a completed, deleted key: no job; key row kept; another trigger's key enqueued | same | yes, both |
| Q3a | Worker killed with `SIGKILL` mid-job | resumed by a new process **54.6 s** after the kill, done at 62.6 s | resumed **14.6 s** after, done at 22.6 s | yes, both |
| Q3b | Postgres stopped and started with 10 jobs queued | 10 before, 10 after, 10 worked | same | yes, both |
| Q4 | `messaging.signin` never waits behind `messaging.send` | 5 sign-in jobs, each started **0.94 s** after enqueue, with `send`'s 2 workers busy and 6 queued | 0.93 s | yes, both |
| Q5 | Scheduler with two instances: once per occurrence | 12 jobs, 12 distinct 5-second slots in 62 s, at most 0.56 s late | 12 / 12, 0.52 s | yes, both |
| Q6 | Backoff capped; long retention accepted | gaps 2, 4, 6, 4, 6, 6, 6, 4 s at cap 4 s (max 6 ≤ 8 allowed); 30 days' retention read back | gaps 4, 4, 6, 6, 6, 4, 6, 6 s | yes, both |
| Q7 | `deadLetter` catches every last-try end: (a) handler throws, (b) `expireInSeconds` passed, (c) worker killed, heartbeat lapsed | run 3: one copy each in `jobs.giveup` with `sourceName`, `sourceId` and the data; last step ran once each; 0 original rows and 0 copies left; (c) 22.6 s from kill to all three done | — | yes |
| Q8 | Default retry limit; ADR 0002's exact settings | run 3: no `retryLimit` set → 2; seven queues created with ADR 0002's settings read back as set | — | yes |
| Q9 | No job ends without its last step, pg-boss's retention deletion included (card `.f1-retention-sweep`) | run 4: (a) `created` job deleted by retention → last step once (guard); (b) killed worker's `retry` job → last step once, 76.2 s after the kill; (c) web-built instance (`supervise: false`) → job kept; (d) 10-year retention read back, job kept; (e) control without guard → lost (0 rows, 0 copies, 0 last steps); (f) normal paths → 0 false losses | — | yes |

**The restart bound.** A job whose worker dies is retried after its heartbeat lapses, at the next monitor pass, by the
next poll. pg-boss runs the monitor inside its supervise pass, so passes are `max(monitorIntervalSeconds,
superviseIntervalSeconds)` apart (`node_modules/pg-boss/dist/boss.js`, the `#monitor` pass: "A pass needs both
timers, so passes are as far apart as the longer of the two"). Bound = heartbeat + that + polling:

| Run | heartbeat | monitor | supervise | polling | Bound | Measured kill → resume |
|---|---|---|---|---|---|---|
| 1 | 10 s | 10 s | 60 s (default) | 2 s | 10 + 60 + 2 = **72 s** | **54.6 s** |
| 2 | 10 s | 10 s | 10 s | 2 s | 10 + 10 + 2 = **22 s** | **14.6 s** |

Run 1's `results.json` states a bound of 22 s: computed from the monitor interval alone, before the supervise pass was
found. Its measurement stands; the bound above is the corrected one.

## What each question did

`run.mjs` starts Postgres in an empty folder, creates the tables below, and runs Q1 to Q6 in order, one pg-boss
instance unless said otherwise.

- **Q1.** 40 trials: `begin`; insert an app row; `boss.send('q1', …, { db })` with `db.executeSql` bound to the same
  `pg` client; `commit` for even trials, `rollback` for odd. Then a worker drains `q1`. Jobs after the trials: 20; the
  worked ones are exactly the even trials. This is pg-boss's documented `db` option (https://pgboss.io/api/adapters:
  "If the transaction rolls back, the job rolls back with it").
- **Q2.** `enqueueKeyed` (`common.mjs`) inserts the key into `jobs_keys` with `on conflict do nothing` in the caller's
  transaction and sends the job only if the key was new. Key `rf-pay_1-1:decided` enqueued, worked, its job row deleted
  (`boss.deleteJob`: 0 rows left), then enqueued again: `null`, no job; the key row is still there. A second trigger's
  key (`…:sweep:<slot>`) for the same refund is enqueued. pg-boss's own `singletonKey` was not used: it holds a key only
  while a job is queued or active (https://pgboss.io/api/queues), not "ever".
- **Q3a.** `worker.mjs` runs as its own process: one job of three steps (`write`, `images`, `render`, 4 s each); each
  finished step is a row, and a step with a row is skipped. Killed with `SIGKILL` 1 s into step 2; a new process
  started at once. Step runs: `write` 1, `images` 2 (it was running at the kill), `render` 1. So a finished step never
  runs again, and **an unfinished one runs again from its start**: each step must be safe to repeat.
- **Q3b.** 10 jobs queued, no worker; pg-boss and the pool stopped, Postgres stopped and started on the same folder;
  10 still queued, then all 10 worked.
- **Q4.** `messaging.send`: one `work()` with `localConcurrency` 2, each job 15 s, 8 jobs queued. `messaging.signin`: its
  own `work()`, `localConcurrency` 1. 3 s later (send's 2 workers busy, 6 queued) 5 sign-in jobs, 2 s apart; each
  handler records `now − enqueue time`. pg-boss: "Each call to work() adds another worker", each polling on its own
  (https://pgboss.io/api/workers). All five waits are 0.93-0.94 s, under the 2 s polling interval.
- **Q5.** Two pg-boss instances (two pools, one process) both with scheduling on; one schedule `*/5 * * * * *`,
  precision `second`, watched 62 s. 12 jobs, one per slot, none twice: "Two instances therefore can't send the same
  occurrence" (https://pgboss.io/api/scheduling). Late = creation time − slot start.
- **Q6.** Queue `q6`: `retryLimit` 8, `retryBackoff`, `retryDelay` 1, `retryDelayMax` 4; the handler always throws.
  9 attempts, then `failed`; the largest gap 6 s, so cap plus one 2 s poll. A queue `billing.mandates` created with
  `retentionSeconds` 2,592,000 (30 days), `retryLimit` 2,100, `retryDelayMax` 600 reads back all three. pg-boss's own
  types (`dist/types.d.ts`, `retentionSeconds`): retention is "counted from when it may start and again at each retry".
- **Q7** (run 3, `q7.mjs`, added after round 1 of the card's review). Queues `q7a`, `q7b`, `q7c` with `retryLimit` 0
  and `deadLetter` `jobs.giveup`: `q7a`'s handler throws; `q7b` has `expireInSeconds` 2 and a handler that sleeps 30 s;
  `q7c` has `heartbeatSeconds` 10 and its worker (`q7-worker.mjs`, own process) is killed with `SIGKILL` while the
  job runs. A `jobs.giveup` worker (`includeMetadata`) runs the source queue's last step, deletes the original row
  (`deleteJob(sourceName, sourceId)`), then the copy. pg-boss fails expiry and heartbeat jobs without calling the
  handler, in the same statement that dead-letters a handler's failure (`dist/plans.js`, `failJobsBody`).
- **Q8** (run 3). A queue created with no options reads back `retryLimit` 2 and `retentionSeconds` 1,209,600. Seven
  queues (`messaging.signin`, `messaging.send`, `billing.events`, `closure.steps`, `billing.mandates`,
  `billing.refunds`, `generation.attempts`) created with ADR 0002's retry limit, delay, backoff, cap, retention,
  expiry, heartbeat, `deleteAfterSeconds` and dead letter read back every value as set.
- **Q9** (run 4, `q9.mjs`). One supervising instance with the round-2 probe's intervals (supervise 2 s, monitor 2 s,
  maintenance 1 s). (e) first, with no guard: queue retention 3 s, one `created` job, 15 s. Then the guard: a table
  `jobs_lost` and a `BEFORE DELETE` row trigger on `pgboss.job` for rows `created` or `retry`; a sweep every 1 s runs
  the source queue's last step for each `jobs_lost` row whose id is gone from `pgboss.job`. (a) as (e). (b) retry
  delay 60 s, heartbeat 10 s, retention 3 s; the worker (`q9-worker.mjs`, own process, `supervise: false`) is killed;
  the monitor moves the job to `retry`, the sweep deletes it once `keep_until` (moved by the retry delay) passes.
  (d) retention 315,360,000 s. (f) a job failing once then completing, then deleted by `deleteJob`; a job failing
  into the dead letter. (c) last: the supervising instance stopped, an instance built as the web's (`supervise:
  false`) sends a `created` job on a 3 s-retention queue and waits 15 s. Q9b's bound was amended from 40 to 100 s
  before any code (`dd16799`): a retry moves `keep_until` with `start_after`.

## Settings

| Setting | Value | Default | Why |
|---|---|---|---|
| `heartbeatSeconds` (queue `q3`) | 10 | off | the smallest pg-boss accepts (≥ 10); the worker beats every 5 s |
| `monitorIntervalSeconds` | 10 | 60 | expired or heartbeat-lapsed jobs found sooner |
| `superviseIntervalSeconds` | run 1: 60, run 2: 10 | 60 | see [the restart bound](#answers) |
| `pollingIntervalSeconds` | 2 (Q1, Q2, Q3b: 0.5, to drain faster) | 2 | — |
| `cronMonitorIntervalSeconds` | 1 (Q5 only) | 30 | so a 5-second schedule can be watched in a minute; a 10-minute sweep at the default is up to 30 s late |

Run 1 to run 2 changed only `superviseIntervalSeconds` (app commit `4a95bb9`, which kept run 1's results).

## Not tested

- **Vercel, Supabase or any host** (`p4-07`): Supabase's transaction pooler drops `listen`/`notify` between
  transactions (ADR 0006 E5), so the worker there needs session mode or a direct connection; not run here.
- **A Mac restart.** Q3b stops and starts Postgres on the same folder; a reboot does the same to the files, but was not
  run. **A Postgres crash** (as opposed to a clean stop) was not run.
- **Real steps**: AI calls, images, renders. The steps here sleep. Q3a shows a step's code runs again after a kill;
  whether each real step is safe to repeat is the step's own design (provider keys, new blob keys: ADR 0001, 0006).
- **A step that blocks Node's event loop** longer than the heartbeat (10 s) would be retried while still running: the
  heartbeat is sent from the same loop. Not provoked here.
- **Load:** one job at a time per queue except Q4; no measure of Postgres load from polling many queues.
- **14 days of retries, and 10-minute sweeps**, were not waited out: Q6 shows the cap and the settings' acceptance, Q5
  the scheduler on a 5-second schedule.

## Re-run it

The code is in `../ebook-app`, branch `card/p4-06-hosting-jobs` (Q9: `card/p4-06-hosting-jobs.f1-retention-sweep`), folder `prototypes/job-runner`. It downloads
Postgres 17 binaries through npm; nothing is installed system-wide. About 4 minutes.

```sh
d="$(mktemp -d)" && cp -R prototypes/job-runner "$d" && cd "$d/job-runner"
npm ci --cache "$d/npm-cache"
node run.mjs "$d/data" "$d/results"                    # run 1's settings
rm -rf "$d/data" && JR_SUPERVISE=10 node run.mjs "$d/data" "$d/results2"   # run 2's
rm -rf "$d/data" && JR_SUPERVISE=10 node q7.mjs "$d/data" "$d/q7.json"      # run 3: Q7, Q8, about 1 minute
rm -rf "$d/data" && node q9.mjs "$d/data" "$d/q9.json"                       # run 4: Q9, about 3 minutes
```

Pass or fail, the counts in Q1, Q2, Q3b and Q5 repeat; the times in Q3a, Q4 and Q6 vary with polling and timing.

## Question and stop rule

`QUESTION.md`, app commit `b1faea0`, before any code or result: the six questions (Q7-Q8 and Q9 in its addenda), their pass marks, and the rule (one
session; each question once at its trial counts; a failure recorded, not tuned away; a changed setting keeps the first
run's result beside the second). Code committed in `6ab75bf` before the first run; results in `e3ae6ac`. Q7-Q8: question `cba0abe`, code `6fb6316`, results `13b459d`. Q9: question `3fe4321`, amended `dd16799`, code `83b889b`, results `5a717c8` (branch `card/p4-06-hosting-jobs.f1-retention-sweep`).

## Files beside this one

| File | Holds |
|---|---|
| `run1.json`, `run2.json` | every number above, per question, with the settings and versions |
| `run3-q7-q8.json` | Q7 and Q8 (run 3, supervise 10), with versions and settings |
| `run4-q9.json` | Q9 (run 4), with versions, the supervising instance's intervals and every last step recorded |
| `machine.json` | CPU, memory, macOS, every version, the date |
