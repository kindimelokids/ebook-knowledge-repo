---
id: p6-f02-07-per-book-payment.m2-gathered
title: "Per-book payment m2: the module map rows for db.inTx, poolMax, alertOwner and the throwing handleProviderEvent"
phase: 6
agent: architect
reviewer: reviewer-architecture
status: review
modules: [projects/ebook-generator/architecture/module-map.md, projects/ebook-generator/architecture/module-map-surface.md, projects/ebook-generator/architecture/account-deletion.md]
depends_on: [p6-f02-07-per-book-payment.m1-gathered]
milestone: side
repo: knowledge-repo
severity: Medium
source: review of p6-f02-07-per-book-payment.m1-gathered round 1, 2026-12-30
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-6ecbcbef
claimed_at: 2026-12-30T16:15:10+0530
branch: 
review_round: 1
review_lines: 1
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

- [x] AC1 — Finding 2 (Medium), verbatim: `projects/ebook-generator/architecture/module-map.md:55 (`billing` row); src/modules/billing/billing.ts:189-200` — The map says `handleProviderEvent` "never throws; may run inside a caller's `db.tx`". It now throws inside one. *Concrete failure:* p6-f02-11 builds the event route, and any in-tx caller, from the map. A caller that trusts "never throws" has no handler for the throw. Nothing tells it that it alone must roll back, so the next planner reads a contract the code no longer keeps.
  Met when the finding no longer holds in the files it names, and the fix is recorded per the review loop.
- [x] AC2 — Finding 3 (Medium), verbatim: `projects/ebook-generator/architecture/module-map.md:39 (`db` row)` — `db.inTx()` and `connect(url, {poolMax?})` are public but missing from the map. *Concrete failure:* A planner cannot learn that the web process must pass a smaller `poolMax` (row 1). `p6-f03-02`, now in review, already works around "db has no in-a-transaction call" with two `txid_current()` reads.
  Met when the finding no longer holds in the files it names, and the fix is recorded per the review loop.
- [x] AC3 — Finding 4 (Medium), verbatim: `projects/ebook-generator/architecture/module-map.md:40 (`jobs` row)` — `createJobs`'s `alertOwner(alert)` and `LastStepAlert {key, queue, owner, entryId, reason}` are missing from the map. So is the sender's duty to send once per `key`. *Concrete failure:* `jobs` remembers delivered alerts only in memory (pg-boss/index.ts:75). "Once per key" across worker restarts therefore holds only if the sender dedupes by `key`. A planner wiring row 1 from the map learns neither the hook nor that duty. A sender that does not dedupe emails the owner again after every restart, for every failing entry.
  Met when the finding no longer holds in the files it names, and the fix is recorded per the review loop.
- [x] AC4 — Given the three rows are changed, when the map is checked against the architecture gates (`reviewer-architecture.md`),
  then every other row, ADR or file that cites a changed signature agrees, the map stays within 300 lines per file with an
  exact INDEX, and the module map's own rules (the `jobs` and `db` ranks, rule 9) are unchanged.
