---
id: bug-test-chrome-close-hang
title: Test helper chrome close() hangs forever when headless Chrome ignores SIGTERM
phase: 8
agent: implementer
reviewer: reviewer-code
status: done
severity: Medium
modules: [ebook-app/test/helpers/chrome.ts, ebook-app/test/chrome-close.test.ts]
depends_on: []
milestone: side
repo: ebook-app
found_by: agent report
found_at: 2026-12-30
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-c8968afb
claimed_at: 2026-12-30T18:00:32+0530
branch: card/bug-test-chrome-close-hang
review_round: 1
review_lines: 1
---

# bug-test-chrome-close-hang — Test helper chrome close() hangs forever when headless Chrome ignores SIGTERM

## INDEX
1. [Reproduction](#reproduction)
2. [Expected vs actual](#expected-vs-actual)
3. [Evidence](#evidence)
4. [Acceptance criteria](#acceptance-criteria)
5. [Files to load](#files-to-load)
6. [Out of scope](#out-of-scope)
7. [Pre-flight](#pre-flight)
8. [Review](#review)
9. [Handoff log](#handoff-log)

## Reproduction

1. Run `test/order-form-app.test.ts` or `test/orders-topic-refusal.test.ts` on a machine where headless Chrome ignores SIGTERM.
2. Let the last test finish; the `afterAll` calls `close()` in `test/helpers/chrome.ts`.
3. `close()` sends SIGTERM and waits for the child's `exit` event, which never comes. The run hangs.

Environment: local, 2026-12-30. Not yet reproduced by the filer; the AC2 test is the reproduction.

## Expected vs actual

- **Expected:** `close()` returns in bounded time.
- **Actual:** it waits forever for `exit`, so both test files hang after their last test.
- **Blast radius:** test runs only; no user data. It blocks any session running those files.

## Evidence

- Reported by an agent on 2026-12-30; no log attached.
- First seen: 2026-12-30, frequency: not recorded.

## Acceptance criteria

- [x] A regression test reproduces this bug and **fails** before the fix; the full suite passes after.
- [x] The root cause is named in the handoff log.
- [x] AC1: `close()` is bounded. After SIGTERM and a short grace period it escalates for the Chrome child process it spawned itself, or gives up and resolves. It never hangs.
- [x] AC2: a test with a fake child that ignores SIGTERM shows `close()` resolving within the bound. It fails first on the old code.
- [x] AC3: it never signals any process the helper did not spawn.

## Files to load

| Path | Why |
|---|---|
| ebook-app/test/helpers/chrome.ts | the cause: `close()` |
| ebook-app/test/order-form-app.test.ts | a caller that hangs |
| ebook-app/test/orders-topic-refusal.test.ts | a caller that hangs |

## Out of scope

- Separate note: `start-up-database-app` AC4 (`ebook-app/test/start-up-database-app.test.ts`) counts temp folders in the shared temp dir, so it fails when other sessions leave folders. File separately if not already covered by p6-f02-05a (tmpdir race). Checked 2026-12-30: it is covered. `p6-f02-05a-start-up-test-tmpdir-race` is in `done/`, and its follow-up `p6-f02-05a-start-up-test-tmpdir-race.m1-gathered` is in `in-progress/`. No new card needed.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (implementation card; one kind only) on 2026-12-30, 0 items fixed.

Branch `card/bug-test-chrome-close-hang`, head `259da0a` (tests `7f1879b`, fix `1840c33`, then a merge of `origin/master` to bring in `.github/workflows/test.yml`). `pre-review.sh`: PASS (a) to (e), `OK pre-review bug-test-chrome-close-hang: all checks passed`. `tsc --noEmit` clean locally.
Full suite: GitHub Actions run https://github.com/kindimelokids/ebook-app/actions/runs/52751634873 on `259da0a`: completed successfully in 5m 31s, every step green (type check, `npm test`, build). Read from the run's page, because the unauthenticated API was rate-limited. The full `npm test` was not run on this Mac, per the coordinator's brief.
Locally: `test/chrome-close.test.ts` and `test/chrome-finder.test.ts`, 6 of 6 pass in 6 s. Before the fix, the 3 new tests failed in 41 s, and every failure was the hang itself, not an import error: `close() did not return within 10000 ms` twice, and `the process that called close() did not exit within 10000 ms (printed: "closed\n")`. No fake process was left behind either time.

| AC | Evidence | Met? |
|---|---|---|
| Regression test | `test/chrome-close.test.ts`: three tests against a fake Chrome (a Node script the test writes to a temp folder: it prints the DevTools line, accepts the socket and stops by itself within 120 s). All three fail on the old `close()` and pass after the fix. Full suite green in the CI run above | yes |
| Root cause | handoff log, 2026-12-30 | yes |
| AC1 | `test/helpers/chrome.ts` `stopChild`: SIGTERM, then SIGKILL after `TERM_GRACE_MS` (3 s), then gives up after `KILL_GRACE_MS` (2 s), so at most about 5 s. It returns at once if the child has already exited. `close()` then destroys its end of the stderr pipe and unrefs the child. Tests: "a Chrome that ignores SIGTERM" (resolves in 3.6 s, child gone) and "a Chrome that is already gone" | yes |
| AC2 | test "AC1, AC2: a Chrome that ignores SIGTERM ...": `close()` must resolve within 10 s, then the spawned pid must be gone. On the old code it returned `hung` | yes |
| AC3 | Only `proc.kill()` is called, on the handle of the child it spawned, and never after that child has exited (`exited()` is checked before each signal; Node also refuses to signal through a closed handle, so a reused pid is safe). There is no `process.kill`, no process-group signal and no name-based kill. Test "AC3: close() leaves a helper process Chrome started alone ...": a helper process that the fake Chrome started is still alive after `close()` | yes |

## Review

- Reviewer agent: `reviewer-code`
- Round 1:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| — | — | — | No findings | — |

Notes:
- AC1 met: `stopChild` calls only `proc.kill(...)` on its own child's handle, checks `exitCode`/`signalCode` first; Node clears the handle on exit, so a reused pid cannot be signalled. The AC3 test checks a helper of the fake Chrome survives `close()`.
- AC2 met: 3 real headless Chrome runs; each `close()` took 69-165 ms and the process exited by itself; no `ebook-chrome-` process left. SIGKILL only after a 3 s SIGTERM grace.
- AC3 met: `proc.stderr.destroy()` runs only inside `close()`; a failing fake Chrome's stderr is reported 5/5.
- Widening `modules:` to add `test/chrome-close.test.ts`: acceptable (new file, held by no other card, reason logged).
- At 259da0a: `tsc` clean; chrome-close + chrome-finder 6/6. At 7f1879b: the 3 new tests fail on the hang itself. Removing `stderr.destroy()` or the `clearTimeout` fails the AC3 test.
- CI run 52751634873: Success on 259da0a. Not a chain card.
- Not checkable: the give-up path where a child survives SIGKILL.
````

- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-30 planner: filed.
- 2026-12-30 s-Prashants-MacBook-Pro-c8968afb: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-c8968afb (implementer): `ebook-app/test/chrome-close.test.ts`, a new file, added to `modules:` for the regression test the criteria require (pre-review check (a): a card declares its test file). No in-progress or review card holds it or any path over it (checked 2026-12-30). No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-c8968afb (implementer): root cause. (1) `close()` registered `once('exit')` and sent one SIGTERM with no time limit. It hung forever when Chrome ignored or stalled on SIGTERM, which is likely under heavy load, and also when Chrome had already exited before `close()`, because the `exit` event had already fired. (2) After Chrome exits, its own helper processes inherit Chrome's stderr, and the helper read that stderr through a ref'd pipe. So the test process could not exit until every holder had exited. This matches "every test passes, then the process does not exit" in `test/explore.test.ts`, which has the same `after(() => chrome.close())`. (2) is an inference: it is reproduced with a fake helper, not with a real Chrome on this Mac. (3) A minor cause: the 30 s start-up timer was never cleared, so it kept a file alive for up to 30 s. Fix in `test/helpers/chrome.ts`: the bounded `stopChild`, `proc.stderr.destroy()` and `proc.unref()` in `close()`, and the start-up timer cleared. Callers unchanged.
- 2026-12-30 s-Prashants-MacBook-Pro-c8968afb (implementer): the `node_modules` in `../ebook-app` has no `pg-boss`, though its `package-lock.json` matches `origin/master`. A worktree that clones it fails `tsc` in `src/modules/jobs/adapters/pg-boss`. I cloned from `knowledge-repo-p4-06`'s worktree instead. Not this card's to fix.
- 2026-12-30 s-Prashants-MacBook-Pro-c8968afb (implementer): released to review. Not merged.
- 2026-12-30 s-Prashants-MacBook-Pro-c8968afb: released to review/ (round 1). 
- coordinator 2026-12-30: narrow merge suite; full suite green on GitHub run 52751634873.
- Closure: Passed (round 1 `VERDICT: PASS`, no findings), 2026-12-30. Merged by `merge-card.sh` (`FACTORY_MERGE_INSTALL='npm ci --offline'`, narrow suite: `tsc --noEmit`, `test/chrome-close.test.ts`, `test/chrome-finder.test.ts`; 6 pass, 0 fail) as `709937e2` on the app's master. Full suite green on GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/52751634873.
- 2026-12-30 s-Prashants-MacBook-Pro-c8968afb: released to done/. round 1 PASS
