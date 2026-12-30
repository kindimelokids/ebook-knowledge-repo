---
id: p6-f03-17-one-attempt-in-the-worker.m1-gathered
title: "One-attempt generation: refuse an author the schema refuses, keep a check failure through a crashing end, no failure while running, erase a user's jobs"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/modules/generation, ebook-app/test/generation-one-attempt.test.ts, ebook-app/test/generation.test.ts]
depends_on: [p6-f03-17b-rewrite-a-failing-part]
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-a20c58c3
claimed_at: 2026-12-30T14:35:31+0530
branch: card/p6-f03-17-one-attempt-in-the-worker.m1-gathered
created: 2026-12-30
milestone: side
review_round: 2
review_lines: 1
---

# p6-f03-17-one-attempt-in-the-worker.m1-gathered — One-attempt generation's review findings, and erasing a user's jobs

Implementer effort: Sonnet medium. Reviewer: reviewer-code, Opus medium.

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Source: review of `p6-f03-17-one-attempt-in-the-worker` round 1 (PASS, 2026-12-30), findings 1-4 (one Medium, three Low), verbatim
on its card, and the gap its notes record (module map rule 8). Depends on `p6-f03-17b-rewrite-a-failing-part`, which holds
`generation` on milestone A's path: this side card must not block it (`plans/milestones.md` §Picking cards).

## Acceptance criteria

