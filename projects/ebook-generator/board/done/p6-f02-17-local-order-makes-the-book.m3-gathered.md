---
id: p6-f02-17-local-order-makes-the-book.m3-gathered
title: "Local order: the runner-wait guard proves no poll interval; a dev reload of db leaves the web jobs running"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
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
review_round: 1
review_lines: 1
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

- [x] AC1 — Finding 1 (Low), verbatim:

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | test/orders-local-make.test.ts:774, 794-810 (RUNNER_WAIT_MS, "the wait is long enough") | The worker half does not show that the wait covers a polling interval. A newly started pg-boss worker makes its first fetch when it starts, so it takes the entry within milliseconds whatever the interval is. All it shows is that the entry can be taken (good: no future `startAfter`). It does not show that 6 s covers 3 polls. Today the wait is sound: the default is 2 s and the wait is 6 s. | On a scratch copy I applied the role mutant (`role: 'worker'` in composeFor) and also changed the adapter's `pollingIntervalSeconds ?? 2` to `?? 10`. The test still passes (✔ 8.3 s): the web's runner registered before the send, so its next poll comes at 10 s and the regression goes unseen. The worker half also passes. This needs a change to `jobs` as well, so it is Low. |

- [x] AC2 — Finding 2 (Low), verbatim:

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

Head `35a318f` (tests first at `695b297`), branch `card/p6-f02-17-local-order-makes-the-book.m3-gathered`. CI run: https://github.com/kindimelokids/ebook-app/actions/runs/52786700044 (Success).

| AC | Evidence | Met |
|---|---|---|
| AC1 | `jobs` exports `DEFAULT_POLLING_SECONDS` (`src/modules/jobs/polling.ts`, re-exported by `index.ts`) and the adapter reads it in place of the literal `?? 2`. The test's wait is 3 of that interval, read from the export. The worker half now sends a second entry after the worker started, which only a later poll can take. Test `m1 AC2, m2 AC2, m3 AC1` failed at `695b297` ("jobs does not export the default polling interval") and passes at the head. Mutant on a scratch change (composeFor `role: 'worker'` and the constant at 10): the test fails ("the web took up the queue entry: it ran an attempt", 32.9 s); the m2 review's version of it passed. Mutant reverted. | Met |
| AC2 | `composition.ts` keeps its compositions in a `Set` under the `Symbol.for('ebook-app.compositions')` key of `globalThis`. A copy that registers stops the one kept for its own `db`, and under `NODE_ENV === 'development'` every other kept one, whatever its `db`. Outside dev a copy on another `db` is never stopped (m2 AC1 passes unchanged). A copy whose composition another stopped composes anew when asked again. Test `m3 AC2` failed at `695b297` ("a dev reload that loaded db again left the old composition ... running") and passes. | Met |

- Local: `npx tsc --noEmit` exit 0; `test/orders-local-make.test.ts` with `--test-name-pattern '^m[123] AC'`: 10 of 10 tests pass (the 11th report is the file-level `after` hook: the file's `after` hook throws "reading 'stop'" under a name pattern, as the m2 review noted at base); `test/jobs.test.ts` 22 of 22.
- Full suite: CI, https://github.com/kindimelokids/ebook-app/actions/runs/52786700044, Success at 35a318f (tsc, npm test, build).
- pre-review.sh, final output: `OK pre-review p6-f02-17-local-order-makes-the-book.m3-gathered: all checks passed` (a-e PASS).
- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (implementation card) on 2026-12-30, 0 items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Closure: Passed (round 1 `VERDICT: PASS`, one Low), 2026-12-30. Low 1 (module-map drift) to `p6-f03-04-compose-course-book.m2-module-map-row` AC2. Merged by `merge-card.sh` as `da558da` on the app's master (narrow suite: `tsc`, `test/jobs.test.ts` and `test/orders-local-make.test.ts`; full suite green on GitHub run 52789832332 at `d11c4d6`).

- Round 1:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | src/modules/jobs/index.ts:3 (new export `DEFAULT_POLLING_SECONDS`) vs architecture/module-map.md `jobs` row | The `jobs` public surface now has an export (`DEFAULT_POLLING_SECONDS`), and `composition.ts` now keeps its compositions by `globalThis` and stops every kept one under dev. The module-map `jobs` and `app` rows describe neither. The card did not declare a map edit, so this is map drift, not a code defect. | A reader of the map's `createJobs` options sees no default interval to read. The `app` row still says only "stops a composition an earlier dev reload left" (m1's wording). Nothing breaks. A map-sync card or the next card that touches those rows can carry it. |

Notes:
- At 35a318f: `tsc` exit 0; `orders-local-make.test.ts` `^m[123] AC` 10/10; `jobs.test.ts` 22/22. At 695b297: tsc TS2339 on `DEFAULT_POLLING_SECONDS`; `m3 AC1` and `m3 AC2` fail for the stated reasons. CI run 52786700044: Success, 1011 tests, 900 pass, 0 fail, 111 skipped.
- The file-level `after` hook error under a name pattern is pre-existing (same at 695b297).
- In production a copy stops only its own `db`'s entry; `m2 AC1` passes unchanged. The `NODE_ENV === 'development'` stand-in is dev-only, self-healing and recorded on the card: not a High.
- `polling.ts` is inside `jobs`; no cycle; the diff touches only the declared modules.
````

- Low 1 (module-map drift) is carried by `p6-f03-04-compose-course-book.m2-module-map-row` (its AC2).


## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-29c28627 (implementer of `p6-f02-17-local-order-makes-the-book.m2-gathered`, coordinator's
  word): seeded from round 1's Lows 1-2. Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-6ecbcbef: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-6ecbcbef (implementer), decisions (each owner-delegated 2026-12-30: recommended option):
  - AC1: the fix is in `jobs` as the finding says: one exported default the adapter and the test share, so a slower default lengthens the test's wait. The constant lives in `jobs/polling.ts`, not `index.ts`, so the adapter does not import its own barrel.
  - AC2: a "same runtime" cannot be read from code (every runtime sees one `globalThis` and has its own module copies), so the rule is by environment: only under `NODE_ENV === 'development'` (an `.env*` edit or a server-HMR recovery loads every module again) a registering copy stops all other kept compositions. Production never does. If dev also has two live runtimes (route and pages), they stop each other's composition on alternate use; the stopped copy composes anew on its next request (tested), at the cost of one `jobs` start. Not checked by hand in `next dev`: the test stands for it, with the m2 resolve hook.
  - Residual: the old `db`'s pool is still not closed (out of scope, `db`).
- 2026-12-30 s-Prashants-MacBook-Pro-6ecbcbef: released to review/ (round 1). ready for review round 1; head 35a318f, CI run 52786700044 success
- 2026-12-30 s-Prashants-MacBook-Pro-6ecbcbef: released to review/ (round 1). ready for review round 1; head 35a318f, CI run 52786700044 success
- coordinator 2026-12-30: narrow merge suite; full suite green on GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/52789832332 (head d11c4d6)
- 2026-12-30 s-Prashants-MacBook-Pro-6ecbcbef: merged as `da558da` by `merge-card.sh` (`FACTORY_MERGE_INSTALL='npm ci --offline'`, empty AI keys, narrow suite), exit 0.
- 2026-12-30 s-Prashants-MacBook-Pro-6ecbcbef: released to done/. round 1 PASS
- 2026-12-30 s-Prashants-MacBook-Pro-6ecbcbef: released to done/. round 1 PASS
