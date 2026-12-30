---
id: p6-f02-07-per-book-payment.m2-gathered
title: "Per-book payment m2: the module map rows for db.inTx, poolMax, alertOwner and the throwing handleProviderEvent"
phase: 6
agent: architect
reviewer: reviewer-architecture
status: in-progress
modules: [projects/ebook-generator/architecture/module-map.md]
depends_on: [p6-f02-07-per-book-payment.m1-gathered]
milestone: side
repo: knowledge-repo
severity: Medium
source: review of p6-f02-07-per-book-payment.m1-gathered round 1, 2026-12-30
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-6ecbcbef
claimed_at: 2026-12-30T16:15:10+0530
branch: 
---

# p6-f02-07-per-book-payment.m2-gathered — The map catches up with `p6-f02-07-per-book-payment.m1-gathered`

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered: findings 2-4 (Medium) of `p6-f02-07-per-book-payment.m1-gathered` round 1 (PASS), verbatim. The map's `db`,
`jobs` and `billing` rows must state what that card built, so that `p6-f02-11` (the event route, the worker entry and
the web process) is planned from them. It must land before `p6-f02-11` is claimed (that card's `depends_on`). Line
numbers refer to the map at that review; re-find each one first. The code is on branch
`card/p6-f02-07-per-book-payment.m1-gathered`, merged by this card's closer.

## Acceptance criteria

- [ ] AC1 — Finding 2 (Medium), verbatim: `projects/ebook-generator/architecture/module-map.md:55 (`billing` row); src/modules/billing/billing.ts:189-200` — The map says `handleProviderEvent` "never throws; may run inside a caller's `db.tx`". It now throws inside one. *Concrete failure:* p6-f02-11 builds the event route, and any in-tx caller, from the map. A caller that trusts "never throws" has no handler for the throw. Nothing tells it that it alone must roll back, so the next planner reads a contract the code no longer keeps.
  Met when the finding no longer holds in the files it names, and the fix is recorded per the review loop.
- [ ] AC2 — Finding 3 (Medium), verbatim: `projects/ebook-generator/architecture/module-map.md:39 (`db` row)` — `db.inTx()` and `connect(url, {poolMax?})` are public but missing from the map. *Concrete failure:* A planner cannot learn that the web process must pass a smaller `poolMax` (row 1). `p6-f03-02`, now in review, already works around "db has no in-a-transaction call" with two `txid_current()` reads.
  Met when the finding no longer holds in the files it names, and the fix is recorded per the review loop.
- [ ] AC3 — Finding 4 (Medium), verbatim: `projects/ebook-generator/architecture/module-map.md:40 (`jobs` row)` — `createJobs`'s `alertOwner(alert)` and `LastStepAlert {key, queue, owner, entryId, reason}` are missing from the map. So is the sender's duty to send once per `key`. *Concrete failure:* `jobs` remembers delivered alerts only in memory (pg-boss/index.ts:75). "Once per key" across worker restarts therefore holds only if the sender dedupes by `key`. A planner wiring row 1 from the map learns neither the hook nor that duty. A sender that does not dedupe emails the owner again after every restart, for every failing entry.
  Met when the finding no longer holds in the files it names, and the fix is recorded per the review loop.
- [ ] AC4 — Given the three rows are changed, when the map is checked against the architecture gates (`reviewer-architecture.md`),
  then every other row, ADR or file that cites a changed signature agrees, the map stays within 300 lines per file with an
  exact INDEX, and the module map's own rules (the `jobs` and `db` ranks, rule 9) are unchanged.
- [ ] AC5 — Finding 1 (Medium) of `p6-f03-02-first-version-in-library.m1-gathered` round 1 (PASS), verbatim: `knowledge-repo/projects/ebook-generator/architecture/module-map.md:56` (library row, tables column) and `module-map-surface.md` §Table and queue shapes; code at `ebook-app/src/modules/library/migrations/002-stray-files.sql:4` — The new table `library_stray_files` is missing from the map's list of library's tables. The author already flagged this as a follow-up for the planner. *Concrete failure:* A later card plans `deleteBook`/`eraseUser` from the map's table list. Neither the stray rows nor the files they name (`<bookId>/<uuid>.pdf`, which hold a user's book) would be in its scope, so erasing a user would leave a row naming that user's book file.
  Met when the finding no longer holds in the files it names, and the fix is recorded per the review loop. (`modules:` must also name `module-map-surface.md` when this is claimed; the planner adds it.)

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/done/p6-f02-07-per-book-payment.m1-gathered.md` | §Review round 1 (findings and notes); §Pre-flight (the interfaces as built) |
| `projects/ebook-generator/architecture/module-map.md` | rows `db`, `jobs`, `billing` |

## Out of scope

- Any code. `p6-f02-11` does the wiring (its AC6).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-architecture.md`'s checklist (module map) on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-architecture`, Opus 5.5 at `medium`. Author: `architect`.
- Round 1: pending

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-fe54cef2: seeded by the closer of `p6-f02-07-per-book-payment.m1-gathered` (round 1 PASS), rows 2-4 verbatim, coordinator decision 2026-12-30. Not claimed. Interfaces as built: `db.inTx(): boolean` (true inside a `tx`, also one that joined another); `db.connect(url, {poolMax?})` (default 50, a whole number at least 1, else it throws); `createJobs({..., alertOwner?(alert: LastStepAlert): Promise<void>})` with `LastStepAlert {key, queue, owner, entryId, reason}` (keys `jobs:giveup:<copy id>` and `jobs:lost:<job id>`; once per key per process; a rejection is logged and tried again at the next failure; no hook: logged only); `billing.handleProviderEvent` throws, instead of answering 500, when called inside a caller's `db.tx`.
- 2026-12-30 s-Prashants-MacBook-Pro-fe54cef2 (coordinator, closing `p6-f03-02-first-version-in-library.m1-gathered`): AC5 added, finding 1 (Medium) of that card's round 1 verbatim, because it touches the module map, which this card holds. Code is on branch `card/p6-f03-02-first-version-in-library.m1-gathered`, merged by its closer. The map was not edited.
- 2026-12-30 s-Prashants-MacBook-Pro-6ecbcbef: claimed.
