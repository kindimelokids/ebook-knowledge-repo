---
id: p6-f03-17a-worker-entry-and-dev.m1-gathered
title: "Worker entry follow-ups: settings read before the database, the runner's SIGINT, the exit-hook comment"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/worker, ebook-app/src/instrumentation.ts, ebook-app/test/worker-entry.test.ts]
depends_on: [p6-f03-17c-render-in-worker, p6-f03-17-one-attempt-in-the-worker]
milestone: side
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-ab3cb2d4
claimed_at: 2026-12-30T21:20:32+0530
branch: card/p6-f03-17a-worker-entry-and-dev.m1-gathered
created: 2026-12-30
review_round: 1
review_lines: 1
---

# p6-f03-17a-worker-entry-and-dev.m1-gathered — Worker entry follow-ups

## INDEX
1. [Goal](#goal)
2. [Why these dependencies](#why-these-dependencies)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Goal

Source: review of `p6-f03-17a-worker-entry-and-dev` round 1, 2026-12-30 (fresh `reviewer-code`, Opus 5.5 high), Lows 5-7
(AC1-AC3), and round 2 (same day, fresh reviewer, PASS), Lows 1-2 (AC4-AC5, verbatim in each AC);
copied word for word below (`review-loop.md` §Follow-up cards). Its High 1 and Mediums 2-4 were fixed on that card.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 5 | Low | src/worker/index.ts:43-46 | "Reads every setting first, so a missing one stops it before anything is opened" has no test. A mutant that moves `images.settingsFromEnv` after `databaseUrl` and `db.connect` survives. | In local mode with no web running, a missing `IMAGE_PROVIDER` would be reported only after the 120 s database wait. |
| 6 | Low | src/worker/dev.ts (the `process.on('SIGINT', stopBoth)` line) | The runner's SIGINT handler has no test. A mutant that removes it survives. | Little effect: Ctrl-C sends SIGINT to the whole process group anyway (checked live: nothing was left). A runner sent SIGINT alone, without its group, would die and leave both children running. |
| 7 | Low | src/instrumentation.ts:87 | The comment says the exit hook's SIGTERM is one "a waiting worker handles itself". The worker installs its handlers only after `worker ready`. The hook's harm was to the ready worker (exit 143 instead of 0); mutant M15 confirms that. | A reader who later moves the import back for the web believes only the waiting phase matters. |

## Why these dependencies

`p6-f03-17c-render-in-worker` also holds `ebook-app/src/worker`; this card follows it so the two never edit the worker entry
at once, and a test of "settings first" can include `render`'s setting.

## Acceptance criteria

- [ ] AC1 — Low 5: a test fails if `startWorker` reads a setting (`IMAGE_PROVIDER` first) after it waits for or connects the
  database: in local mode with no web running and `IMAGE_PROVIDER` unset, the worker refuses naming `IMAGE_PROVIDER` well within
  the database wait, and opens no connection.
- [ ] AC2 — Low 6: a test sends SIGINT to the dev runner alone (not its process group) and sees both children stopped and the
  runner ended.
- [ ] AC3 — Low 7: the comment at `embedded-postgres`'s import in `src/instrumentation.ts` says its exit hook turns any SIGTERM
  of a process that imported it into exit 143, the ready worker's included, not only a waiting one's.
- [ ] AC4 — Round 2 Low 1, verbatim:

  | # | Severity | File:line | Finding | Concrete failure |
  |---|----------|-----------|---------|------------------|
  | 1 | Low | src/instrumentation.ts:60 | In the waiting loop, nothing tests the immediate refusal of a probe error that is neither "nothing listens" nor 57P03. A mutant that deletes the `throw taken(...)` line, so every error counts as "starting", survives all 15 tests in `test/worker-entry.test.ts`. | If that regresses, a server on `LOCAL_PG_PORT` that is not Postgres, or a Postgres with another password, makes the worker wait 120 s and then say "No database answered", instead of refusing at once and naming the port. The harm is small: the web refuses at once and the runner stops both. |

  Done when a test shows a probe error that is neither "nothing listens" nor 57P03 (a server that is not Postgres, or a
  Postgres refusing the password) is refused at once, naming `LOCAL_PG_PORT`, well within the wait.
- [ ] AC5 — Round 2 Low 2, verbatim:

  | # | Severity | File:line | Finding | Concrete failure |
  |---|----------|-----------|---------|------------------|
  | 2 | Low | src/instrumentation.ts:64 | Nothing tests the `real()` (realpath) side of the other-checkout check. A mutant that compares the raw strings (`found !== dir`) survives. I ran the current code live and it accepts this checkout's own Postgres in all four spellings I tried: a symlink on the web side, a symlink on the worker side, `/tmp` against `/private/tmp`, and a path with `x/..` in it. | If that regresses, a Postgres of this checkout left running from a start through another spelling of its path (a symlinked checkout, `/tmp` against `/private/tmp`) is refused by the worker as "another checkout's", and `npm run dev` stops. |

  Done when a test shows the waiting worker accepts this checkout's own Postgres reached through another spelling of
  `LOCAL_PG_DIR` (a symlink, or `/tmp` against `/private/tmp`).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `ebook-app/src/worker/index.ts`, `ebook-app/src/worker/dev.ts`, `ebook-app/src/instrumentation.ts` | the lines |
| `ebook-app/test/worker-entry.test.ts` | the tests to extend |

## Out of scope

- Anything else in the worker entry; `render`'s wiring (`p6-f03-17c-render-in-worker`).

## Pre-flight

Branch `card/p6-f03-17a-worker-entry-and-dev.m1-gathered`, head `84ada3e68f2169946990b5e2ca3e1ca52d5acc8b` (tests commit `8ff9757`, then the comment fix).
Choices (owner-delegated 2026-12-30: recommended option): AC1-AC2, AC4-AC5 only need tests, since the code already does it, so they pass at once on the
old code; their tests were shown to fail on a mutant of the code (below), and only AC3's test failed on the old code. AC3 is tested by what the comment
claims (a child that imported `embedded-postgres` and has its own SIGTERM handler still exits 143) and by the comment's own words.

| AC | Evidence | Met |
|---|---|---|
| AC1 | `test/worker-entry.test.ts` "p6-f03-17a.m1-gathered AC1": the worker entry in local mode, `IMAGE_PROVIDER` unset, a listening port that counts connections: exit 1 within 15 s naming `IMAGE_PROVIDER`, 0 connections. Mutant (`images.settingsFromEnv` moved after the database wait): fails after 15 s. | yes |
| AC2 | "AC2": SIGINT to the runner alone (`child.kill('SIGINT')`, not the group): both stand-ins saw SIGTERM and the runner ended with code 0. Mutant (the `process.on('SIGINT', stopBoth)` line removed): fails. | yes |
| AC3 | "AC3": a child that imported `embedded-postgres` and installed its own SIGTERM handler exits 143; the comment at the import says 143, "ready worker", not only a waiting one's. Failed on the old comment, passes on the new one (`src/instrumentation.ts`). | yes |
| AC4 | "AC4": a server answering 28P01 and a server closing the connection are each refused at the first answer (1 connection, under 10 s, `waitMs` 20 s), message starts `LOCAL_PG_PORT <port> is answered by a server that is not this checkout's Postgres (`. Mutant (the `throw taken(...)` line removed): fails after 20 s. | yes |
| AC5 | "AC5": this checkout's own Postgres started through the real path and awaited through a symlink, and the reverse, both return its URL. Mutant (`found !== dir`): fails. | yes |
| Suite | `npx tsc --noEmit` clean; `test/worker-entry.test.ts` 23 of 23 pass locally (18 old, 5 new). Full suite (tsc, npm test, build): GitHub Actions run https://github.com/kindimelokids/ebook-app/actions/runs/52786257047 on head `84ada3e`, Success, 6m 0s. | yes |
| pre-review | `PASS (a)-(e)`, `OK pre-review p6-f03-17a-worker-entry-and-dev.m1-gathered: all checks passed` | yes |

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-30, 0 items fixed (no `src/worker` file changed; only the comment in `src/instrumentation.ts`).

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `medium`. Author: `implementer`, Sonnet 5.5 at `medium`.
- Round 1:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | test/worker-entry.test.ts, AC2 test (`runDev(dir, web, worker, 1_000, 'SIGINT')`) | The SIGINT goes out at a fixed 1 s, with no wait for the runner or the stand-ins to be up. It copies the existing SIGTERM test's pattern and passed in CI. | A runner or stand-in that takes over 1 s to start on a loaded runner gets the signal before its handler exists. The runner then dies by signal (code null), the stand-ins write no `*-stopped` file, and the test fails with no code change. |
| 2 | Low | test/worker-entry.test.ts, AC3 test (`while (!/imported/.test(output)) await ...`) | The wait loop has no bound or exit check. | If the child dies or fails to import before printing `imported`, the loop spins forever. The 60 s test timeout fails the test, but the 50 ms timers may keep the test process alive and hang the run. |

Notes:
- Diff touches only `src/instrumentation.ts` (comment) and `test/worker-entry.test.ts`. `tsc` clean; `worker-entry.test.ts` 23/23 at 84ada3e. CI run 52786257047: Success on 84ada3e.
- Mutants M1 (settings after the database wait), M2 (no SIGINT handler), M3 (no `throw taken(...)`), M4 (`found !== dir`) each fail only their own test. AC3 checked by its comment regex and the real exit-143 behaviour.
- Tests-mostly acceptable: the code already did AC1, AC2, AC4, AC5, and the pre-flight says so.
- Every test cleans up its servers, folders and Postgres (SIGTERM path). No processes left behind.
````

- Round 1 Lows 1-2 folded (coordinator exception to rule 6, 2026-12-30), both test-only, in `test/worker-entry.test.ts`: Low 1, the AC2 SIGINT goes out once the stand-ins have written their `web-up` and `worker-up` files (bounded at 15 s), no fixed 1 s; Low 2, the AC3 wait loop stops with a message when the child ends or after 20 s, and the child's stderr is kept. `test/worker-entry.test.ts` 23 of 23; mutant M2 (no SIGINT handler) still fails AC2.
- Round 2: pending — fresh

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-f266b915: seeded from `p6-f03-17a-worker-entry-and-dev` round 1, Lows 5-7, by the
  coordinator's instruction. Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-f266b915: appended round 2 Lows 1-2 of `p6-f03-17a-worker-entry-and-dev` (PASS) as AC4 and
  AC5, verbatim, by the coordinator's instruction. Not claimed.
- 2026-12-30 coordinator: depends_on gains p6-f03-17-one-attempt-in-the-worker, so this side card cannot hold src/worker ahead of milestone A step 4 (raised by p5-author-name-on-the-book).
- 2026-12-30 s-Prashants-MacBook-Pro-ab3cb2d4: claimed.
- 2026-12-30 implementer: tests in `8ff9757`, comment fix `84ada3e`; CI run 52786257047 Success; pre-review passed; released to review. No merge.
- 2026-12-30 s-Prashants-MacBook-Pro-ab3cb2d4: released to review/ (round 1). worker-entry follow-ups: tests for AC1-AC5, comment fix; CI Success
- Closure: Passed (round 1 `VERDICT: PASS`, two Lows), 2026-12-30. Lows 1-2 folded (coordinator exception to rule 6). Merged by `merge-card.sh` (`FACTORY_MERGE_INSTALL='npm ci --offline'`) as `a7e123f` on the app's master, branch head `6dd7ab2`. coordinator 2026-12-30: narrow merge suite (`npx tsc --noEmit` and `test/worker-entry.test.ts`, 23 of 23); full suite green on GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/52790454265 (`6dd7ab2`, Success).
- 2026-12-30 s-Prashants-MacBook-Pro-ab3cb2d4: released to done/. round 1 PASS; Lows folded
