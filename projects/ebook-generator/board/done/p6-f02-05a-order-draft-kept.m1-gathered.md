---
id: p6-f02-05a-order-draft-kept.m1-gathered
title: "Start-up that does not depend on the working folder or orders' internals, a guarded graceful stop, and no edge-runtime warnings"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/instrumentation.ts, ebook-app/src/modules/orders, ebook-app/test/helpers/server.ts, ebook-app/test/server-helper.test.ts, ebook-app/test/start-up-database-app.test.ts, ebook-app/test/start-up-database.test.ts, ebook-app/test/instrumentation.test.ts]
depends_on: [p6-f02-05a-order-draft-kept.f1-language-cas-proven, p6-f02-17-local-order-makes-the-book]
milestone: side
repo: ebook-app
created: 2026-12-29
claimed_by: s-Prashants-MacBook-Pro-8ed7bbeb
claimed_at: 2026-12-30T23:19:12+0530
branch: card/p6-f02-05a-order-draft-kept.m1-gathered
review_round: 1
review_lines: 1
---

# p6-f02-05a-order-draft-kept.m1-gathered — Start-up robustness gathered from round 1

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered: the Mediums 2-4 of `p6-f02-05a-order-draft-kept` round 1 (FAIL on High 1, fixed in that card), verbatim from
that card's §Review, plus the edge-runtime warnings that `p6-f02-migrations-path-bundles` leaves to the card that holds
`src/instrumentation.ts` (dated note, 2026-12-29).

## Acceptance criteria