- [x] AC1 — Round 1 Finding 1 (Medium) — src/modules/generation/index.ts:37-42 (`refuse`) — `start` checks only that the author is a non-blank string. The book schema's `Text` (book-schema.json:31-34) refuses line breaks, so an author name `start` accepts can still be one the schema rejects. Concrete failure: An order whose author is "Asha\nRao" is accepted. The whole book is then written, illustrated and rendered (paid AI calls). The `schema` free check fails on `cover.author`, and the job ends `attempts-failed`. `start` could have refused it with nothing recorded.
- [x] AC2 — Round 1 Finding 2 (Low) — src/modules/generation/run.ts:110-117 (`giveUp`), job.ts:49-58 — A check failure (free check, judge, sensitive) is only written to the attempt inside `end`'s transaction. If `end` itself crashes on every retry, `giveUp` cannot find it and records a `crash`. Concrete failure: A database blip during `end` on all 3 runs of a book with an overflow on chapter 2. `status` then says "crash at checking … crash retries are used" instead of "the overflow check failed on chapter 2", and the user sees the wrong reason.
- [x] AC3 — Round 1 Finding 3 (Low) — src/modules/generation/job.ts:73 (`statusOf`) — `failure` is shown while `state` is still `running`. That happens when the attempt has recorded its own failure but `end` has not committed yet, or keeps crashing. Concrete failure: Between the attempt's `fail()` and `end()` (or for up to 3 crashing runs), a progress screen polling `status` gets `{state: 'running', failure: {...}}`. A screen that branches on `state` shows "still making"; one that branches on `failure` shows "failed" before the job has ended.
- [x] AC4 — Round 1 Finding 4 (Low) — card AC4 vs src/modules/generation/index.ts:49-52 — AC4 says `generation.setup()` defines `generation.attempts`. The code defines it in `createGeneration`, which is what plan §Generation interface's `createGeneration` row says; `setup()` stays the migrations only. The test at test/generation-one-attempt.test.ts:459 is named for `createGeneration`. Concrete failure: No failure scenario identified. The queue is defined before `jobs.start()` in the worker, as the plan requires. The card text and the plan disagree, and a later reader may look for the queue in `setup()`. (Here: a comment at `setup()` and `createGeneration` saying where the queue is defined, and why, so the code is the one place a reader needs.)
- [x] AC5 — Round 1 notes, module map rule 8 — `generation_jobs` holds `user_id` and the order's author name (in `spec`), and `generation` has no `eraseUser(userId, bookIds)` (the map row names it). Given a user's jobs and their attempts and steps, when `generation.eraseUser(userId, bookIds)` runs, then no row of `generation_jobs`, `generation_attempts` or `generation_steps` holds that user's id, author name or content, and another user's jobs are untouched; a test in `test/generation-one-attempt.test.ts` asserts it. **The knowledge half is not this card's:** `architecture/account-deletion.md` has no row for `generation_jobs` (nor `generation_attempts`, `generation_steps`); add the row via a separate knowledge card, which also says what `eraseUser` does to each table, so this card's implementer builds to it if it lands first.
- [x] AC6 — Round 1 notes, map sync (not this card's file) — The map's `generation` row (`architecture/module-map.md`, rule 7) does not show the interface `p6-f03-17` built: `createGeneration` is `async`, returning `{start, attempt, status}`; `Policy` `{maxAttempts, lateAt, endAt}`; `status` is the plan's shape plus `failure`, `null` for a job never started; `JobSpec.author`; `AttemptFailure` kinds `writer`, `picture`, `page-fit`, `check` (with `check`: a free check's name, `judge` or `sensitive`, and `failures`), `crash` and `save`. A code card in `ebook-app` does not hold `module-map.md`: **this is a note for the architect** (the next card holding the map), and this card meets it by naming any interface change of its own (AC5's `eraseUser`) in its handoff log for that sync.
- [x] AC7 — `p6-f03-17b-rewrite-a-failing-part` Round 1 Finding 1 (Low) — src/modules/generation/attempt.ts:203 — The comment "Only the render that fits is read back, so only its PDF is kept" is no longer true. Each render that fits is stored as a step with its PDF bytes in `generation_steps`, and that now includes renders whose book then fails a check and is written again. Concrete failure: A book the judge fails twice keeps 3 screen PDFs in `generation_steps` for one attempt, not 1. The next reader of the comment will think only one is kept. This is storage growth only: no wrong output and no lost work.
- [x] AC8 — `p6-f03-17b-rewrite-a-failing-part` Round 1 Finding 2 (Low) — src/modules/generation/attempt.ts:183 — The "no regeneration left" check is `leftOf(partRef) === 0`, not `<= 0`. The loop only stops because no verdict names the same part twice. Concrete failure: No failure scenario found. `validator.judge` reports each chapter once, and `freeVerdict` removes repeated parts. Only a verdict that named one chapter twice in a round could take `left` below 0, and the bound would then be lost.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `board/done/p6-f03-17-one-attempt-in-the-worker.md` §Review round 1, §Pre-flight | the findings, verbatim, and the choices the parent made |
| `ebook-app/src/modules/generation/index.ts`, `run.ts`, `job.ts`, `store.ts`, `types.ts`, `migrations/` | the code the findings name |
| `ebook-app/src/modules/book-model/book-schema.json` §`$defs.Text` | AC1: what an author name may hold |
| `ebook-app/test/generation-one-attempt.test.ts` | the tests |
| `projects/ebook-generator/architecture/module-map.md` §Rules every module keeps (rule 8), row `generation` | AC5, AC6 |
| `projects/ebook-generator/architecture/account-deletion.md` §What every owned item becomes | AC5: the rows the knowledge card adds |

## Out of scope

- Editing `architecture/account-deletion.md` or `architecture/module-map.md` (AC5's and AC6's knowledge halves): a knowledge card
  and the architect.
- Calling `generation.eraseUser` from account closure: the deletion plan's cards.
- Anything of the attempt policy (`p6-f03-11`, `-12`).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (Implementation card) on 2026-12-30, 1 item fixed (the new tests' `recorded.failure` typed for `npm run build`'s type check).

`factory/scripts/pre-review.sh` final output: `OK pre-review p6-f03-17-one-attempt-in-the-worker.m1-gathered: all checks passed` (a: every changed file under a declared module; b: no relative `new URL`; c: a test-only commit (`ca8db5d`) precedes the first `src/` commit; d: no `.only`/`.skip`/`TODO`; e: tree clean).

| AC | Evidence | Met? |
|---|---|---|
| AC1 | `src/modules/generation/index.ts:38,49`: `refuse` also throws for an author the schema's `Text` pattern refuses (the pattern is read from `book-model`'s `bookSchema`, so the two cannot differ). Tests `m1 AC1` x7 (LF, CR, VT, FF, NEL, U+2028, U+2029): `start` rejects, nothing recorded or enqueued (`test/generation-one-attempt.test.ts:567`) | Yes |
| AC2 | `run.ts:113`: a refused save is written to the attempt (`fail`) before `end`. The check failures (free check, judge, sensitive) are already written by `attempt()`'s catch (`fail(key, e.failure)`, `attempt.ts`) before `end`, since `p6-f03-17b` moved the checks inside the attempt: the finding's path (check failure only in `end`'s transaction) no longer exists. Tests `m1 AC2` (`:583`, a trigger makes every `end` crash: 3 runs reject, the failure is on the attempt row, and after the trigger is dropped the last step ends the job with `check`/`overflow`, not `crash`; `:603` the same for a save refused: `save`). The first test passed before the change; the second failed first (`crash` for `save`) | Yes |
| AC3 | `job.ts` `statusOf`: `failure` only when `state === 'ended'`. Tests: `test/generation.test.ts:661` moved to the new contract (no `failure` on a running job after a failed `attempt()`, the failure on the attempt row); `m1 AC3` in `test/generation-one-attempt.test.ts` (a crashing `end`: running, no failure; after `end` runs, ended with the `picture` failure; a succeeded job has none); the `m1 AC2` test also asserts no failure on each running status. Failed first (`m1 AC2`, `m1 AC3` red, 34 of 36), 36 of 36 now | Yes |
| AC4 | Comments at `index.ts:16` (`setup()` makes tables only; the queue is defined by `createGeneration`, before `jobs.start()`) and on `createGeneration`'s doc. No behaviour change | Yes |
| AC5 | `index.ts:81` `eraseUser`. Test `m1 AC5` now counts, by the erased jobs' ids, rows of `generation_jobs`, `generation_attempts` and `generation_steps` (each at least 2 before, 0 after), jobs by user id or book id, attempts and steps with no job row (0), and rows naming an erased book id (0), as well as the other user's rows unchanged. Mutation: with the `delete from generation_attempts` line removed the test fails (`generation_attempts still holds a row of an erased job`); restored, it passes | Yes |
| AC6 | Note for the architect, in the handoff log below: the map's `generation` row needs the interface as built, and `eraseUser(userId, bookIds)`, a plain exported function (as `orders`' is) | Yes (log note) |
| AC7 | `attempt.ts:203`: the comment now says each render that fits keeps its PDF, and only the last is read back | Yes |
| AC8 | `attempt.ts:183`: `leftOf(partRef) <= 0`. Test `m1 AC8` (`:654`): one verdict names a chapter once (1 left), later ones twice; it fails first (the rewrite loop never stops, the judge fake throws after 12 calls) and passes now | Yes |

