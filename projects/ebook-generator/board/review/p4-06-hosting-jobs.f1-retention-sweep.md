---
id: p4-06-hosting-jobs.f1-retention-sweep
title: "Fix surviving finding — retention-sweep: no job may end without its last step, pg-boss's retention deletion included"
phase: 4
agent: architect
status: review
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
- Round 1: pending — **not** a reviewer who graded either round of `p4-06-hosting-jobs`
- Round 2: pending — fresh

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: created by split.sh from p4-06-hosting-jobs round 2 (depth 1).
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: filled in (finding verbatim, reproduction re-run, ACs, files). The parent's prototype is on app branch `card/p4-06-hosting-jobs` (pushed, never merged): start this card's branch from commit `78216dc`.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: fixed. Design: 10-year retention on every queue, only the worker supervises (the web's pg-boss instance `supervise: false`), and a `jobs_lost` guard (a `BEFORE DELETE` trigger on `pgboss.job` for waiting rows, plus a 10-minute sweep running the last step). Prototype Q9 on app branch `card/p4-06-hosting-jobs.f1-retention-sweep` (`3fe4321`, `dd16799`, `83b889b`, `5a717c8`), all six cases pass. Round 2's finding 2 (Low) stays in `adr/known-issues-adr.md`, out of scope.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: released to review/ (round 1). retention fix: 10-year retention, worker-only supervision, jobs_lost guard; prototype Q9 six cases pass
