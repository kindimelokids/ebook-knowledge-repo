---
id: p6-f02-17-local-order-makes-the-book.m1-gathered
title: "Local order: owner check inside orders.order, web generation, translate=no rule, re-check under the lock, jobs stopped on reload"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/modules/orders, ebook-app/src/app/composition.ts, ebook-app/src/app/orders, ebook-app/test/orders-local-make.test.ts, ebook-app/test/helpers/rendered.ts, ebook-app/test/rendered-words.test.ts]
depends_on: []
milestone: side
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-29c28627
claimed_at: 2026-12-30T14:31:49+0530
branch: card/p6-f02-17-local-order-makes-the-book.m1-gathered
created: 2026-12-30
review_round: 2
review_lines: 1
---

# p6-f02-17-local-order-makes-the-book.m1-gathered — Local order: review leftovers

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered follow-up (`review-loop.md` §Follow-up cards). Source: review of `p6-f02-17-local-order-makes-the-book`
round 1 (PASS), findings 1-5, verbatim on its done card. Nothing in milestone A waits for it.

`modules:` holds `src/app/orders/[orderId]/page.tsx` beside `orders` and `src/app/composition.ts` because it is the one
caller of `orders.order`: finding 1's fix changes that call.

## Acceptance criteria

- [x] AC1 — Finding 1 (Medium), verbatim: "`orders.order(orderId)` returns any user's accepted order. Only
  `src/app/orders/[orderId]/page.tsx:28` checks whose it is. `draftOf` takes `{userId}` and checks this inside
  `orders`." Concrete failure: "No failure on this branch: the one caller compares `view.userId`, and the AC4 test gets
  404 with no topic shown. A later route that calls `orders.order` without that comparison would show another user's
  topic and stage." (`src/modules/orders/orders.ts:931-950` (`order`))
- [x] AC2 — Finding 2 (Low), verbatim: "The web builds `generation` with attempt functions that throw (`inTheWorker`),
  because `generation` has no interface that offers only `start` and `status`." Concrete failure: "No failure scenario
  identified. The jobs adapter (`jobs/adapters/pg-boss/index.ts:53,172,196`) calls `boss.work`, the give-up worker and
  the lost-entry sweep only when `role === 'worker'`, so the web never runs the handler. It would fail only if `jobs`
  later ran handlers or give-up for the `web` role: each attempt would end as `crash`." (`src/app/composition.ts:54-87`)
- [x] AC3 — Finding 3 (Low), verbatim: "The rendered-words check now skips a `translate="no"` element that holds one
  token with no space and at least one character that is not a letter or digit." Concrete failure: "Words would get
  through only if someone deliberately marks one, for example `<code translate="no">e-book</code>`; it would then pass
  the "no English on the Hindi page" check. The self-test (`rendered-words.test.ts:255-267`) shows that phrases,
  plain words, nested elements and unmarked names are still read." (`test/helpers/rendered.ts:32-41`)
- [x] AC4 — Finding 4 (Low), verbatim: "When the topic needs checking again, the check runs before the transaction and
  its row lock." Concrete failure: "Two "Make my book" requests at once, on an order whose topic was only checked by
  the stand-in, each call the live topic check: two paid calls, one book. The lock still means only one book and one
  job, as tested." (`src/modules/orders/orders.ts:897-905`)
- [x] AC5 — Finding 5 (Low), verbatim: "`stop()` on the web's `jobs` instance is only ever called by tests."
  Concrete failure: "Under `npm run dev`, each hot reload of `composition.ts` starts another pg-boss instance with its
  own pool, and the old one is never stopped. Connections pile up until the dev server restarts."
  (`src/app/composition.ts:88`)

Each AC gets a test named after it that fails before the change (AC2: a test that no web attempt can run, or the
interface the module map gives, whichever the fix takes).

## Note for the architect (not this card's work)

