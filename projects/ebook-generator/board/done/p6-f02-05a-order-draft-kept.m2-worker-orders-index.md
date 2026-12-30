---
id: p6-f02-05a-order-draft-kept.m2-worker-orders-index
title: "The worker's start-up reaches orders through its .tsx-free server.ts, which index.ts re-exports"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/modules/orders/server.ts, ebook-app/src/modules/orders/index.ts, ebook-app/src/instrumentation.ts, ebook-app/src/worker, ebook-app/test/worker-entry.test.ts]
depends_on: [p6-f02-05a-order-draft-kept.m1-gathered, p6-f02-05a-order-draft-kept.m2a-server-entry-map-rule, p6-f02-01-order-form.m2-gathered]
milestone: side
repo: ebook-app
created: 2026-12-31
claimed_by: s-Prashants-MacBook-Pro-8ed7bbeb
claimed_at: 2026-12-31T02:41:05+0530
branch: card/p6-f02-05a-order-draft-kept.m2-worker-orders-index
review_round: 1
review_lines: 1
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

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-31, 1 item fixed (the AC table's AC1 and AC3 rows, which pre-review.sh matched to earlier cards' tests, rewritten with this card's evidence).
- Full suite: GitHub Actions https://github.com/kindimelokids/ebook-app/actions/runs/52841515530 on `87a0d16`: Success, tests 1236, pass 1116, fail 0, skipped 120 (tsc, npm test and build). `npx tsc --noEmit` clean locally.
- `tests/PENDING`: this card is on no line; not touched.

<!-- pre-review.sh: begin. Written by pre-review.sh --write; fill every ? by hand -->
- pre-review p6-f02-05a-order-draft-kept.m2-worker-orders-index at `87a0d16` (base `707454c`), 2026-12-31: OK, all checks passed. Review tier: full (effort xhigh): a module that holds money or deletion, always reviewed in full: src/modules/orders/index.ts.
  The card's tests (`pre-review.sh --tests`): 19 file(s), 19 pass, 0 fail: `test/agents-md-untouched.test.ts` pass, `test/instrumentation.test.ts` pass, `test/jobs.test.ts` pass, `test/library-download-local.test.ts` pass, `test/order-form-app.test.ts` pass, `test/orders-draft.test.ts` pass, `test/orders-form-complete.test.ts` pass, `test/orders-local-make.test.ts` pass, `test/orders-not-offered-yet.test.ts` pass, `test/orders-topic-refusal.test.ts` pass, `test/package-scripts.test.ts` pass, `test/rendered-words.test.ts` pass, `test/server-helper.test.ts` pass, `test/start-up-database-app.test.ts` pass, `test/start-up-database.test.ts` pass, `test/startup-refusal.test.ts` pass, `test/tsx-modules.test.ts` pass, `test/worker-entry.test.ts` pass, `test/worker-render.test.ts` pass.

  | AC | Evidence (file:line or command) | Met? |
  |---|---|---|
  | AC1 | The finding's open part is closed, not only recorded: the worker's start-up now loads `orders/server.ts`, not `orders/orders.ts` (`ebook-app/src/instrumentation.ts:138` `NATIVE_FILE`, called at `src/worker/index.ts:79`), and `orders/index.ts:4` is `export * from './server.ts'` beside the three screen lines, so web and worker run one `setup` (`orders.ts`'s, through `server.ts`); `src/modules/orders/server.ts` exports `setup`, `createOrders`, `eraseUser`, `parseForm` and the types, no screen (map row 7). Proven by `test/worker-entry.test.ts:150` (pass, e91921d; failed first at e91921d on `orders/orders.ts`, see handoff log) | yes |
  | AC2 | `test/worker-entry.test.ts:150` p6-f02-05a.m2 AC2, AC3: spawns the worker as AC5 does (Node itself on the stub entry, no bundler, no `.tsx` hook) with only a `--import` resolve hook that records each import's parent and file; asserts start-up (`src/worker/index.ts`, `src/instrumentation.ts`) reached `orders/server.ts`, every other `SETUP_MODULES` module through `<m>/index.ts`, no other module file, and no `.tsx` resolved anywhere (pass, e91921d; modelled on `test/start-up-database.test.ts:199`, which still passes for `register`) | yes |
  | AC3 | `NATIVE_FILE` names `orders/server.ts` (`src/instrumentation.ts:138`); `test/worker-entry.test.ts:121` AC5, AC3 unchanged and passing (every `setup()` in `SETUP_MODULES` order, then jobs), and `test/worker-entry.test.ts:150` asserts the same order (pass, e91921d) | yes |

  ```
  pre-review p6-f02-05a-order-draft-kept.m2-worker-orders-index: origin/master...HEAD in /Users/prashantkumar/projects/ebook/ebook-app-wt/knowledge-repo-p4-41/p6-f02-05a-order-draft-kept.m2-worker-orders-index
  PASS (a) every changed file is under a declared module
  PASS (b) no relative new URL with import.meta.url under src/
  PASS (c) a test-only commit (e91921d) precedes the first commit that touches src/ (87a0d16)
  PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
  PASS (e) the working tree is clean
  TESTS (t) 19 test file(s) are this card's: test/agents-md-untouched.test.ts test/instrumentation.test.ts test/jobs.test.ts test/library-download-local.test.ts test/order-form-app.test.ts test/orders-draft.test.ts test/orders-form-complete.test.ts test/orders-local-make.test.ts test/orders-not-offered-yet.test.ts test/orders-topic-refusal.test.ts test/package-scripts.test.ts test/rendered-words.test.ts test/server-helper.test.ts test/start-up-database-app.test.ts test/start-up-database.test.ts test/startup-refusal.test.ts test/tsx-modules.test.ts test/worker-entry.test.ts test/worker-render.test.ts
  TESTS (t) skipped, under a directory tests/PENDING lists: tests/f02-pay/billing-events.test.ts tests/f02-pay/billing-invariants.test.ts tests/f02-pay/billing-pay.test.ts tests/f02-pay/jobs.test.ts tests/f02-pay/orders-pay.test.ts tests/f02-pay/worker-kill.test.ts tests/f03-generation/attempts.test.ts tests/f03-generation/deadlines.test.ts tests/f03-generation/events.test.ts tests/f03-generation/save.test.ts tests/f03-generation/startup.test.ts tests/f09-refund/alerts.test.ts tests/f09-refund/answers.test.ts tests/f09-refund/capture-nudge-past-mark.test.ts tests/f09-refund/capture-nudge.test.ts tests/f09-refund/close-race.test.ts tests/f09-refund/decide.test.ts tests/f09-refund/invariants.test.ts tests/f09-refund/issue.test.ts tests/f09-refund/owner.test.ts tests/f09-refund/startup.test.ts tests/f09-refund/sweep-and-stop.test.ts
  PASS (t) test/agents-md-untouched.test.ts
  PASS (t) test/instrumentation.test.ts
  PASS (t) test/jobs.test.ts
  PASS (t) test/library-download-local.test.ts
  PASS (t) test/order-form-app.test.ts
  PASS (t) test/orders-draft.test.ts
  PASS (t) test/orders-form-complete.test.ts
  PASS (t) test/orders-local-make.test.ts
  PASS (t) test/orders-not-offered-yet.test.ts
  PASS (t) test/orders-topic-refusal.test.ts
  PASS (t) test/package-scripts.test.ts
  PASS (t) test/rendered-words.test.ts
  PASS (t) test/server-helper.test.ts
  PASS (t) test/start-up-database-app.test.ts
  PASS (t) test/start-up-database.test.ts
  PASS (t) test/startup-refusal.test.ts
  PASS (t) test/tsx-modules.test.ts
  PASS (t) test/worker-entry.test.ts
  PASS (t) test/worker-render.test.ts
  REVIEW full (effort xhigh): a module that holds money or deletion, always reviewed in full: src/modules/orders/index.ts
  OK pre-review p6-f02-05a-order-draft-kept.m2-worker-orders-index: all checks passed
  ```
<!-- pre-review.sh: end -->

## Review

- Reviewer agent: `reviewer-code`. Author: `implementer`.
- Round 1:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | ebook-app/src/modules/orders/index.ts:4; test/worker-entry.test.ts:150 | No test checks that web and worker share one `setup`, although AC1's evidence row cites one for it ("so web and worker run one `setup` ... Proven by `test/worker-entry.test.ts:150`"). That test is named "AC2, AC3" and only checks which file the worker resolved. No test is named after AC1. I ran mutant 4: `orders/index.ts` adds `export const setup = async () => { await serverSetup(); }`, which hides the `export *` setup (`index.setup === server.setup` becomes false). It passes `tsc --noEmit` and `orders-draft` + `start-up-database` (32/32). The worker test cannot catch it, because the mutant does not change what the worker resolves. | This is the exact drift AC1's finding describes. A later card wraps `setup`, `createOrders` or `eraseUser` in `orders/index.ts`. The web runs the wrapper and the worker runs `server.ts`'s, so the two processes' tables or guards drift apart, and no test fails. Only map rule 1 ("the index ... adds only screens"), checked at review, guards it. There is no failure today, so this is Medium, not High. |
| 2 | Low | projects/ebook-generator/architecture/module-map.md:58 (row 7) | Row 7 still says the server entry is "planned, not yet built, by `p6-f02-05a-order-draft-kept.m2-worker-orders-index`". The map's own convention names a card in review by its branch head (87a0d16) and a merged card as built. The file is outside this card's `modules:`. | After the merge, a planner reading row 7 believes `orders/server.ts` does not exist. For example, the `account-closure` queue card, choosing an entry under rule 1, could schedule it or wait for it. Opening the code fixes this in a minute. **This is a follow-up:** file a Low card in todo/ (review-loop §Follow-up cards) or fold it into the next map-sync pass. It does not block this card. |

Notes:
- Tier full (xhigh) matches; pre-review.sh --tests OK at 87a0d16 on base a4733c3; 19 card test files pass; CI 52841515530 Success; tests-first e91921d.
- Web app unchanged: server.ts holds exactly the four lines removed from index.ts; same exports, same object identities; setup() once per process; orders/* otherwise untouched.
- Mutants: NATIVE_FILE back to orders.ts caught; .tsx export from server.ts caught; dropped eraseUser/parseForm/setup caught; unimported types uncaught as before (not a finding).
- Recording hook only calls nextResolve; cannot mask a failure.
````

- Round 1 folds (coordinator exception to rule 6, 2026-12-31): M1 folded test-first, `test/worker-entry.test.ts` `p6-f02-05a.m2 AC1` (app commit `d2151ca`): loads `orders/index.ts` and `orders/server.ts` under the ADR 0010 hook, as the web does, and asserts `setup`, `createOrders`, `eraseUser` and `parseForm` are the same functions; it fails under the reviewer's mutant 4 (`AssertionError: orders/index.ts's setup is not orders/server.ts's`) and passes on the code. L2 folded (coordinator exception, a doc line outside `modules:` for this closure only): `architecture/module-map.md` row 7 now says the server entry is built by this card; the file stays at 300 lines; `any-tool.sh` exit 0.
- Closure: Passed (round 1 `VERDICT: PASS`, M1 and L2 folded under a coordinator exception to rule 6), 2026-12-31. Merged by `merge-card.sh` (`FACTORY_MERGE_INSTALL='npm ci --offline'`, `--ci`) as `1f02336` on the app's master, branch head `7f01bb0`. coordinator 2026-12-31: narrow merge suite; full suite green on GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/52857818268 (`7f01bb0`, Success, 1311 tests, 1191 pass, 0 fail, 120 skipped). Merge suite: `test/worker-entry.test.ts`, 25 of 25.

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-8ed7bbeb: filed at the closure of `p6-f02-05a-order-draft-kept.m1-gathered` (round 1 PASS, finding 1 Medium), coordinator decision. Not claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-8ed7bbeb: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-8ed7bbeb (implementer): **stopped under the card's own stop rule; released to todo/ for a re-cut, no app commit.** Checked on `origin/master` `f9a2b3e`: `node -e "import('./src/modules/orders/index.ts')"` fails `ERR_UNKNOWN_FILE_EXTENSION ".tsx"` (`order-form-screen.tsx`), so Node with no `.tsx` hook cannot load the index while it re-exports the screens. Every fix inside `modules:` is closed: (1) a hook in `src/worker` that transpiles or stubs `.tsx` is what AC2 rules out ("no `.tsx` hook"), and transpiling would put `typescript` (a devDependency, ADR 0010 test tooling) on the worker's run path, which needs an ADR; (2) taking `OrderFormScreen`, `OrderScreen`, `GoOn`, `MakeBook` out of `orders/index.ts` changes the public interface (map rule 7) and breaks importers outside `modules:` (`src/app/new/page.tsx:3`, `src/app/orders/[orderId]/page.tsx:3`, `test/orders-draft.test.ts:61`, `test/tsx-modules.test.ts:8,12`, `test/orders-local-make.test.ts:22`), and the screens would need another public entry, a new file under `src/modules/orders/`; (3) a `.tsx`-free server entry is a new file under `src/modules/orders/` and, as a second entry, a rule-1 change in `architecture/module-map.md`. (2) and (3) are the card's stop conditions. Suggested re-cut (planner's call): modules `ebook-app/src/modules/orders/server.ts` (new: re-exports the `.ts` part of the index, `createOrders`, `eraseUser`, `setup`, `parseForm` and the types), `ebook-app/src/modules/orders/index.ts` (re-exports `./server.ts` plus the screens, so web and worker share one `setup`), `ebook-app/src/instrumentation.ts` (`NATIVE_FILE` names `orders/server.ts`), `ebook-app/src/worker`, `ebook-app/test/worker-entry.test.ts`, with a map change first (rule 1: a module whose index re-exports `.tsx` screens may have one `server.ts`, its `.tsx`-free subset, which Node-only processes import; rule 10 and the `orders` row updated). ACs AC1-AC3 can stand as written. Worktree and branch `card/p6-f02-05a-order-draft-kept.m2-worker-orders-index` removed, unpushed, no commit on it.
- 2026-12-31 s-Prashants-MacBook-Pro-8ed7bbeb: released to todo/. stop rule: fix needs a new file under src/modules/orders (server entry) and a map rule-1 change; re-cut needed, see handoff log
- 2026-12-31 planner: **re-cut** (the implementer's suggested re-cut, owner-delegated 2026-12-31: recommended option). The map change goes first, in the new card `p6-f02-05a-order-draft-kept.m2a-server-entry-map-rule` (architect, `reviewer-architecture`, modules `[projects/ebook-generator/architecture/module-map.md]`: rule 1 allows one `.tsx`-free `server.ts` that Node-only processes import, rule 10 and the `orders` row updated); this card's `depends_on` gains it. `modules:` now `[ebook-app/src/modules/orders/server.ts, ebook-app/src/modules/orders/index.ts, ebook-app/src/instrumentation.ts, ebook-app/src/worker, ebook-app/test/worker-entry.test.ts]`. The stop condition on a new file under `src/modules/orders/` and on a rule-1 change is removed for `server.ts`, kept for any other file. `depends_on` also gains `p6-f02-01-order-form.m2-gathered`, in progress and holding `ebook-app/src/modules/orders`, which covers both orders files (claim-protocol §Module exclusivity). AC1-AC3 unchanged. Not claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-8ed7bbeb: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-8ed7bbeb: pre-review at `87a0d16`: OK, all checks passed; the card's tests 19 pass, 0 fail; review tier full (effort xhigh).
- 2026-12-31 s-Prashants-MacBook-Pro-8ed7bbeb (implementer): test-first: `e91921d` adds `test/worker-entry.test.ts:150`, which failed on origin/master's code with `the worker's start-up did not reach orders through its server.ts: ... orders/orders.ts ...`; `87a0d16` adds `src/modules/orders/server.ts`, makes `orders/index.ts` re-export it (`export *`) beside the screens, and points `NATIVE_FILE` at it. No other file under `src/modules/orders/` changed, no ui-kit change, no importer of `orders/index.ts` changed, no `.tsx` hook on the worker's path. Residual for the closer: module-map row 7 still says the server entry is "planned, not yet built, by" this card; `module-map.md` is outside this card's `modules:`, so it is left for the closure or a map pass.
- 2026-12-31 s-Prashants-MacBook-Pro-8ed7bbeb: released to review/ (round 1). round 1: AC1-AC3 test-first; card tests 19/19 pass; CI Success https://github.com/kindimelokids/ebook-app/actions/runs/52841515530 on 87a0d16; tier full (xhigh)
- 2026-12-31 s-Prashants-MacBook-Pro-8ed7bbeb (implementer): closure stopped after 4 merge attempts (the coordinator's limit); card stays in review/ with round 1 PASS, M1 and L2 folded, not merged. Attempts 1-3 (CI Success on `08e860f` run 52848808389, `f9184e7` run 52851318619, `8d310b4` run 52853852219): `merge-card.sh --ci` exit 5 each time, master moved during the narrow suite ("not the tree CI tested"), nothing pushed. Attempt 4: branch head `d7713356` (origin/master `0ec8de6` merged in), CI https://github.com/kindimelokids/ebook-app/actions/runs/52856190998 Failure, 1304 tests, 1 fail: `test/pg-shared.test.ts` "Low 1 (flake): a peer that read no error just before the owner wrote it and exited still gets the start's error" (a file this card does not touch); no merge-card run. Master has since moved to `169d1f0`. Next closer: merge origin/master into the branch, push, CI Success, merge-card at once.
- 2026-12-31 s-Prashants-MacBook-Pro-8ed7bbeb: released to done/. round 1 PASS; M1 and L2 folded