Round 1 (first run): `npm test` (full suite, with real Typst 0.15.1 through `RENDER_TYPST_PATH` and `RENDER_FONT_DIR`), `npx tsc --noEmit` (exit 0) and `npm run build` (exit 0): 898 tests, 897 pass, 0 skipped, with the real Typst (`test/generation.test.ts`: all its real-engine tests ran and passed). The one failure, `test/pg-shared.test.ts` `High 1: a file whose runner was SIGKILLed...`, timed out while other sessions' runs loaded the machine and passed on its own (16 of 16, twice) and on rerun of its file. `test/generation-one-attempt.test.ts` 35 of 35.

## Review

- Reviewer agent: `reviewer-code`
- Round 1:

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | src/modules/generation/job.ts:73 (`statusOf`); card AC3 | AC3 is not met, and it is an AC in the card, not in Out of scope. The DoD universal gate ("each satisfied, checked off") does not allow a card to close with an AC unticked unless the AC was split off. When the author found that AC3 needs `test/generation.test.ts`, implementer.md §"If you discover you must edit a module the card did not declare" says to stop, log it, and release the card to `todo/` for a re-cut. The author did the first two and then released to `review/` instead. So this does not count as an acceptable scope stop. It is a stated requirement left unmet, which is High. I checked the conflict and it is real: `test/generation.test.ts:661` asserts `{state:'running', failure:{...}}` after a failed `attempt()`. No spec text I found requires `failure` while the job is running. | AC3's own scenario still happens at head. While `end` has not committed, or keeps crashing for up to 3 runs, `status` returns `{state:'running', failure:{...}}`. A progress screen that branches on `failure` shows "failed" before the job has ended. |
| 2 | High | test/generation-one-attempt.test.ts:619-649 (`m1 AC5`) | The test does not check what it is named for, or what AC5 requires: that none of the user's `generation_attempts` or `generation_steps` rows survive, and that no row holds the user's content. It only checks these things: (a) a regex for `user-erase`, `Erase Me Author` and `order-erase` over every row of the three tables; (b) the erased job ids are gone from `generation_jobs`; (c) `count(generation_jobs) = 1`; (d) the other user's rows are unchanged; (e) `status` is null. None of those strings is in an attempt or step row. Attempt rows hold the job id, stage, counts and failure. Steps hold `{assetId, standIn}`, `{pages, overflows}`, the writer's parts, and the check reports. Costs are keyed by bookId and jobId, not userId. `generation_attempts` has no foreign key to `generation_jobs`, and `statusOf` returns null as soon as the job row is gone. I found this by reading the code, not by running a mutation, because I was told to run only the two commits. | Suppose `eraseUser` stops deleting `generation_attempts`, for example by a refactor that drops the first `query`. The test still passes. After closure, the erased user's chapter text and the picture and PDF bytes stay in `generation_steps`. That breaks AC5 and account-deletion.md row 51 (AC30), and no test catches it. The code at head is correct today (index.ts:81-88 deletes the attempts, steps cascade, then the jobs, all in one `tx`). The missing piece is the test that holds it there. |

