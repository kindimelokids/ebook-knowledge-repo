---
id: p4-06-hosting-jobs
title: "ADR: where the app runs and how long jobs (writing, images, rendering) run"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: review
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
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed by the Phase 4 plan (`board/HANDOFF.md` §Next action), started beside the Phase 3 gate by the owner's speed-up decision of 2026-12-23.
- 2026-12-28 s-Prashants-MacBook-Pro-312bee73: owner decision "local first, outside services later" (HANDOFF §Decisions). Decide the local setup now (job runner and rendering on this Mac); hosting is recorded as deferred, to be decided when `p4-07` runs.
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: removed the deferred `p4-07`/`p4-09` from `depends_on`, per the owner's 2026-12-28 decision that the gate passes with them deferred (HANDOFF §Decisions); the deferred card is recorded as an open input, not a prerequisite.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: wrote ADR 0002 (proposed) and the job-runner prototype (`prototypes/job-runner/`, code on app branch `card/p4-06-hosting-jobs`: question `b1faea0` before the code `6ab75bf` and results `e3ae6ac`). Local decision: web, a pg-boss worker and Postgres 17 as three processes on this Mac; hosting deferred to `p4-07` with M1-M5. On the coordinator's input (risk-001 close-note fix, master `2ee21a6`), pulled master and made the scheduler and job-key tables cover everything provider-calls.md lists, not only AC9's text: `:close:<close time>` and `:restored:<done record id>` keys, `owner-fix` and `closing` rows in the 10-minute sweep, the daily `pending` read, and deletion-payments.md's daily read of open payments. OQ-H1 (worker off Vercel at `p4-07`) taken as owner-delegated 2026-12-28: recommended option.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: released to review/ (round 1). ADR 0002 proposed: local web + pg-boss worker + Postgres 17 on this Mac; hosting deferred to p4-07 (M1-M5); job-runner prototype P1-P6 pass
