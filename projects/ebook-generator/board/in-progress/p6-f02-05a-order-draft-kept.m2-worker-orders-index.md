---
id: p6-f02-05a-order-draft-kept.m2-worker-orders-index
title: "The worker's start-up reaches orders through its .tsx-free server.ts, which index.ts re-exports"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/src/modules/orders/server.ts, ebook-app/src/modules/orders/index.ts, ebook-app/src/instrumentation.ts, ebook-app/src/worker, ebook-app/test/worker-entry.test.ts]
depends_on: [p6-f02-05a-order-draft-kept.m1-gathered, p6-f02-05a-order-draft-kept.m2a-server-entry-map-rule, p6-f02-01-order-form.m2-gathered]
milestone: side
repo: ebook-app
created: 2026-12-31
claimed_by: s-Prashants-MacBook-Pro-8ed7bbeb
claimed_at: 2026-12-31T02:41:05+0530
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
Re-cut 2026-12-31 (see Handoff log): the fix is a new `src/modules/orders/server.ts`, the `.tsx`-free subset of the index
(`setup`, `createOrders`, `eraseUser`, `parseForm` and the exported types), which `orders/index.ts` re-exports beside the
screens so web and worker share one `setup`, and `NATIVE_FILE` names `orders/server.ts`. Map rule 1 allows that entry once
`p6-f02-05a-order-draft-kept.m2a-server-entry-map-rule` is done. If the fix needs any other file under `src/modules/orders/`,
a change to `ui-kit`, a change to an importer of `orders/index.ts` outside `modules:`, or a `.tsx` hook or transpiler on
the worker's run path, stop: record it in the handoff log and release to `todo/` for the planner to re-cut
(claim-protocol §Module exclusivity).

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
| `ebook-app/src/modules/orders/index.ts` | the `.tsx` re-exports; what moves to `server.ts` |
| `ebook-app/test/worker-entry.test.ts`, `ebook-app/test/start-up-database.test.ts` (the `p6-f02-05a.m1 AC2` test) | AC2's test and its model |
| `architecture/module-map.md` §Rules every module keeps, rules 1 and 10, and §Modules row 7 (`orders`), as amended by m2a | what the public interface and the server entry are |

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
- 2026-12-31 s-Prashants-MacBook-Pro-8ed7bbeb (implementer): **stopped under the card's own stop rule; released to todo/ for a re-cut, no app commit.** Checked on `origin/master` `f9a2b3e`: `node -e "import('./src/modules/orders/index.ts')"` fails `ERR_UNKNOWN_FILE_EXTENSION ".tsx"` (`order-form-screen.tsx`), so Node with no `.tsx` hook cannot load the index while it re-exports the screens. Every fix inside `modules:` is closed: (1) a hook in `src/worker` that transpiles or stubs `.tsx` is what AC2 rules out ("no `.tsx` hook"), and transpiling would put `typescript` (a devDependency, ADR 0010 test tooling) on the worker's run path, which needs an ADR; (2) taking `OrderFormScreen`, `OrderScreen`, `GoOn`, `MakeBook` out of `orders/index.ts` changes the public interface (map rule 7) and breaks importers outside `modules:` (`src/app/new/page.tsx:3`, `src/app/orders/[orderId]/page.tsx:3`, `test/orders-draft.test.ts:61`, `test/tsx-modules.test.ts:8,12`, `test/orders-local-make.test.ts:22`), and the screens would need another public entry, a new file under `src/modules/orders/`; (3) a `.tsx`-free server entry is a new file under `src/modules/orders/` and, as a second entry, a rule-1 change in `architecture/module-map.md`. (2) and (3) are the card's stop conditions. Suggested re-cut (planner's call): modules `ebook-app/src/modules/orders/server.ts` (new: re-exports the `.ts` part of the index, `createOrders`, `eraseUser`, `setup`, `parseForm` and the types), `ebook-app/src/modules/orders/index.ts` (re-exports `./server.ts` plus the screens, so web and worker share one `setup`), `ebook-app/src/instrumentation.ts` (`NATIVE_FILE` names `orders/server.ts`), `ebook-app/src/worker`, `ebook-app/test/worker-entry.test.ts`, with a map change first (rule 1: a module whose index re-exports `.tsx` screens may have one `server.ts`, its `.tsx`-free subset, which Node-only processes import; rule 10 and the `orders` row updated). ACs AC1-AC3 can stand as written. Worktree and branch `card/p6-f02-05a-order-draft-kept.m2-worker-orders-index` removed, unpushed, no commit on it.
- 2026-12-31 s-Prashants-MacBook-Pro-8ed7bbeb: released to todo/. stop rule: fix needs a new file under src/modules/orders (server entry) and a map rule-1 change; re-cut needed, see handoff log
- 2026-12-31 planner: **re-cut** (the implementer's suggested re-cut, owner-delegated 2026-12-31: recommended option). The map change goes first, in the new card `p6-f02-05a-order-draft-kept.m2a-server-entry-map-rule` (architect, `reviewer-architecture`, modules `[projects/ebook-generator/architecture/module-map.md]`: rule 1 allows one `.tsx`-free `server.ts` that Node-only processes import, rule 10 and the `orders` row updated); this card's `depends_on` gains it. `modules:` now `[ebook-app/src/modules/orders/server.ts, ebook-app/src/modules/orders/index.ts, ebook-app/src/instrumentation.ts, ebook-app/src/worker, ebook-app/test/worker-entry.test.ts]`. The stop condition on a new file under `src/modules/orders/` and on a rule-1 change is removed for `server.ts`, kept for any other file. `depends_on` also gains `p6-f02-01-order-form.m2-gathered`, in progress and holding `ebook-app/src/modules/orders`, which covers both orders files (claim-protocol §Module exclusivity). AC1-AC3 unchanged. Not claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-8ed7bbeb: claimed.
