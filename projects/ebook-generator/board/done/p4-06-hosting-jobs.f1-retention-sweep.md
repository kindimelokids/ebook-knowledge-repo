---
id: p4-06-hosting-jobs.f1-retention-sweep
title: "Fix surviving finding — retention-sweep: no job may end without its last step, pg-boss's retention deletion included"
phase: 4
agent: architect
status: done
modules: [projects/ebook-generator/adr/0002-hosting-and-jobs.md, projects/ebook-generator/adr/INDEX.md, projects/ebook-generator/prototypes/job-runner/, projects/ebook-generator/prototypes/INDEX.md]
depends_on: []
repo: knowledge-repo
severity: High
parent: p4-06-hosting-jobs
depth: 1
source: review of p4-06-hosting-jobs round 2, 2026-12-29
created: 2026-12-29
claimed_by: s-Prashants-MacBook-Pro-f266b915
claimed_at: 2026-12-29T03:22:26+0530
branch: 
review_round: 1
review_lines: 1
---

# p4-06-hosting-jobs.f1-retention-sweep — fix surviving finding: retention-sweep

## INDEX
1. [The finding, verbatim](#the-finding-verbatim) — the contract
2. [Reproduction](#reproduction)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## The finding, verbatim

From `p4-06-hosting-jobs`'s round-2 verdict (reviewer-architecture, high, 2026-12-29), on `adr/0002-hosting-and-jobs.md`
at commit `6299a63`; line numbers are that version's. Unedited:

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | adr/0002-hosting-and-jobs.md:66, :78-79, :98 (also :91-92, :207, :212) | Round-1 High 2 is only partly fixed. The fix says "Every entry ends through one path: its last step, then deletion" and "pg-boss deletes nothing on its own". Both are false. pg-boss's retention sweep deletes any job in `created` or `retry` state once `keep_until` passes (12.43.0 `dist/plans.js:4392-4396`, `deletion()`: `state < 'active' AND keep_until < now()`). Fetch does not check `keep_until`, and this path writes no dead-letter copy. I confirmed that with a probe in a scratch copy: a queue with retention 3 s and `deadLetter` `jobs.giveup` had its job deleted by the sweep, and 0 copies appeared. The ADR's guard is "retention above the time between two tries", which holds only while a worker drains the queue. The fix also gave `generation.attempts` a retention of 1 day (round 1 set none, so pg-boss's 14 days applied) and weakened the round-1 rule ("above its whole retry span"). `messaging.signin` (2 h) and `messaging.send` (4 days) are also short. | Example 1: the Mac is closed over a weekend (the ADR's own case, ":207 jobs wait, and resume when it wakes"). A third book's `generation.attempts` entry is queued behind the 2 running ones, or is in `retry`. On wake, the worker's supervise pass runs the retention sweep, and it races the fetch. The entry is deleted with no `giveUp`, so `generation` never records the attempt failed and never publishes `JobEnded`. The paid order stays accepted forever: no book, no refund, no owner alert (N4). Example 2 (no race): the worker crashes (known issue 5: nothing restarts it) while the web's pg-boss instance keeps supervising (pg-boss default `supervise: true`; the ADR does not turn it off). That instance's monitor fails the active attempt into `retry`. One day later its sweep deletes the attempt with no last step. After 2 h it deletes `messaging.signin` entries, leaving their `messaging_queued` rows. After 4 days it deletes `messaging.send` entries, and no `Dropped(key)` is ever published. |

## Reproduction

The reviewer's probe, kept on the app branch `card/p4-06-hosting-jobs` at commit `78216dc` as
`prototypes/job-runner/retention-probe.mjs` (needs that folder's `node_modules`: `npm ci` first):

```sh
cd ../ebook-app && git fetch origin && git worktree add <path> origin/card/p4-06-hosting-jobs   # or worktree.sh
cd <path>/prototypes/job-runner && npm ci --cache "$(mktemp -d)"
d="$(mktemp -d)" && node retention-probe.mjs "$d/data"
```

It creates queue `r` with `retentionSeconds` 3 and `deadLetter` `jobs.giveup`, sends one job, runs no worker, and
lists both queues' jobs at 0 s and 15 s.

Observed 2026-12-29 (author's re-run, `results/retention-probe-2026-12-29.txt` at `78216dc`):
`t0 [{"name":"r","state":"created"}]`, then `t15 []`: the job was deleted by pg-boss's retention sweep and no copy
reached `jobs.giveup`, so no last step could run. The code path: pg-boss 12.43.0 `dist/plans.js` `deletion()`
(`state < 'active' AND keep_until < now()`), which writes no dead-letter copy.

## Acceptance criteria

- [x] AC1 — Given the reproduction's case (a job waiting in `created`, no worker draining, past its queue's
      retention) under ADR 0002's revised design and settings, the entry either still exists or its queue's last
      step (`giveUp`) has run exactly once before its payload went: shown by a prototype run, never 0 rows with 0
      last steps. The same for a job waiting in `retry` after its worker died.
- [x] AC2 — The **class**: every way pg-boss 12.43.0 removes or ends a job is listed from its source (at least:
      handler failure, expiry, lost heartbeat, retention deletion of `created`/`retry` jobs, deletion of completed
      jobs, `deleteJob`, cancel, queue deletion), each with what runs the last step on it or why none is needed.
      ADR 0002's "every entry ends through one path" and "pg-boss deletes nothing on its own" are true for every
      path after the fix, or reworded to what is true.
- [x] AC3 — A prototype question is committed before its code and its results (git order checkable, as `cba0abe`,
      `6fb6316`, `13b459d` were), covering: (a) the reproduction's `created` case; (b) a `retry` job whose worker
      was killed; (c) the worker down while a second pg-boss instance with supervision on (the web's, pg-boss's
      default `supervise: true`) keeps running the monitor and the retention sweep. Each passes only if no entry
      vanishes without its last step. The reviewer's probe as committed (`78216dc`) is the regression check: it
      shows the loss without the fix.
- [x] AC4 — ADR 0002's queue table states each queue's retention under the rule the fix chooses, `generation.attempts`
      (round 1 gave 1 day, against pg-boss's 14-day default), `messaging.signin` (2 h) and `messaging.send` (4
      days) included, and the ADR states which processes run pg-boss supervision and maintenance (the web, the
      worker, or one of them).
- [x] AC5 — The ADR's statements the finding names (round-2 lines :66, :78-79, :98, :91-92, :207, :212) are true
      after the fix; the card records whether the fix changes known issues 3 (Mac sleep) and 5 (no worker
      restart) of `adr/known-issues-adr.md` §ADR 0002 round 1, which the finding says it worsens. Fixing those is
      not required.
- [x] AC6 — ADR 0002 stays ≤ 300 lines with its INDEX exact; `adr/INDEX.md` and `prototypes/INDEX.md` line counts
      match; the prototype README gains the new question's section and files row.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/agents/reviewer-architecture.md` | the checklist (ADR card, and its prototype part) |
| `projects/ebook-generator/adr/0002-hosting-and-jobs.md` | the defect: §Queues, capacity and the scheduler; §Consequences |
| `projects/ebook-generator/board/done/p4-06-hosting-jobs.md` | the parent's round-1 and round-2 verdicts and fix record |
| `projects/ebook-generator/prototypes/job-runner/README.md` | Q1-Q8, settings, how to re-run |
| `projects/ebook-generator/adr/known-issues-adr.md` §ADR 0002 round 1 | known issues 3 and 5 (AC5), and round 2's finding 2 |
| `projects/ebook-generator/architecture/module-map.md` | the `jobs` row (payload deleted once done or abandoned) and rule 9 |
| app branch `card/p4-06-hosting-jobs`, commit `78216dc`, `prototypes/job-runner/` | start here: branch this card's `card/p4-06-hosting-jobs.f1-retention-sweep` from `78216dc` (code, `node_modules` via `npm ci`, the probe, `q7.mjs` as the model for a new question); pg-boss 12.43.0 `node_modules/pg-boss/dist/plans.js` for AC2 |

## Out of scope

- The parent card's other scope — it passed and is closed.
- Round 1 findings 3-9 and round 2 finding 2 (Low): in `adr/known-issues-adr.md`, not this card's.
- Hosting (`p4-07`, deferred).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist (two kinds: ADR card and prototype card) and `factory/standards/definition-of-done.md` §Architecture — an ADR card on 2026-12-29, 3 items fixed: A13's and A15's change-our-mind triggers were "—"; ADR §Queues said P8 read back "exactly these settings", untrue once retention changed (now: at an earlier draft's retentions, with P9d for the 10-year one); Q9b's pass bound (40 s) could not hold with a 60 s retry delay, amended before any code (app `dd16799`).

Paths below are under `projects/ebook-generator/`. ADR = `adr/0002-hosting-and-jobs.md` (283 lines); README = `prototypes/job-runner/README.md`; app = branch `card/p4-06-hosting-jobs.f1-retention-sweep`.

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | ADR:83-88 (the guard), ADR:89-92 (10-year retention); README Q9a: `created` job deleted by retention, last step once, `jobs_lost` empty; Q9b: killed worker's `retry` job, last step once at 76.2 s; Q9d: with the ADR's retention the job is kept; `run4-q9.json` | yes |
| AC2 | ADR:68-78 (every pg-boss path, from 12.43.0 `dist/plans.js`: the three last-try failures, retention, `deleteAfterSeconds`, API deletes and cancel, delete-and-reinsert on retry, each with its answer); ADR:79-92 rewords "one path" and "pg-boss deletes nothing on its own" to what P7 and P9 show; E17 at ADR:275 | yes |
| AC3 | App: question `3fe4321`, amendment `dd16799` (before code), code `83b889b`, results `5a717c8`; Q9a (created), Q9b (killed worker's retry), Q9c (worker down, web-built instance `supervise: false` keeps the job; with pg-boss's default supervision Q9a shows the guard catching the sweep); Q9e: the control without the guard repeats the round-2 probe's loss (0 rows, 0 copies, 0 last steps), the regression check, as `retention-probe.mjs` at `78216dc` | yes |
| AC4 | ADR:105-113 (every queue's retention 10 years, `generation.attempts`, `messaging.signin`, `messaging.send` included, under the rule at ADR:89-92); ADR:34-40 (only the worker's pg-boss instance supervises; the web's is built `supervise: false`, `schedule: false`, no `work()`); ADR:231-233 constraint | yes |
| AC5 | Round-2 lines :66, :78-79, :98 → ADR:68-92 and the table; :91-92 → ADR:105-106; :207 → ADR:225-226; :212 → ADR:231-233. Known issue 3 (Mac sleep): unchanged by this fix, an active job across a sleep still loses its heartbeat; ADR:226 now points to it. Known issue 5 (no worker restart): a dead worker no longer loses waiting entries, since no other process supervises (Q9c) and retention is 10 years (Q9d); it is back to a delay only, not fixed | yes |
| AC6 | ADR 283 lines, INDEX sections unchanged; `adr/INDEX.md` row 283; `prototypes/INDEX.md` row 151; README §Q9 in Answers, What each question did, Re-run, Question and stop rule, Files | yes |

Numbers re-run: Q9 ran once (run 4, all six cases pass); every Q9 figure in the ADR and README checked against `run4-q9.json` (76.2 s; 315,360,000 = 10 × 365 × 86,400); line counts recounted after the last edit.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: PASS (reviewer-architecture, fresh, high, 2026-12-29; graded neither round of the parent)

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | adr/0002-hosting-and-jobs.md:76, :85-87, :93 | The guard treats any delete of a `created`/`retry` row whose id is then missing as a loss. But the ADR's own success path, "on any success `jobs` deletes the job row", is not required to be limited to the active attempt. In pg-boss 12.43.0, `deleteJob(name, id)` applies that limit (`attemptFence`: `state = 'active'` and the same `retry_count`) only if the caller passes a `JobAttempt` or the handler's `db` (`manager.js` `#handlerAttempts`). A plain `deleteJob(name, id)` deletes whatever state the row is in (`plans.js` `deleteJobsById`). Before this fix, such a delete of a `retry` row did no harm; now it reads as a loss. P9f tests only a delete after completion. | Known issue 3 case: the Mac sleeps while a `generation.attempts` job is running. On wake the monitor moves it to `retry` (same id, as P9b shows). The original run then finishes and succeeds, and `jobs` deletes the row with a plain delete. The trigger copies it to `jobs_lost`, the id is gone, and the sweep runs `giveUp`: the attempt is recorded failed and `JobEnded` published for a book that was made. The caller then retries (paying for the AI calls again) or refunds a delivered book. Medium because it needs known issue 3's timing plus an implementation choice the Phase 6 plan can still pin down. |
| 2 | Medium | adr/0002-hosting-and-jobs.md:75, :238 | (a) The API row says "if anything does, the guard", which is false for some paths. `deleteAllJobs()` with no name runs `TRUNCATE` on the base job table (`manager.js` `deleteAllJobs`, `plans.truncateTable`). `deleteQueue`/`deleteAllJobs(name)` on a `partition: true` queue run `DROP TABLE`/`TRUNCATE`. Neither fires a row trigger, and the ADR does not forbid `partition: true`. `cancel` deletes nothing, so the guard never sees it. (b) Some paths that end or remove a waiting job are missing from the table: `redrive` (deletes `state < 'active'` rows and re-inserts them under new ids, `plans.js` `redriveWhere`), `complete(..., {includeQueued})`, and `fail()` on a waiting job (`selectJobsToFailById`: `state < 'completed'`). If such a `fail()` sends the job to the dead letter, the dead-letter worker deletes the original before the 10-minute sweep, and `giveUp` then runs twice. (c) A `jobs.giveup` copy deleted while waiting is recorded under queue `jobs.giveup`, whose `giveUp` is "none", so the source's last step never runs. (d) The upgrade rule (:238) re-runs P9, but `q9.mjs` creates the trigger fresh on an empty database. So it cannot detect a pg-boss migration (run automatically at `start()`) that rebuilds `pgboss.job` and drops the existing trigger without an error. | No failure under the ADR as written: the adapter calls none of these on a waiting entry, and 10-year retention keeps the guard idle. But a later card that relies on "the guard covers API deletes", or a pg-boss major that rebuilds the job table, loses entries with no last step, and P9 still passes. Not a High: the design's main defences (10-year retention, only the worker supervises) do not depend on the guard. |
| 3 | Medium | adr/0002-hosting-and-jobs.md:89-92, :225-226; architecture/module-map.md:38 (`messaging.signin`/`.send`: "an entry holds the contact until sent, dropped or ... its code or link expires"); account-deletion.md:38 | 10-year retention removes the only limit on how long a waiting payload is kept when no worker runs. Sign-in and send entries hold an email address or phone number. Under the old retentions, a dead worker's `messaging.signin` payload was gone within 2 h, though without its last step. Now it stays until a worker runs the handler again, for however long known issue 5 leaves the worker down. The ADR does not record this against the map's "until ... expires" or ADR 0008's "keeps no contact". During normal running nothing changes: handlers end entries at their age marks. | The worker crashes on Friday night and nothing restarts it (known issue 5). Sign-in entries holding users' addresses and phone numbers stay in `pgboss.job`, and in any backup taken meanwhile, until Monday. That is days past their 10-minute or 1-hour expiry, against the map's statement. |
| 4 | Medium | adr/0002-hosting-and-jobs.md:76, :87 | "A re-inserted id is skipped (P9f)" cites evidence that does not show it. In run 4 and in my re-run, `reinsertedSkipped` is 0: the trigger never fired on the retry, because the deleted row was `active`. The skip branch of the sweep was never run. | A reader takes the skip as measured. If it is wrong in the adapter (for example, a check on `(name, id)` against the wrong table), the `fail()` path in finding 2(b) produces a false loss that P9 never shows. |
| 5 | Low | adr/0002-hosting-and-jobs.md:274-275 | A blank line separates the E17 row from the Evidence table. It renders as a loose line, outside the table. | A reader scanning the Evidence table does not find E17, which the path table at :68 cites. |
| 6 | Low | adr/0002-hosting-and-jobs.md:83-84 | Nothing says the order in which `jobs`' migration and pg-boss's schema install run. The trigger is created `on pgboss.job`, which exists only after the first `boss.start()`. | On a fresh database, the app's migrations run before any pg-boss `start()` and fail with "relation pgboss.job does not exist". This shows up on the first run, so it costs little. |

Finding 1 (parent's round 2) checked: the fix's claims hold. Every pg-boss 12.43.0 path is answered (`deletion()` is `state < 'active' AND keep_until < now()`; expiry and heartbeat select only `state = 'active'`; a retry deletes and re-inserts an `active` row, which the trigger ignores). E17 correct. Web instance `supervise: false`; queue table gives 10 years to every queue. AC1-AC6 met.

Notes: Scope d8a3300, README §Q9, run4-q9.json, both INDEX rows (283 and 151 match), known-issues-adr.md §ADR 0002. Q9 git order holds (3fe4321, dd16799, 83b889b, 5a717c8). Re-ran q9.mjs on embedded Postgres 17: all six cases pass, counts match run 4; Q9b 73.7 s kill to last step (committed 76.2 s). Findings 1, 2, 4 from reading pg-boss dist/plans.js and manager.js, not probed. Known issues 3 and 5 not re-raised; findings 1 and 3 are new consequences of the fix acting through them. The orchestrator may weigh finding 1 higher if the Phase 6 `jobs` card is planned without reading known-issues-adr.md.
````

Closure: Passed. Findings 1-6 to `adr/known-issues-adr.md`.

- Round 2: pending — fresh

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: created by split.sh from p4-06-hosting-jobs round 2 (depth 1).
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: filled in (finding verbatim, reproduction re-run, ACs, files). The parent's prototype is on app branch `card/p4-06-hosting-jobs` (pushed, never merged): start this card's branch from commit `78216dc`.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: fixed. Design: 10-year retention on every queue, only the worker supervises (the web's pg-boss instance `supervise: false`), and a `jobs_lost` guard (a `BEFORE DELETE` trigger on `pgboss.job` for waiting rows, plus a 10-minute sweep running the last step). Prototype Q9 on app branch `card/p4-06-hosting-jobs.f1-retention-sweep` (`3fe4321`, `dd16799`, `83b889b`, `5a717c8`), all six cases pass. Round 2's finding 2 (Low) stays in `adr/known-issues-adr.md`, out of scope.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: released to review/ (round 1). retention fix: 10-year retention, worker-only supervision, jobs_lost guard; prototype Q9 six cases pass
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: round 1 PASS recorded; findings 1-6 (4 Medium, 2 Low) copied verbatim to `adr/known-issues-adr.md` §ADR 0002 fix card .f1-retention-sweep round 1. Finding 1 binds the Phase 6 `jobs` card: success-path deletes must be fenced to the active attempt. Closed as passed.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: released to done/. Passed: round 1 VERDICT: PASS
