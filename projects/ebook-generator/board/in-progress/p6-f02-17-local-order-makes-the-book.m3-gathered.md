---
id: p6-f02-17-local-order-makes-the-book.m3-gathered
title: "Local order: the runner-wait guard proves no poll interval; a dev reload of db leaves the web jobs running"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/src/app/composition.ts, ebook-app/test/orders-local-make.test.ts, ebook-app/src/modules/jobs]
depends_on: [p6-f02-17-local-order-makes-the-book.m2-gathered]
milestone: side
repo: ebook-app
severity: Low
source: review of p6-f02-17-local-order-makes-the-book.m2-gathered round 1, 2026-12-30 (findings 1-2)
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-6ecbcbef
claimed_at: 2026-12-30T20:33:18+0530
branch: card/p6-f02-17-local-order-makes-the-book.m3-gathered
---

# p6-f02-17-local-order-makes-the-book.m3-gathered — Local order: review leftovers of m2

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered follow-up (`review-loop.md` §Follow-up cards). Source: review of `p6-f02-17-local-order-makes-the-book.m2-gathered`
round 1 (PASS with two Lows), findings 1-2, verbatim on that card's §Review.

## Acceptance criteria

Each AC gets a test named after it that fails before the change and passes after it.

- [ ] AC1 — Finding 1 (Low), verbatim:

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | test/orders-local-make.test.ts:774, 794-810 (RUNNER_WAIT_MS, "the wait is long enough") | The worker half does not show that the wait covers a polling interval. A newly started pg-boss worker makes its first fetch when it starts, so it takes the entry within milliseconds whatever the interval is. All it shows is that the entry can be taken (good: no future `startAfter`). It does not show that 6 s covers 3 polls. Today the wait is sound: the default is 2 s and the wait is 6 s. | On a scratch copy I applied the role mutant (`role: 'worker'` in composeFor) and also changed the adapter's `pollingIntervalSeconds ?? 2` to `?? 10`. The test still passes (✔ 8.3 s): the web's runner registered before the send, so its next poll comes at 10 s and the regression goes unseen. The worker half also passes. This needs a change to `jobs` as well, so it is Low. |

- [ ] AC2 — Finding 2 (Low), verbatim:

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 2 | Low | src/app/composition.ts:27-33 (comment) and the handoff log ("an edit under src/modules/db") | The recorded limitation ("a dev reload that also loads db again leaves the old composition running") happens more often than the handoff log says. In Next 16.5.3, editing any `.env*` file sets `reloadAfterInvalidation: envFileChange`, which runs `clearRequireCache(..., {force: true})` and `__next__clear_chunk_cache__` (node_modules/next/dist/server/dev/hot-reloader-turbopack.js:1692-1700, setup-dev-bundler.js:816). That re-evaluates every server module, `db` included. The same happens on server-HMR `recover`. | Under `npm run dev`, someone edits `.env.local`, which is the file the order form tells them to use for `AI_LIVE=on`. The new copy finds nothing under its new `connect`, so the old web PgBoss is never stopped. Its timers keep running on the orphaned pool until restart: a queue-cache query every 60 s and a registrar heartbeat every 30 s, plus one more instance per edit. m1's single slot used to stop it. This is dev only and takes no entries (a `web` role registers no `work`, adapter:192). It is recorded in general terms, so Low. |

  Recommended direction, owner-delegated 2026-12-30 (recommended option): key the saved compositions on `globalThis` by a fixed
  symbol, and stop any older entry whose `db` copy differs when a new one registers in the SAME runtime.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `board/done/p6-f02-17-local-order-makes-the-book.m2-gathered.md` §Review, §Handoff log | the findings in context; m2's keying by `db`'s `connect` |
| `architecture/module-map.md` §Modules (rows `jobs`, `app`) | interfaces |
| `ebook-app/src/app/composition.ts`, `ebook-app/src/modules/jobs/adapters/pg-boss/index.ts` | the code the findings name |
| `ebook-app/test/orders-local-make.test.ts` (`m1 AC2, m2 AC2`, `m2 AC1`) | the tests the findings name |

## Out of scope

- Closing the old `db`'s pool on a dev reload: `db` is not this card's module.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist (implementation card) on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-29c28627 (implementer of `p6-f02-17-local-order-makes-the-book.m2-gathered`, coordinator's
  word): seeded from round 1's Lows 1-2. Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-6ecbcbef: claimed.