Notes:
- ca8db5d: `tsc` exits 2 (`eraseUser` does not exist yet, as expected); the test file gives 25 pass, 11 fail, each m1 test on its missing behaviour. 921bdd3: `tsc` exits 0; 35 of 35. Full suite not run.
- AC1 met (the pattern is read from `bookSchema.$defs.Text.not.pattern`, index.ts:38). AC2 met (a refused save is written before `end`, run.ts:111-114). AC5's code is correct; only its test is weak (finding 2). AC8: the loop now terminates.
- AC4, AC6 and AC7 met. The diff touches only the declared modules; tests first. Not a chain card.
````

- Round 2:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| — | — | — | No Critical or High findings | — |

Notes:
- Round 1 High 1 (AC3) fixed: `job.ts:75` reads `failure && job.state === 'ended'`. The only `status` caller in `src` (`orders.order()`) and `order-screen.tsx:54` read `failure` only once ended; no spec needs `failure` while a job runs. Restoring `!== 'succeeded'` fails `m1 AC2` and `m1 AC3`.
- Round 1 High 2 (AC5) fixed: removing the `delete from generation_attempts` line fails `m1 AC5` with "generation_attempts still holds a row of an erased job".
- At fe2b446: `tsc` exit 0; `generation-one-attempt.test.ts` 36/36; `generation.test.ts` 138/138, 0 skipped (real Typst 0.15.1).
- Scope: only `generation/job.ts`, `generation/types.ts` and the two test files; tests (94fe197) before code (fe2b446). Not a chain card.
````

