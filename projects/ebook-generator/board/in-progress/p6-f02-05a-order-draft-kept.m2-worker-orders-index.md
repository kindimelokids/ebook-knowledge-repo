---
id: p6-f02-05a-order-draft-kept.m2-worker-orders-index
title: "The worker's start-up reaches orders through its index.ts (or a .tsx-free server entry), as the web's does"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/src/worker, ebook-app/src/instrumentation.ts, ebook-app/src/modules/orders/index.ts, ebook-app/test/worker-entry.test.ts]
depends_on: [p6-f02-05a-order-draft-kept.m1-gathered]
milestone: side
repo: ebook-app
created: 2026-12-31
claimed_by: s-Prashants-MacBook-Pro-8ed7bbeb
claimed_at: 2026-12-31T00:40:57+0530
branch: card/p6-f02-05a-order-draft-kept.m2-worker-orders-index
---

# p6-f02-05a-order-draft-kept.m2-worker-orders-index — The worker reaches orders through its public interface

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Source: review of p6-f02-05a-order-draft-kept.m1-gathered round 1 (PASS), finding 1 (Medium), verbatim from its `## Review`.
`register` (the web process) already reaches every module through its `index.ts`; the worker, run by Node with no `.tsx` hook,
still loads `orders/orders.ts` through `setUpModules`' `NATIVE_FILE`, because `orders/index.ts` re-exports `.tsx` screens.
Modules: `orders/index.ts` is declared in case the fix changes what the index exports. If the fix needs a new file under
`src/modules/orders/` (a server entry) or a change to `ui-kit`, or a rule-1 change in `architecture/module-map.md`, stop:
record it in the handoff log and release to `todo/` for the planner to re-cut (claim-protocol §Module exclusivity).

## Acceptance criteria

- [ ] AC1 — Finding 1 (Medium), verbatim. `ebook-app/src/instrumentation.ts` (`NATIVE_FILE`, called through `setUpModules`) and `src/worker/index.ts:79`: The worker's start-up still loads `orders/orders.ts` instead of `orders/index.ts`, which breaks map rule 1 for the worker. AC2 as written cites `register` (`:105`), and `register` now goes through `orders/index.ts`, so AC2 is met. The open part is written down only in the handoff log and in the `NATIVE_FILE` doc comment. No follow-up card exists for it.
  Concrete failure: No failure today: `orders/index.ts` re-exports `setup` from `orders.ts`, so both processes run the same function. If a later card wraps or moves `setup` in `orders/index.ts`, the web process picks up the change and the worker silently does not, and the two processes' tables or guards drift apart. The root cause (the index re-exports `.tsx` screens, and the worker's Node has no `.tsx` hook) is in `src/worker` or in the orders screens' exports, and both are outside this card's `modules:`. Under `review-loop.md` §Follow-up cards this needs a follow-up card in `todo/` citing `Source: review of p6-f02-05a-order-draft-kept.m1-gathered round 1`. A line in the handoff log does not count as recording it.
- [ ] AC2 — The worker's start-up imports only `orders/index.ts`, or a `.tsx`-free server entry of orders, and no other module's internal file. A test in `test/worker-entry.test.ts`, like `test/start-up-database.test.ts:199` (`p6-f02-05a.m1 AC2`, a resolve hook that records every module file start-up imports), proves it for the worker started as `npm run dev` starts it: Node itself, no bundler, no `.tsx` hook (that file's AC5 test).
- [ ] AC3 — `NATIVE_FILE`'s exception for `orders` is gone, or names the server entry; the worker still runs every `setup()` of `SETUP_MODULES` in order (`test/worker-entry.test.ts` AC5, AC3 unchanged and passing).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `board/done/p6-f02-05a-order-draft-kept.m1-gathered.md` §Review round 1 and §Handoff log | the finding and its root cause |
| `ebook-app/src/instrumentation.ts`, `ebook-app/src/worker/index.ts` | `SETUP_MODULES`, `setUpModules`, `NATIVE_FILE`, the worker's loader |
| `ebook-app/src/modules/orders/index.ts` | the `.tsx` re-exports |
| `ebook-app/test/worker-entry.test.ts`, `ebook-app/test/start-up-database.test.ts` (the `p6-f02-05a.m1 AC2` test) | AC2's test and its model |
| `architecture/module-map.md` §Rules every module keeps, rules 1 and 10 | what the public interface is |

## Out of scope

- `register` (the web process): it already reaches orders through `orders/index.ts`.
- Any real SIGKILL of a Postgres, and `ipcrm`.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`. Author: `implementer`.
- Round 1: pending

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-8ed7bbeb: filed at the closure of `p6-f02-05a-order-draft-kept.m1-gathered` (round 1 PASS, finding 1 Medium), coordinator decision. Not claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-8ed7bbeb: claimed.