- [ ] AC1 — Medium 2: `src/instrumentation.ts:102-105`. `register` builds module paths from `process.cwd()`, and the default `LOCAL_PG_DIR` also resolves against cwd. Concrete failure: "Ran `next start <appdir>` from the parent folder: `ERR_MODULE_NOT_FOUND …/p205ar/src/modules/db/index.ts`. The server stayed up and answered 500 to every request. `npm run` from the app root works."
- [ ] AC2 — Medium 3: `src/instrumentation.ts:105`. Start-up imports `orders/orders.ts` instead of `orders/index.ts` (map rule 1: only `index.ts`). The reason is that the index re-exports a `.tsx` screen that Node cannot load natively. Concrete failure: "No failure today. If a later card makes `index.ts`'s `setup` do more, or moves it, start-up silently skips that or breaks. The `.tsx` re-export is the root cause."
- [ ] AC3 — Medium 4: `test/helpers/server.ts:52-60, 69-73`. No test guards the graceful SIGINT/SIGTERM-then-wait before SIGKILL. The tests assert only that the folder is gone and the port is closed, and both still hold under an immediate SIGKILL. Concrete failure: "Changing this back to an immediate SIGKILL passes the suite but leaks one SysV segment per app (32 max on macOS). After that, no Postgres starts for anyone." The test must not leak a segment: it asserts that the graceful signal was sent first (a spy, or the child's exit signal), and never runs a real SIGKILL on a Postgres.
- [ ] AC4 — Note of 2026-12-29 (`p6-f02-migrations-path-bundles` Out of scope): `next build` and `next dev` show 4 edge-runtime warnings for `src/instrumentation.ts` (`node:fs`, `node:path`, `node:url`, `node:process` loaded in the edge build). This card owns them: the build and a `next dev` start show none, and `register` still starts the database under `next dev` and `next start` (Next's way: the Node-only code in a second file that only the Node runtime imports).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `board/*/p6-f02-05a-order-draft-kept.md` §Review (round 1) and §Handoff log | the verdict these rows come from |
| `ebook-app/src/instrumentation.ts`, `ebook-app/src/modules/orders/` | what changes |
| `ebook-app/test/helpers/server.ts`, `ebook-app/test/start-up-database-app.test.ts` | AC3 |

## Out of scope

- The migrations path in `metering`, `catalog`, `content-policy` (`p6-f02-migrations-path-bundles`).
- Any real SIGKILL of a Postgres, and `ipcrm`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-30, 1 item fixed (the AC3 exit-hook test counted a zombie as alive on Linux CI; it now counts running processes by `ps`).
- Full suite: GitHub Actions run https://github.com/kindimelokids/ebook-app/actions/runs/52811095590 on `f17640b`: Success, tests 1152, pass 1040, fail 0, skipped 112 (tests/PENDING suites).
- Red first (78ca769 against base c6cbc2b): AC1 `ERR_MODULE_NOT_FOUND …/ebook-cwd-*/src/modules/db/index.ts` (register and `next dev` from another folder) and the refusal naming `<cwd>/.tmp/postgres`; AC2 `orders was not reached through its index.ts: … orders/orders.ts …`; AC4 the build printed the 4 `node:fs`/`node:path`/`node:url`/`node:process` Edge Runtime warnings.
- AC3 mutants (the spy turns any SIGKILL into SIGINT, so no Postgres was SIGKILLed): `stop()` sending SIGKILL first, and the exit hook sending SIGKILL first, each fail both AC3 tests ("the first signal was SIGKILL, not a graceful one").
- AC4: the `=== 'edge'` test with the Node code in its `else` (`databaseUrl`) or after its `return` (`register`) is what the bundler folds; `!== 'edge'`, or a `throw` with no `else`, still printed the warnings (hand builds). No second file: the worker imports `databaseUrl` from `src/instrumentation.ts`, and a second file would be outside `modules:`.

<!-- pre-review.sh: begin. Written by pre-review.sh --write; fill every ? by hand -->
- pre-review p6-f02-05a-order-draft-kept.m1-gathered at `f17640b` (base `fb9681f`), 2026-12-30: OK, all checks passed. Review tier: light (effort medium): 89 changed source lines (at most 200), no payment, refund, deletion, auth or migration path.
  The card's tests (`pre-review.sh --tests`): 16 file(s), 16 pass, 0 fail: `test/agents-md-untouched.test.ts` pass, `test/instrumentation.test.ts` pass, `test/order-form-app.test.ts` pass, `test/orders-draft.test.ts` pass, `test/orders-form-complete.test.ts` pass, `test/orders-form.test.ts` pass, `test/orders-local-make.test.ts` pass, `test/orders-not-offered-yet.test.ts` pass, `test/orders-topic-refusal.test.ts` pass, `test/rendered-words.test.ts` pass, `test/server-helper.test.ts` pass, `test/start-up-database-app.test.ts` pass, `test/start-up-database.test.ts` pass, `test/startup-refusal.test.ts` pass, `test/tsx-modules.test.ts` pass, `test/worker-entry.test.ts` pass.

  | AC | Evidence (file:line or command) | Met? |
  |---|---|---|
  | AC1 | `test/start-up-database-app.test.ts:177` p6-f02-05a.m1 AC1, AC4: next dev, run from another folder, starts the database and sets up the modules, with no Edge Runtime warning (pass, 78ca769); `test/start-up-database-app.test.ts:181` p6-f02-05a.m1 AC1, AC4: next build and next start, run from another folder, start the database and set up the modules, with no Edge Runtime warning (pass, 78ca769); `test/start-up-database.test.ts:170` p6-f02-05a.m1 AC1: LOCAL_PG_DIR, the default one or a relative one, is in the app's folder, whatever the working folder (pass, 78ca769); `test/start-up-database.test.ts:186` p6-f02-05a.m1 AC1: start-up finds the modules in the app's folder, whatever the working folder (pass, 78ca769) | yes |
  | AC2 | `test/start-up-database.test.ts:199` p6-f02-05a.m1 AC2: start-up reaches every module through its index.ts only, orders included (pass, 78ca769) | yes |
  | AC3 | `test/server-helper.test.ts:49` p6-f02-05a.m1 AC3: stop() ends the group gracefully first, and sends no SIGKILL while any of it is alive (pass, 78ca769); `test/server-helper.test.ts:71` p6-f02-05a.m1 AC3: a server nobody stopped is ended gracefully first when the run ends, with no SIGKILL while any of it is alive (pass, 78ca769) | yes |
  | AC4 | `test/start-up-database-app.test.ts:177` p6-f02-05a.m1 AC1, AC4: next dev, run from another folder, starts the database and sets up the modules, with no Edge Runtime warning (pass, 78ca769); `test/start-up-database-app.test.ts:181` p6-f02-05a.m1 AC1, AC4: next build and next start, run from another folder, start the database and set up the modules, with no Edge Runtime warning (pass, 78ca769) | yes |

  ```
  pre-review p6-f02-05a-order-draft-kept.m1-gathered: origin/master...HEAD in /Users/prashantkumar/projects/ebook/ebook-app-wt/knowledge-repo-p4-41/p6-f02-05a-order-draft-kept.m1-gathered
  PASS (a) every changed file is under a declared module
  PASS (b) no relative new URL with import.meta.url under src/
  PASS (c) a test-only commit (78ca769) precedes the first commit that touches src/ (475b5d3)
  PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
  PASS (e) the working tree is clean
  TESTS (t) 16 test file(s) are this card's: test/agents-md-untouched.test.ts test/instrumentation.test.ts test/order-form-app.test.ts test/orders-draft.test.ts test/orders-form-complete.test.ts test/orders-form.test.ts test/orders-local-make.test.ts test/orders-not-offered-yet.test.ts test/orders-topic-refusal.test.ts test/rendered-words.test.ts test/server-helper.test.ts test/start-up-database-app.test.ts test/start-up-database.test.ts test/startup-refusal.test.ts test/tsx-modules.test.ts test/worker-entry.test.ts
  TESTS (t) skipped, under a directory tests/PENDING lists: tests/f03-generation/startup.test.ts
  PASS (t) test/agents-md-untouched.test.ts
  PASS (t) test/instrumentation.test.ts
  PASS (t) test/order-form-app.test.ts
  PASS (t) test/orders-draft.test.ts
  PASS (t) test/orders-form-complete.test.ts
  PASS (t) test/orders-form.test.ts
  PASS (t) test/orders-local-make.test.ts
  PASS (t) test/orders-not-offered-yet.test.ts
  PASS (t) test/orders-topic-refusal.test.ts
  PASS (t) test/rendered-words.test.ts
  PASS (t) test/server-helper.test.ts
  PASS (t) test/start-up-database-app.test.ts
  PASS (t) test/start-up-database.test.ts
  PASS (t) test/startup-refusal.test.ts
  PASS (t) test/tsx-modules.test.ts
  PASS (t) test/worker-entry.test.ts
  REVIEW light (effort medium): 89 changed source lines (at most 200), no payment, refund, deletion, auth or migration path
  OK pre-review p6-f02-05a-order-draft-kept.m1-gathered: all checks passed
  ```
<!-- pre-review.sh: end -->

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `medium`.
- Round 1: PASS, 2026-12-31 (fresh `reviewer-code`), verbatim:

  ````
  VERDICT: PASS

  | # | Severity | File:line | Finding | Concrete failure |
  |---|----------|-----------|---------|------------------|
  | 1 | Medium | `ebook-app/src/instrumentation.ts` (`NATIVE_FILE`, called through `setUpModules`) and `src/worker/index.ts:79` | The worker's start-up still loads `orders/orders.ts` instead of `orders/index.ts`, which breaks map rule 1 for the worker. AC2 as written cites `register` (`:105`), and `register` now goes through `orders/index.ts`, so AC2 is met. The open part is written down only in the handoff log and in the `NATIVE_FILE` doc comment. No follow-up card exists for it. | No failure today: `orders/index.ts` re-exports `setup` from `orders.ts`, so both processes run the same function. If a later card wraps or moves `setup` in `orders/index.ts`, the web process picks up the change and the worker silently does not, and the two processes' tables or guards drift apart. The root cause (the index re-exports `.tsx` screens, and the worker's Node has no `.tsx` hook) is in `src/worker` or in the orders screens' exports, and both are outside this card's `modules:`. Under `review-loop.md` §Follow-up cards this needs a follow-up card in `todo/` citing `Source: review of p6-f02-05a-order-draft-kept.m1-gathered round 1`. A line in the handoff log does not count as recording it. |

  Notes:
  - Light tier (89 changed source lines). `pre-review.sh --tests` exit 0; 17 test files pass; `tests/f03-generation/startup.test.ts` skipped as PENDING.
  - AC1 met: `LOCAL_PG_DIR` resolves against the app folder, confirmed in the Turbopack bundle.
  - AC2 met for `register` (test :199); the worker part needs a follow-up card (#1).
  - AC3 met: both SIGKILL-first mutants fail their tests (spy turns SIGKILL into SIGINT; no Postgres SIGKILLed).
  - AC4 met: no Edge Runtime warning in a hand build; dev and built app tests assert none.
  ````

- Closure: Passed (round 1 `VERDICT: PASS`, one Medium filed as `todo/p6-f02-05a-order-draft-kept.m2-worker-orders-index`), 2026-12-31. Merged by `merge-card.sh` (`FACTORY_MERGE_INSTALL='npm ci --offline'`, `--tested aa06298`) as `f9a2b3e` on the app's master, branch head `aa06298`. coordinator 2026-12-31: narrow merge suite; full suite green on GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/52817280951 (`aa06298`, Success, 1202 tests, 1090 pass, 0 fail, 112 skipped). Merge suite: `npx tsc --noEmit` and `test/start-up-database.test.ts`, `test/server-helper.test.ts`, `test/start-up-database-app.test.ts`, 22 of 22.

## Handoff log

- 2026-12-29: written from `p6-f02-05a-order-draft-kept` round 1, Mediums 2-4, and the edge-warnings note of `p6-f02-migrations-path-bundles`. Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-speedup-milestones` AC1): `ebook-app/test` in `modules:` replaced by the exact test files this card creates or edits, so cards on other test files can run beside it (`claim.sh` compares exact strings). A test file or helper not in `modules:` is an undeclared module: claim-protocol §Module exclusivity. No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-replan-milestones-a-f`): `milestone: side`. `depends_on` adds `p6-f02-17-local-order-makes-the-book`, the last A card on `orders` (after `p6-f03-17` on `src/instrumentation.ts`), so this hardening runs after A on them (collision check, `plans/milestones.md` §A); its findings do not change A's behaviour. No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-8ed7bbeb: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-8ed7bbeb: pre-review at `f17640b`: OK, all checks passed; the card's tests 16 pass, 0 fail; review tier light (effort medium).
- 2026-12-30 s-Prashants-MacBook-Pro-8ed7bbeb (implementer): AC1-AC4 done on `card/p6-f02-05a-order-draft-kept.m1-gathered` (app repo, head `f17640b`, base `c6cbc2b`), tests first (`78ca769`). `register` imports `db` and each setup module through its `index.ts` (`orders` included), so Next bundles them together with one `db`, and no path depends on the working folder; `LOCAL_PG_DIR` (default or relative) resolves against the app's folder. `SETUP_MODULES` now holds module names; `setUpModules` gives the worker's loader each module's file. `startApp` takes `{cwd}` and exposes `log()`. Found and not fixed (outside `modules:`): the worker (`src/worker/index.ts`, Node with no `.tsx` hook) still loads `orders/orders.ts` through `setUpModules`, because `orders/index.ts` re-exports `.tsx` screens that import `ui-kit`'s `.tsx`; the root cause (map rule 1 for the worker) needs a card on `src/worker` or the screens' exports. `tests/f03-generation/startup.test.ts` (PENDING): the worker-entry test fails the same way on master; this diff does not change it. No paid call, no SIGKILL of a Postgres, no `ipcrm`.
- 2026-12-30 s-Prashants-MacBook-Pro-8ed7bbeb: released to review/ (round 1), claimed as 's-Prashants-MacBook-Pro-8ed7bbeb'. AC1-AC4 done test-first; card tests 16/16 pass; CI full suite Success https://github.com/kindimelokids/ebook-app/actions/runs/52811095590 on f17640b
- 2026-12-31 s-Prashants-MacBook-Pro-8ed7bbeb: round 1 PASS recorded; finding 1 (Medium) filed as `todo/p6-f02-05a-order-draft-kept.m2-worker-orders-index` (coordinator decision).
- 2026-12-31 s-Prashants-MacBook-Pro-8ed7bbeb: released to done/, claimed as 's-Prashants-MacBook-Pro-8ed7bbeb'. round 1 PASS; 1 follow-up