- Closure: passed (`VERDICT: PASS`, round 2).

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-747442ec (implementer of `p6-f03-17-one-attempt-in-the-worker`, coordinator's word): seeded from that card's round 1 (PASS), findings 1 (Medium) and 2-4 (Low) verbatim, AC5 the account-deletion gap of its notes, AC6 the map sync noted for the architect. `milestone: side`; depends on `p6-f03-17b` so it never holds `generation` ahead of A. Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-f266b915 (closer of `p6-f03-17b-rewrite-a-failing-part`, coordinator's word): AC7 and AC8 added, that card's round 1 Lows 1-2, verbatim. Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3 (implementer): done AC1, AC2, AC4, AC5, AC7, AC8 in `ebook-app` branch `card/p6-f03-17-one-attempt-in-the-worker.m1-gathered` (tests first at `ca8db5d`); sent to review. **AC3 not done, a log note only**: `status` showing no `failure` while `state` is `running` is `job.ts:73` (in `generation`), but `test/generation.test.ts:661` (`AC4: a failed attempt keeps its stage and counts, and status names what failed`, p6-f03-10's, not in this card's `modules:`) asserts `{state: 'running', failure: {...}}` after a failed `attempt()`, so the change fails that test and cannot land without editing it. A later card holding `test/generation.test.ts` and `generation` should make it: hide `failure` unless `state === 'ended'` (`giveUp` reads the attempt's own row through `store.latest`, so it is unaffected) and move that test's expectation to an ended job. AC2's check-failure case needed no code: `attempt()` already writes the failure on the attempt before `end` (since `p6-f03-17b` put the checks inside it); only a refused save was left to `end`'s transaction, now written first. **For the architect (AC5, AC6, map sync)**: the map's `generation` row should name `eraseUser(userId, bookIds)`, a plain exported function of `generation` (as `orders`' is), deleting that user's, or their books', `generation_jobs` and `generation_attempts` (`generation_steps` cascade) in one `db.tx`; and the interface `p6-f03-17` built (listed in AC6). `architecture/account-deletion.md` has one line, `generation_jobs`, `generation_attempts` erased (AC30); it lacks `generation_steps` (picture and render bytes, step results: erased with its attempt): a knowledge card adds that row. Nothing calls `eraseUser` yet: the deletion plan's cards do.
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3: released to review/ (round 1). AC1, AC2, AC4, AC5, AC7, AC8 done; AC3 a log note (test/generation.test.ts is outside the modules); AC6 note for the architect
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3: released to in-progress/. round 1 FAIL: 2 High (AC3 status failure while running; AC5 test too weak)
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3 (implementer, round 1 fix; coordinator's word, owner-delegated 2026-12-30, recommended option): `ebook-app/test/generation.test.ts` added to `modules:` (no other open card holds it), so AC3 is built here. Round 1 verdict pasted under `Review`; card back in `in-progress/`. Fixing High 1 (AC3: `statusOf` hides `failure` until the job has ended; the test at `test/generation.test.ts:661` moves to that contract) and High 2 (AC5's test counts the erased jobs' attempts and steps rows by job id and book id, and is shown to fail without the attempts delete).
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3 (implementer, round 1 fix; pre-flight re-run): **High 1 (AC3)**: before: `statusOf` returned `{state: 'running', failure}` once the attempt had failed and `end` had not committed. Change: `job.ts` shows `failure` only when `state === 'ended'` (`types.ts` comment says so); `test/generation.test.ts:661` (p6-f03-10's, `AC4: a failed attempt keeps its stage and counts...`) moved to the new contract, as the coordinator decided: it now expects no `failure` on the running job and reads the failure from the attempt row; new test `m1 AC3` shows the failure appearing only once the job has ended. After: `m1 AC2`/`m1 AC3` failed first, 36 of 36 now. **High 2 (AC5)**: before: the test's regex found none of its strings in attempt or step rows. Change: it counts the erased jobs' `generation_jobs`, `generation_attempts` and `generation_steps` rows by job id (each at least 2 before the erase, 0 after) and by user id and book id, and orphans. After: with the attempts delete dropped from `eraseUser` the test fails, restored it passes. Checks: `npx tsc --noEmit` exit 0; `test/generation-one-attempt.test.ts` 36 of 36; `test/generation.test.ts` with the real Typst (already present) 138 of 138, 0 skipped; `pre-review.sh` all checks passed. `.github/workflows/test.yml` is not on origin/master, so no full suite and no GitHub run. App head `fe2b446`.
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3: released to review/ (round 2). round 1 fixes: AC3 status hides failure until ended, AC5 test counts attempts and steps
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3 (closer): round 2 PASS pasted under `Review`. coordinator 2026-12-30: narrow merge suite; full suite green on GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/52754524277 (branch rebased onto origin/master, head `42bd599`, Success). Merged with `merge-card.sh` (`tsc` and `test/generation-one-attempt.test.ts`, 36 of 36) as `ecb7dad` on the app's master. Interface change for the architect's map sync: `eraseUser(userId, bookIds)` (see the earlier note); `status`' `failure` is shown only once `state` is `ended`.
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3: released to done/. round 2 PASS