- [x] AC5 — Finding 1 (Medium) of `p6-f03-02-first-version-in-library.m1-gathered` round 1 (PASS), verbatim: `knowledge-repo/projects/ebook-generator/architecture/module-map.md:56` (library row, tables column) and `module-map-surface.md` §Table and queue shapes; code at `ebook-app/src/modules/library/migrations/002-stray-files.sql:4` — The new table `library_stray_files` is missing from the map's list of library's tables. The author already flagged this as a follow-up for the planner. *Concrete failure:* A later card plans `deleteBook`/`eraseUser` from the map's table list. Neither the stray rows nor the files they name (`<bookId>/<uuid>.pdf`, which hold a user's book) would be in its scope, so erasing a user would leave a row naming that user's book file.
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

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist (module map) on 2026-12-30, 1 item fixed (the planned `OrderView`'s `state` text, garbled by the first edit, restored before release).

Read against ebook-app `origin/master` `9156ba0`; two cards in review are named with their branch heads: `p6-f03-02-first-version-in-library.m1-gathered` (`537abb0`, `library_stray_files`) and `p6-f02-17-local-order-makes-the-book.m1-gathered` (`0b091c1`, `orders.order(orderId, {userId})`, the web's `generation: {start, status}`, one live re-check per order). Neither is on master yet, so each row states master's form beside the branch's.

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | `architecture/module-map.md:52` (`billing` row, `handleProviderEvent`): 400 for malformed; outside any `db.tx` a failure answers 500, nothing recorded; **inside a caller's `db.tx` it throws**, the caller alone rolls back (no savepoints), must let the error out and answer not 2xx; the not-connected throw named as `p6-f02-07-per-book-payment.m3-gathered`'s. Code: `src/modules/billing/billing.ts:189-203` at `9156ba0`. `grep -rn "never throws" adr architecture plans` finds no other doc saying it of `handleProviderEvent` | Yes |
| AC2 | `architecture/module-map.md:36` (`db` row): `connect(url, {poolMax?})` (default 50, whole number ≥ 1 else throws, web passes less, e.g. 20; not yet passed: `p6-f02-11` AC6) and `inTx() → boolean` (also a joined `tx`; throws when not connected; its three users). Code: `src/modules/db/index.ts:17-20, 47`, `adapters/postgres.ts:18-35` | Yes |
| AC3 | `architecture/module-map.md:37` (`jobs` row): `createJobs({..., alertOwner?})`, `LastStepAlert {key, queue, owner, entryId, reason}`, keys `jobs:giveup:<copy id>` / `jobs:lost:<job id>`, once per key per process only, **the sender must send at most once per `key` across restarts**, rejection retried, no hook logged, not yet passed (`p6-f02-11` AC6). Code: `src/modules/jobs/index.ts:13-22`, `adapters/pg-boss/index.ts:74-96, 126, 159`. Also true on master: `step` not built, `schedule` not built by `p6-f02-07` | Yes |
| AC4 | `git diff -U0` touches map lines 11, 36-37, 40, 52, 56-58, 63 only: the Allowed calls table (`jobs`, `db` ranks), rules 1-10 and the INDEX are unchanged. Cross-checked: `render` row (`:55`) already cites `db.inTx`; ADR 0002 lines 82, 86 (owner alerted at a last step's first failure) agree; no other ADR, plan or architecture file cites `connect(url)`, `createJobs(` or "never throws" for these. `wc -l`: map 299, surface 93, account-deletion 285; no heading added, so each INDEX stays exact | Yes |
| AC5 | `architecture/module-map.md:56` (`library` tables: `library_stray_files`, its key holding a user's book, erased with the book); `architecture/module-map-surface.md:66` (its shape: `blob_key`, `reason`; erasure by key prefix `<bookId>/`); `architecture/account-deletion.md:49` (rule 8: erased with the user's books and on `deleteBook`). Code: branch `card/p6-f03-02-first-version-in-library.m1-gathered` `537abb0` `src/modules/library/migrations/002-stray-files.sql:4`, `library.ts:129-139` | Yes |
| Coordinator: `generation` after `p6-f03-17` | `module-map.md:57`: `createGeneration(...) → Promise<Generation>` with deps as built; `start` (`author`, attempt 1 enqueued keyed `generation:<jobId>:attempt:1`, one attempt only), `attempt`, `status → … \| null` with `failure: AttemptFailure`; `generation.attempts` settings; `generation_steps`. Surface `:70`; account-deletion `:51`. Code: `src/modules/generation/index.ts`, `types.ts`, `run.ts:10-16, 78-125`, `migrations/` | Yes |
| Coordinator: `orders`, `app`, `languages` after `p6-f02-17` | `module-map.md:58` (`createOrders` deps `library?`, `generation?` `{start, status}`, `textAi?`; `draftOf`, `tiers`, `makeLocally`; `draft`'s `incomplete` and `not-offered-yet`; `order(orderId, {userId})` from `0b091c1`, master's `order(orderId)` and the built `OrderView`; `orders_orders` columns of `002-accepted-locally.sql`); `:63` (`composition.ts`, the web's `generation: {start, status}` from `0b091c1`, the worker's `startWorker`); `:40` (`LangInfo.script`, `digitsToAscii`; `badChars`, `sms` not built). Surface `:46-47` (the order page; the local screen PDF route) | Yes |
| Coordinator: `orders.listFor` per G3 | `module-map.md:58`: built by `p6-f08-05` (B), read by `p6-f08-06` and `p6-f02-11`; `refunded-by-admin` by `p6-f11-05`; not built on `9156ba0` (`plans/known-issues-plans.md:281`, f08 plan row 6) | Yes |

## Review

- Reviewer agent: `reviewer-architecture`, Opus 5.5 at `medium`. Author: `architect`.
- Round 1: pending

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-fe54cef2: seeded by the closer of `p6-f02-07-per-book-payment.m1-gathered` (round 1 PASS), rows 2-4 verbatim, coordinator decision 2026-12-30. Not claimed. Interfaces as built: `db.inTx(): boolean` (true inside a `tx`, also one that joined another); `db.connect(url, {poolMax?})` (default 50, a whole number at least 1, else it throws); `createJobs({..., alertOwner?(alert: LastStepAlert): Promise<void>})` with `LastStepAlert {key, queue, owner, entryId, reason}` (keys `jobs:giveup:<copy id>` and `jobs:lost:<job id>`; once per key per process; a rejection is logged and tried again at the next failure; no hook: logged only); `billing.handleProviderEvent` throws, instead of answering 500, when called inside a caller's `db.tx`.
- 2026-12-30 s-Prashants-MacBook-Pro-fe54cef2 (coordinator, closing `p6-f03-02-first-version-in-library.m1-gathered`): AC5 added, finding 1 (Medium) of that card's round 1 verbatim, because it touches the module map, which this card holds. Code is on branch `card/p6-f03-02-first-version-in-library.m1-gathered`, merged by its closer. The map was not edited.
- 2026-12-30 s-Prashants-MacBook-Pro-6ecbcbef: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-6ecbcbef (architect): `modules:` gains `module-map-surface.md` (AC5 says the planner adds it; nobody had) and `account-deletion.md` (map rule 8: a new table gets its row there; `generation_steps` too); neither held by a card in flight at the time. Coordinator scope added: `generation` after `p6-f03-17`, `orders`, `app`, `languages` after `p6-f02-17` (`orders.order(orderId, {userId})`, the web's `generation: {start, status}`), `orders.listFor` per G3. Choices, each owner-delegated 2026-12-30: recommended option: (1) code still in review is mapped with its card and branch head beside master's form, not left out; (2) `library_stray_files` rows are erased by key prefix `<bookId>/`, as the table has no book or user column; (3) `order`'s `{userId}` form leaves f11's admin read of any order open for the f11 planner, not decided here. Seen, not fixed (outside `modules:`): `library.ts:54-55` still checks "inside a tx" by two `txid_current()` reads where `db.inTx` now serves; `p6-f02-11`'s 2026-12-29 log line still says it builds `listFor` (G3). Released to review.
- 2026-12-30 s-Prashants-MacBook-Pro-6ecbcbef: released to review/ (round 1). AC1-AC5 and coordinator scope; evidence in Pre-flight