`architecture/module-map.md`'s `orders` row is behind (`known-issues-architecture-part2.md` §11): it lacks
`makeLocally`, `order`, `OrderView`, `MakeAnswer`, `TextAi`, the deps `library`, `generation`, `textAi`, and the kept
outcome's `checked_by`; the `app` row lacks `composeFor`, `textAiOf` and the route `/orders/[orderId]`; `languages`'
`LangInfo` gains `script`. The shapes are in the handoff log of `done/p6-f02-17-local-order-makes-the-book.md`. A code
card cannot hold `module-map.md`, so the update belongs to the architect's next card that holds it.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `board/done/p6-f02-17-local-order-makes-the-book.md` §Review, §Handoff log | the five findings, verbatim; the shapes |
| `architecture/module-map.md` §Modules (rows `orders`, `generation`, `jobs`, `app`) | interfaces |
| `ebook-app/src/modules/orders/orders.ts`, `ebook-app/src/app/composition.ts` | the code the findings name |

## Out of scope

- A start-and-status-only facade in `generation` itself: that is `generation`'s module, not this card's. If AC2 needs
  it, record it in the handoff log and release to `todo/` for a re-cut.
- The module map's update (above).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (implementation card) on 2026-12-30, 0 items fixed.

Branch `card/p6-f02-17-local-order-makes-the-book.m1-gathered`, head `0b091c1` (tests `6442415` first, then the code). `npm test`: 893 tests, 790 pass, 0 fail,
103 skipped (the real-Typst tests). `tsc --noEmit` clean. `npm run build` passes (the one warning, `node:url` in the edge runtime of
`instrumentation.ts`, is the file's own known one). `pre-review.sh`: all five checks PASS. Each new test failed on the code before the change.

Round 1 fix (High 1 only), head `501352d` (test-only commit on top of `0b091c1`): `tsc --noEmit` exit 0; the in-process tests of
`test/orders-local-make.test.ts` (the five Chrome page tests skipped by `--test-skip-pattern`), 33 of 33 pass. Full `npm test` and the page tests
not run (host load average about 900, by the coordinator's instruction). `pre-review.sh`:

```
PASS (a) every changed file is under a declared module
PASS (b) no relative new URL with import.meta.url under src/
PASS (c) a test-only commit precedes the first commit that touches src/
PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
PASS (e) the working tree is clean
OK pre-review p6-f02-17-local-order-makes-the-book.m1-gathered: all checks passed
```

| AC | Evidence | Met? |
|---|---|---|
| AC1 | `orders.order(orderId, {userId})` selects `and user_id = $2` (`src/modules/orders/orders.ts`, `order`); the page asks `orders.order(orderId, { userId: user.userId })` and compares nothing (`src/app/orders/[orderId]/page.tsx`). Tests `m1 AC1` (two): another user's order, an empty user and an unknown id give null; the page source asks as the user and has no `view.userId`. The existing AC3/AC4 page tests still pass (404 for another user's, redirect for an open order). | Yes |
| AC2 | `composeFor` builds orders on `{start, status}` only and returns that as `generation` (`src/app/composition.ts`); the web's attempt functions stay `inTheWorker`. Test `m1 AC2`: `Object.keys(web.generation)` is `['start','status']`, and a job started on the web with no worker stays `running` with no attempt recorded after 1.5 s. A facade in `generation` itself is out of scope, as the card says (see the handoff log). | Yes, within `app` |
| AC3 | `COLLECT_SEEN` skips a `translate="no"` single token only if it holds `=`, `_` or `/`, or is a dotfile (`.env.local`) (`test/helpers/rendered.ts`). Self-test in `test/rendered-words.test.ts` ("the check collects ..."): `e-book`, `cover-page`, `e.book`, `book.` are read; `/sign-in`, `AI_LIVE=on`, `.env.local` are skipped; phrases, plain words, nested elements and unmarked names are still read. The full "no English word on any page" test still passes on the real pages. | Yes |
| AC4 | `recheckOnce` in `orders.ts`: a live re-check for an order, topic and language runs once at a time in the process, a second ask joins it (after reading the row again), and the model call stays outside any `db.tx` (module map rule 9). Tests `m1 AC4` (two): two asks at once, the stand-in having cleared the topic, give one `checkTopic` call, one book, one job; the same with a refusing check: both refused, nothing made. The row lock still decides the one book (existing "two asks at once" test). | Yes, in one process; see the handoff log |
| AC5 | `composition.ts` keeps the last composition on `globalThis`; a copy of the file that loads while one is kept stops its `jobs` first. `connectDatabase` accepts a `db` the earlier copy already connected. Test `m1 AC5` (rewritten in the round 1 fix, `501352d`): three copies of the file loaded one after the other (a query on the address), each must compose; a spy on each kept composition's `stop` shows that loading copy 2 stops copy 1 exactly once, loading copy 3 stops copy 2 exactly once, and no copy stops itself. With the stop line replaced by a no-op it fails; see the handoff log. | Yes, as a unit test; see the handoff log |

## Review

- Reviewer agent: `reviewer-code`
- Closure: Passed (round 2 `VERDICT: PASS`, no findings), 2026-12-30. Round 1 High 1 fixed in `501352d`; round 1 Mediums 2-3 and Lows 4-5 to `p6-f02-17-local-order-makes-the-book.m2-gathered`. Merged by `merge-card.sh` as `9acbdd1` on the app's master (narrow suite under host load: `tsc` and the in-process tests of `test/orders-local-make.test.ts` plus `test/languages.test.ts`, 47 of 47; Chrome page tests and full suite unverified).
- Round 1:

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | test/orders-local-make.test.ts:813-850 (`m1 AC5`) against src/app/composition.ts:37 | The AC5 test passes without the change it is named for. The `?reload=n` copies of composition.ts share a single `db` module. The web pg-boss runs on `runnerDb` (`db.raw`), which is that same shared pool, so the session count cannot grow whether or not the old `jobs` is stopped. Before the change, the test could only fail because the second copy's `connect` threw "The database is already connected". That is a different behaviour. So AC5 has no test that asserts its fix. The reviewer-code checklist makes this Critical by default. I graded it High because the parent finding is Low and no user work is at risk. | On a scratch copy I replaced `void replaced?.then((c) => c.stop()).catch(() => {});` with a no-op. `m1 AC5` still passed (✔ in 8.4 s). The runner then hung for about 7 minutes on the two pg-boss instances that were never stopped, until I stopped it. Removing the stop again would therefore pass review and CI. |
| 2 | Medium | src/app/composition.ts:25-37 (comment: "One copy of this file is live at a time (the app's routes share it)") | That premise is false in the built app. `next build` (Turbopack) gives the PDF route its own runtime, `.next/server/chunks/[turbopack]_runtime.js`, with its own copy of composition.ts (module 5079). Pages and the server actions (`server-reference-manifest.json`, worker `app/new/page`) use `chunks/ssr/[turbopack]_runtime.js`, with module 10844. `globalThis` is shared between them. | In `npm run start:local` (I expect `next dev` too; not run): render /new so the pages copy composes, then make the first download from `/library/versions/<id>/screen.pdf`. Loading the route's copy stops the pages' live web `jobs` instance, and /new's "Make my book" goes on using it. I found no user-visible failure today. On a scratch copy, `generation.start` on a stopped web `jobs` still enqueued: a job row was created, because pg-boss `send` uses the caller's db and its cached queue. This is latent: if pg-boss refuses `send` after `stop`, or the web's `jobs` takes on a periodic duty, every "Make my book" after the first download would fail until restart. |
| 3 | Medium | test/orders-local-make.test.ts (`m1 AC2`, the 1.5 s wait) and src/modules/jobs/adapters/pg-boss/index.ts:108 | The half of the test claiming "no web process runs an attempt" waits 1.5 s. The adapter polls every `pollingIntervalSeconds ?? 2` seconds. | If `jobs` later ran handlers for the `web` role, the job could still be `running` with no attempt after 1.5 s, so the guard would miss the very regression finding 2 describes. The `Object.keys(web.generation)` half is sound, and the card's AC2 explicitly allows the narrower fix. |
| 4 | Low | src/modules/orders/orders.ts:233-236 (`recheckOnce`) | The re-read reuses the kept outcome only when `state === 'open'`. | Request B reads the row before A keeps its outcome. B's `decide`/`tiers()` then finishes after A's run has settled and A's tx has accepted the order. B starts a new run, sees `accepted`, and makes a second paid `checkTopic` before its tx answers `{orderId}`. The window is a few milliseconds and the cost is the same as the original Low. |
| 5 | Low | test/helpers/rendered.ts:35 | The narrowed skip still passes any marked token that contains `/` or `_`. | `<code translate="no">and/or</code>` would be skipped by the "no English" check. Only `AI_LIVE=on` and `.env.local` are marked in src (order-form.tsx:34-41), so nothing passes today. |

Notes: Scope was the diff c969741..0b091c1 (6 files, all inside the card's `modules:`). Tests 6442415 come before the code 0b091c1. AC1 is met: `order` filters `user_id = $2`, its only caller is the page, and `m1 AC1` passes. AC3 is met. AC4 is met within one process: `recheckOnce` is awaited before `tx()` and `checkAndKeep` stays outside any `db.tx` (rule 9). Joining is race-free because `rechecking.set` runs synchronously before any `finally`. AC2 and AC5 are narrower than their wording; see 1-3. `npm run dev` start-up is not affected: only route modules import composition.ts, and instrumentation does not.
Runs: the branch already contains origin/master c969741, so the trial merge was a no-op. `tsc --noEmit` exit 0; `next build` passes. In orders-local-make.test.ts every in-process test passes, including all six `m1` tests. Its Chrome page tests failed with "Chrome did not start", then with "could not create shared memory segment" (machine-wide). In rendered-words.test.ts the AC3 self-test passes, but "no English word on any page" timed out at 600 s under load. The page tests and the full-suite result are unverified, not failed by the card.
````

Round 1 fix (High 1 only; Mediums 2-3 and Lows 4-5 are `todo/p6-f02-17-local-order-makes-the-book.m2-gathered.md`):

- Finding 1. Before: with `void replaced?.then((c) => c.stop()).catch(() => {});` as a no-op, `m1 AC5` passed (reviewer's run), because the
  copies share one `db` pool and the session count cannot grow. Change (`501352d`, test only): `m1 AC5` now wraps each copy's kept composition's
  `stop` (the object a later copy finds on `globalThis` and stops; its `stop` is `jobs.stop()`) in a counting spy, and asserts copy 1 is stopped
  exactly once when copy 2 loads, copy 2 exactly once when copy 3 loads, and no copy stops itself. Each copy must compose, with an explicit check,
  so a throwing `connect` fails the test at that step and can no longer pass it. `finally` runs every copy's real `stop`, so a mutant cannot hang
  the runner. After: mutant fails with `loading copy 2 did not stop copy 1's composition (its web jobs instance)` in 24.6 s and the runner exits;
  the real code passes (15.4 s). Details in the handoff log.

- Round 2:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|

Round 1's High 1 is fixed, and the fix adds no new Critical or High.
- Commit `501352d` changes only `test/orders-local-make.test.ts`. `m1 AC5` (813-861) puts a counting spy on each composed copy's `stop`, the object `composition.ts:120` keeps and line 37 stops.
- Real code: 33 of 33 in-process tests pass. Mutant (line 37 → `void replaced;`): `m1 AC5` fails at line 846 with "loading copy 2 did not stop copy 1's composition", 0 !== 1; the runner exits by itself.
- A throwing `connect` can no longer cause that failure: line 846 is reached only after `loadAndCompose(2)` finishes, and nothing catches its error.
- `npx tsc --noEmit` exit 0. Chrome page tests, `next build` and the full `npm test` not run. Not a chain card.
````

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-5f62ec3d (implementer of `p6-f02-17-local-order-makes-the-book`, coordinator's
  word): seeded from round 1's findings 1-5. Not claimed.
- 2026-12-30 coordinator: modules re-cut: `src/app/orders/[orderId]/page.tsx` -> `src/app/orders` (that folder holds only this route); `fm_list` in factory/scripts/lib.sh refuses `[` or `]` in an item, so a Next.js dynamic-route path cannot be listed. A factory fix for bracketed paths is left to the next p0f batch.
- 2026-12-30 s-Prashants-MacBook-Pro-29c28627: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-29c28627 (implementer), decisions and residue:
  - AC4: "re-check under the lock" cannot hold the lock across the model call: module map rule 9 forbids a `checkTopic` call inside a `db.tx`, and a
    column to claim the re-check would be a third `orders` migration, which `test/start-up-database.test.ts` (outside this card's modules) counts at 2.
    So the re-check is made once at a time in the process (`recheckOnce`), which is the whole of milestone A (one web process, local mode only). Two
    processes at once would still each pay for one check. If that ever matters: a `rechecking_since` column, in a card that holds the start-up test.
  - AC2: only `app`'s side is done. `generation` still builds its queue handler and attempt from the throwing deps; a start-and-status-only facade
    there is `generation`'s, per Out of scope, and not filed as a card by me.
  - AC5: one copy of `composition.ts` is assumed live at a time. If a bundler kept two live copies (two route bundles each with their own), the later
    would stop the earlier's jobs; I could not run `next dev` here to see which it is. The old copy's `db` pool, if the reload also made a new `db`
    module, is not closed by this (`db` is not this card's); only `jobs` is stopped.
  - Module map (architect's, with the sync noted in the card): `orders.order(orderId)` is now `order(orderId, {userId})`; the web's `app` composition
    returns `generation: {start, status}`.
  - AC3 rule: a `translate="no"` token passes only with `=`, `_` or `/`, or as a dotfile; a name with only a `-` or a `.` inside (`e-book`) is read.
- 2026-12-30 s-Prashants-MacBook-Pro-29c28627: released to review/ (round 1). ready for review round 1
- 2026-12-30 s-Prashants-MacBook-Pro-29c28627 (round 1 fix, High 1 only): `m1 AC5` rewritten to assert the stop directly (`501352d`, test only;
  no change under `src/`). Mutant run: in the worktree, `void replaced?.then((c) => c.stop()).catch(() => {});` replaced by `void replaced;`, then
  `node --import ./test/helpers/tsx-register.ts --test --test-concurrency=1 --test-name-pattern "m1 AC5" test/orders-local-make.test.ts`:
  `✖ m1 AC5 ... (24581 ms)`, `AssertionError [ERR_ASSERTION]: loading copy 2 did not stop copy 1's composition (its web jobs instance)`; the runner
  exited (no hang). File restored with `git checkout`. Real code, same command: `✔ m1 AC5 ... (15408 ms)`. Under `--test-name-pattern` the file's
  `after` hook also reports `TypeError: Cannot read properties of undefined (reading 'stop')` (`testPg.stop()`, line 59). The same happens on
  a control run of `^m1 AC1` with no change of mine, and not under `--test-skip-pattern`, so it comes from how the runner applies the name
  pattern to the file's hooks. It is not from this fix. In-process run with the five Chrome page tests skipped: 33 of 33 pass. The shared test
  Postgres first failed three times with `could not create shared memory segment` (machine-wide); each retry came after a 5 minute wait, with no
  ipcrm. Mediums 2-3 and Lows 4-5 were seeded as `todo/p6-f02-17-local-order-makes-the-book.m2-gathered.md`, milestone A, with finding 2 first.
- 2026-12-30 s-Prashants-MacBook-Pro-29c28627: released to in-progress/. round 1 FAIL; fixing High 1
- 2026-12-30 s-Prashants-MacBook-Pro-29c28627: released to review/ (round 2). round 1 fix: High 1, head 501352d; ready for review round 2
- coordinator 2026-12-30: narrow merge suite under host load; Chrome page tests and full suite unverified.
- 2026-12-30 s-Prashants-MacBook-Pro-29c28627 (closing after round 2 PASS): merge NOT done, so the card stays in `review/`. `merge-card.sh` with
  `FACTORY_MERGE_INSTALL='npm ci --offline'`, empty AI keys, and the suite `npx tsc --noEmit && node --import ./test/helpers/tsx-register.ts --test
  --test-concurrency=1 --test-skip-pattern "on the local app|page shows the stage|a ready order.s page links|order answers as not found|at 360 px"
  test/orders-local-make.test.ts test/languages.test.ts` exited 5 twice. Try 1: 14 of 48 pass; all 33 orders tests failed with "The shared
  test Postgres did not come up", plus the file's `after` (`testPg.stop()` on an unset `testPg`). Kept worktree removed; waited 5 minutes. Try 2: the
  first suite run passed (47 of 47), but origin moved while it ran (a lost race), and on the re-merge the test Postgres did not come up again (same
  33 failures). Nothing was pushed, the kept worktree was removed, and no Postgres of mine is left. `card/<id>` is not in app master (`740e411`). To
  close: rerun the same `merge-card.sh` command when the host's shared memory allows a test Postgres, then add the Closure line, `release.sh <id> done
  -m "round 2 PASS"`, and `cleanup.sh --card <id> --apply`.
- 2026-12-30 s-Prashants-MacBook-Pro-29c28627: third merge try (load about 85) exited 0: merged as `9acbdd1` and pushed (one lost race, re-merged, suite 47 of 47 both runs).
- 2026-12-30 s-Prashants-MacBook-Pro-29c28627: released to done/. round 2 PASS
