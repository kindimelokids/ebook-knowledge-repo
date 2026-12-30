---
id: p6-f02-17-local-order-makes-the-book.m2-gathered
title: "Local order: two live copies of composition.ts, AC2's short wait, recheckOnce's accepted race, the translate=no skip"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/app/composition.ts, ebook-app/test/orders-local-make.test.ts, ebook-app/src/modules/orders, ebook-app/test/helpers/rendered.ts]
depends_on: [p6-f02-17-local-order-makes-the-book.m1-gathered]
milestone: A
repo: ebook-app
severity: Medium
source: review of p6-f02-17-local-order-makes-the-book.m1-gathered round 1, 2026-12-30 (findings 2-5)
claimed_by: s-Prashants-MacBook-Pro-29c28627
claimed_at: 2026-12-30T17:37:42+0530
branch: card/p6-f02-17-local-order-makes-the-book.m2-gathered
created: 2026-12-30
review_round: 1
review_lines: 1
---

# p6-f02-17-local-order-makes-the-book.m2-gathered — Local order: review leftovers of m1

## INDEX
1. [Coordinator note](#coordinator-note)
2. [Goal](#goal)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Coordinator note

**AC1 (finding 2) goes first.** It is a latent "Make my book" failure after the first download: in the built app the PDF
route and the pages each have their own live copy of `composition.ts`, so the first download stops the pages' web `jobs`
instance, which "Make my book" goes on using. Nothing fails today only because pg-boss `send` still works after `stop`.
Schedule this card ahead of the other milestone A cards that touch `composition.ts`.

## Goal

Gathered follow-up (`review-loop.md` §Follow-up cards). Source: review of `p6-f02-17-local-order-makes-the-book.m1-gathered`
round 1 (FAIL), findings 2-5, verbatim on its card's §Review. Finding 1 (High) was fixed in that card's round 1 fix.

## Acceptance criteria

Each AC gets a test named after it that fails before the change and passes after it.

- [x] AC1 — Finding 2 (Medium), verbatim:

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 2 | Medium | src/app/composition.ts:25-37 (comment: "One copy of this file is live at a time (the app's routes share it)") | That premise is false in the built app. `next build` (Turbopack) gives the PDF route its own runtime, `.next/server/chunks/[turbopack]_runtime.js`, with its own copy of composition.ts (module 5079). Pages and the server actions (`server-reference-manifest.json`, worker `app/new/page`) use `chunks/ssr/[turbopack]_runtime.js`, with module 10844. `globalThis` is shared between them. | In `npm run start:local` (I expect `next dev` too; not run): render /new so the pages copy composes, then make the first download from `/library/versions/<id>/screen.pdf`. Loading the route's copy stops the pages' live web `jobs` instance, and /new's "Make my book" goes on using it. I found no user-visible failure today. On a scratch copy, `generation.start` on a stopped web `jobs` still enqueued: a job row was created, because pg-boss `send` uses the caller's db and its cached queue. This is latent: if pg-boss refuses `send` after `stop`, or the web's `jobs` takes on a periodic duty, every "Make my book" after the first download would fail until restart. |

- [x] AC2 — Finding 3 (Medium), verbatim:

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 3 | Medium | test/orders-local-make.test.ts (`m1 AC2`, the 1.5 s wait) and src/modules/jobs/adapters/pg-boss/index.ts:108 | The half of the test claiming "no web process runs an attempt" waits 1.5 s. The adapter polls every `pollingIntervalSeconds ?? 2` seconds. | If `jobs` later ran handlers for the `web` role, the job could still be `running` with no attempt after 1.5 s, so the guard would miss the very regression finding 2 describes. The `Object.keys(web.generation)` half is sound, and the card's AC2 explicitly allows the narrower fix. |

- [x] AC3 — Finding 4 (Low), verbatim:

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 4 | Low | src/modules/orders/orders.ts:233-236 (`recheckOnce`) | The re-read reuses the kept outcome only when `state === 'open'`. | Request B reads the row before A keeps its outcome. B's `decide`/`tiers()` then finishes after A's run has settled and A's tx has accepted the order. B starts a new run, sees `accepted`, and makes a second paid `checkTopic` before its tx answers `{orderId}`. The window is a few milliseconds and the cost is the same as the original Low. |

- [x] AC4 — Finding 5 (Low), verbatim:

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 5 | Low | test/helpers/rendered.ts:35 | The narrowed skip still passes any marked token that contains `/` or `_`. | `<code translate="no">and/or</code>` would be skipped by the "no English" check. Only `AI_LIVE=on` and `.env.local` are marked in src (order-form.tsx:34-41), so nothing passes today. |

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `board/done/p6-f02-17-local-order-makes-the-book.m1-gathered.md` §Review, §Handoff log | the findings in context; AC5's design and its test seam |
| `architecture/module-map.md` §Modules (rows `orders`, `generation`, `jobs`, `app`) | interfaces |
| `ebook-app/src/app/composition.ts`, `ebook-app/src/modules/orders/orders.ts`, `ebook-app/test/helpers/rendered.ts` | the code the findings name |

## Out of scope

- A change in `jobs` (for example to make `send` refuse after `stop`): `jobs` is not this card's module. If AC1's fix
  needs one, record it in the handoff log and release to `todo/` for a re-cut.
- The module map's update (see `done/p6-f02-17-local-order-makes-the-book.m1-gathered.md` §Note for the architect).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (implementation card) on 2026-12-30, 1 item fixed (AC2's
  first signals, a failed attempt and the job's status, missed an attempt that crashes on the web's throwing parts: the mutant passed;
  the test now reads the queue entry's state).

Branch `card/p6-f02-17-local-order-makes-the-book.m2-gathered`, head `e3bfb63`, on origin/master `8e93e16`. Line numbers are of
that head. Each "before" run is the test's own commit (tests first), or a mutant run in the worktree and restored with `git checkout`.

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 (finding 2) | `src/app/composition.ts:26-39,119,123`: kept compositions are a `WeakMap` on `globalThis` keyed by the copy's `db` `connect`; a copy stops only the one kept for its own `db` (a dev reload shares it), never a live copy on another `db` (the PDF route's runtime beside the pages'). Test `m2 AC1` (`test/orders-local-make.test.ts:923`) loads `composition.ts?runtime=pages` and `?runtime=route`, each a full copy of `src/` with its own `db` (resolve hook at `:904`, packages shared), then a dev reload of each. Before (`e05ac5c`): `loading the PDF route's copy stopped the pages' composition`, 1 !== 0. After: ✔ (3.1 s). `m1 AC5` still ✔ (9.3 s) | Yes |
| AC2 (finding 3) | `test/orders-local-make.test.ts:774-816` (`m1 AC2, m2 AC2`): waits `RUNNER_WAIT_MS` = 3 polls of 2 s, asserts the queue entry is still `created`, then a `worker` `jobs` on the same throwing parts takes the same entry up within the same wait (the wait proves itself). Mutant `role: 'worker'` in `composeFor`: the m1 test passed (✔ 6.0 s, it missed it); the new one fails `the web took up the queue entry: it ran an attempt`. Real code ✔ (12.3 s) | Yes |
| AC3 (finding 4) | `src/modules/orders/orders.ts:237,275`: `recheckOnce`'s re-read answers null for an order no longer open, or gone, and checks nothing; `makeLocally`'s transaction answers it (`{orderId}` or not-found). Test `m2 AC3` (`:975`) holds the late request in `decide`'s first catalog read, lets the other accept, then lets it go. Before (`fdad0f9`): `a second paid check was made for an order already accepted` (two checks). After: ✔; `m1 AC4` both ✔ | Yes |
| AC4 (finding 5) | `test/helpers/rendered.ts:24-28,46`: `TYPED_NAME` (a setting `name=value`, a capitals name with `_`, a path from `/`, `./`, `../`, `~/`, a dotfile) and `COLLECT_SEEN` uses it. Test `m2 AC4` (`:1011`): `and/or`, `yes/no`, `either_or`, `Un_marked` are words; `AI_LIVE=on`, `.env.local`, `/sign-in`, `DATABASE_URL` are names; the page check embeds the rule. Before (`49af68f`): no rule exported; mutant with the old regex as `TYPED_NAME`: fails on `"and/or" is words`. After: ✔. `rendered-words.test.ts` Chrome self-test (`the check collects every way...`): ✔ (28.3 s) | Yes |

- `npx tsc --noEmit`: exit 0.
- In-process, empty AI keys: `node --import ./test/helpers/tsx-register.ts --test --test-concurrency=1 --test-skip-pattern "on the local app|page shows the stage|a ready order.s page links|order answers as not found|at 360 px" test/orders-local-make.test.ts test/library-download-local.test.ts`: 44 of 44 pass.
- Full suite, `tsc` and build on GitHub Actions: run https://github.com/kindimelokids/ebook-app/actions/runs/52749641891 (job 163263082967), head `e3bfb63`, `completed success`: steps Type check, Test (the full `npm test`, empty AI keys) and Build all `success`, 12:26-12:33Z. Pass and fail counts are in the log only, which needs a login (`.github/README-ci.md`); the runner skips what that README lists (real Typst, the schema copy, `tests/PENDING` suites). `npm test` was not run on this Mac.
- `factory/scripts/pre-review.sh`:

```
PASS (a) every changed file is under a declared module
PASS (b) no relative new URL with import.meta.url under src/
PASS (c) a test-only commit precedes the first commit that touches src/
PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
PASS (e) the working tree is clean
OK pre-review p6-f02-17-local-order-makes-the-book.m2-gathered: all checks passed
```

## Review

- Reviewer agent: `reviewer-code`
- Closure: Passed (round 1 `VERDICT: PASS`, two Lows), 2026-12-30. Lows 1-2 to `p6-f02-17-local-order-makes-the-book.m3-gathered`. Merged by `merge-card.sh` as `3b47667` on the app's master (narrow suite: `tsc` and the in-process tests of `test/orders-local-make.test.ts`, Chrome page tests skipped, 36 of 36; full suite green on GitHub run 52749641891 at `e3bfb63`).

- Round 1:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | test/orders-local-make.test.ts:774, 794-810 (RUNNER_WAIT_MS, "the wait is long enough") | The worker half does not show that the wait covers a polling interval. A newly started pg-boss worker makes its first fetch when it starts, so it takes the entry within milliseconds whatever the interval is. All it shows is that the entry can be taken (good: no future `startAfter`). It does not show that 6 s covers 3 polls. Today the wait is sound: the default is 2 s and the wait is 6 s. | On a scratch copy I applied the role mutant (`role: 'worker'` in composeFor) and also changed the adapter's `pollingIntervalSeconds ?? 2` to `?? 10`. The test still passes (✔ 8.3 s): the web's runner registered before the send, so its next poll comes at 10 s and the regression goes unseen. The worker half also passes. This needs a change to `jobs` as well, so it is Low. |
| 2 | Low | src/app/composition.ts:27-33 (comment) and the handoff log ("an edit under src/modules/db") | The recorded limitation ("a dev reload that also loads db again leaves the old composition running") happens more often than the handoff log says. In Next 16.5.3, editing any `.env*` file sets `reloadAfterInvalidation: envFileChange`, which runs `clearRequireCache(..., {force: true})` and `__next__clear_chunk_cache__` (node_modules/next/dist/server/dev/hot-reloader-turbopack.js:1692-1700, setup-dev-bundler.js:816). That re-evaluates every server module, `db` included. The same happens on server-HMR `recover`. | Under `npm run dev`, someone edits `.env.local`, which is the file the order form tells them to use for `AI_LIVE=on`. The new copy finds nothing under its new `connect`, so the old web PgBoss is never stopped. Its timers keep running on the orphaned pool until restart: a queue-cache query every 60 s and a registrar heartbeat every 30 s, plus one more instance per edit. m1's single slot used to stop it. This is dev only and takes no entries (a `web` role registers no `work`, adapter:192). It is recorded in general terms, so Low. |

Notes:
- Tests first: each m2 test fails at its own test commit with the missing behaviour's message and passes at head e3bfb63.
- At head: `tsc` exit 0; `test/orders-local-make.test.ts` 36/36; m1 AC2 and m2 AC1/AC3/AC4 passed 3 more times in a row; the Chrome self-test passes.
- AC1: a scratch `next build` shows separate copies of `db` and composition.ts for the route and the pages, so the route cannot stop the pages' composition.
- AC3: only non-open or missing orders skip the check; open orders take the same path as before.
- Not a chain card; only declared modules touched. CI run 52749641891 success at e3bfb63.
- Side note: with `--test-name-pattern`, the file's `after` hook throws "Cannot read properties of undefined (reading 'stop')"; this happens at base 8e93e16 too.
````

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-29c28627 (fixer of `p6-f02-17-local-order-makes-the-book.m1-gathered` round 1,
  coordinator's word): seeded from round 1's findings 2-5. Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-29c28627: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-29c28627 (implementer), decisions and residue:
  - AC1: the kept composition is keyed by the identity of `db`'s `connect`, so "the same copy, reloaded" means "the same `db`". A
    bundler runtime has its own copy of every app module, `db` included (`composition.ts`'s comment on `composition()` said so
    already), and a dev reload of a file `db` does not import shares it. A dev reload that also loads `db` again (an edit under
    `src/modules/db`) leaves the old composition running, as it already left the old `db`'s pool: `db` is not this card's. The
    test's separate runtime is a resolve hook in the test file (`?runtime=<name>` on every `src/` file a copy imports); the hook
    lives there, not in `test/helpers`, since only `rendered.ts` of the helpers is this card's. `next build`/`next start` were not
    run by hand for this: the test stands for the two runtimes the review found in `.next/server`.
  - AC2: `generation.start` records attempt 1 itself (`generation/job.ts:18`), and an attempt that crashes on a throwing part
    keeps no failure, so neither an attempt row nor `failure is not null` shows a web run: the queue entry's state does.
  - AC4: the test lives in `test/orders-local-make.test.ts` (the card's test file); `rendered-words.test.ts` is not this card's
    and is unchanged, its self-test passes on the new rule. A plain relative path (`src/app`) is now read as words; nothing in
    `src` marks one.
- 2026-12-30 s-Prashants-MacBook-Pro-29c28627: released to review/ (round 1). ready for review round 1; head e3bfb63, CI run 52749641891 success
- coordinator 2026-12-30: narrow merge suite; full suite green on GitHub run 52749641891
- 2026-12-30 s-Prashants-MacBook-Pro-29c28627: merged as `3b47667` by `merge-card.sh` (`FACTORY_MERGE_INSTALL='npm ci --offline'`, empty AI keys, suite `npx tsc --noEmit` and `test/orders-local-make.test.ts` with the Chrome page-test skip pattern of m1: 36 of 36), exit 0.
- 2026-12-30 s-Prashants-MacBook-Pro-29c28627: released to done/. round 1 PASS
