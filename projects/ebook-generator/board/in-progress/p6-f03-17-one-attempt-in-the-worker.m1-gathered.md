---
id: p6-f03-17-one-attempt-in-the-worker.m1-gathered
title: "One-attempt generation: refuse an author the schema refuses, keep a check failure through a crashing end, no failure while running, erase a user's jobs"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/src/modules/generation, ebook-app/test/generation-one-attempt.test.ts]
depends_on: [p6-f03-17b-rewrite-a-failing-part]
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-a20c58c3
claimed_at: 2026-12-30T14:35:31+0530
branch: card/p6-f03-17-one-attempt-in-the-worker.m1-gathered
created: 2026-12-30
milestone: side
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

- [ ] AC1 — Round 1 Finding 1 (Medium) — src/modules/generation/index.ts:37-42 (`refuse`) — `start` checks only that the author is a non-blank string. The book schema's `Text` (book-schema.json:31-34) refuses line breaks, so an author name `start` accepts can still be one the schema rejects. Concrete failure: An order whose author is "Asha\nRao" is accepted. The whole book is then written, illustrated and rendered (paid AI calls). The `schema` free check fails on `cover.author`, and the job ends `attempts-failed`. `start` could have refused it with nothing recorded.
- [ ] AC2 — Round 1 Finding 2 (Low) — src/modules/generation/run.ts:110-117 (`giveUp`), job.ts:49-58 — A check failure (free check, judge, sensitive) is only written to the attempt inside `end`'s transaction. If `end` itself crashes on every retry, `giveUp` cannot find it and records a `crash`. Concrete failure: A database blip during `end` on all 3 runs of a book with an overflow on chapter 2. `status` then says "crash at checking … crash retries are used" instead of "the overflow check failed on chapter 2", and the user sees the wrong reason.
- [ ] AC3 — Round 1 Finding 3 (Low) — src/modules/generation/job.ts:73 (`statusOf`) — `failure` is shown while `state` is still `running`. That happens when the attempt has recorded its own failure but `end` has not committed yet, or keeps crashing. Concrete failure: Between the attempt's `fail()` and `end()` (or for up to 3 crashing runs), a progress screen polling `status` gets `{state: 'running', failure: {...}}`. A screen that branches on `state` shows "still making"; one that branches on `failure` shows "failed" before the job has ended.
- [ ] AC4 — Round 1 Finding 4 (Low) — card AC4 vs src/modules/generation/index.ts:49-52 — AC4 says `generation.setup()` defines `generation.attempts`. The code defines it in `createGeneration`, which is what plan §Generation interface's `createGeneration` row says; `setup()` stays the migrations only. The test at test/generation-one-attempt.test.ts:459 is named for `createGeneration`. Concrete failure: No failure scenario identified. The queue is defined before `jobs.start()` in the worker, as the plan requires. The card text and the plan disagree, and a later reader may look for the queue in `setup()`. (Here: a comment at `setup()` and `createGeneration` saying where the queue is defined, and why, so the code is the one place a reader needs.)
- [ ] AC5 — Round 1 notes, module map rule 8 — `generation_jobs` holds `user_id` and the order's author name (in `spec`), and `generation` has no `eraseUser(userId, bookIds)` (the map row names it). Given a user's jobs and their attempts and steps, when `generation.eraseUser(userId, bookIds)` runs, then no row of `generation_jobs`, `generation_attempts` or `generation_steps` holds that user's id, author name or content, and another user's jobs are untouched; a test in `test/generation-one-attempt.test.ts` asserts it. **The knowledge half is not this card's:** `architecture/account-deletion.md` has no row for `generation_jobs` (nor `generation_attempts`, `generation_steps`); add the row via a separate knowledge card, which also says what `eraseUser` does to each table, so this card's implementer builds to it if it lands first.
- [ ] AC6 — Round 1 notes, map sync (not this card's file) — The map's `generation` row (`architecture/module-map.md`, rule 7) does not show the interface `p6-f03-17` built: `createGeneration` is `async`, returning `{start, attempt, status}`; `Policy` `{maxAttempts, lateAt, endAt}`; `status` is the plan's shape plus `failure`, `null` for a job never started; `JobSpec.author`; `AttemptFailure` kinds `writer`, `picture`, `page-fit`, `check` (with `check`: a free check's name, `judge` or `sensitive`, and `failures`), `crash` and `save`. A code card in `ebook-app` does not hold `module-map.md`: **this is a note for the architect** (the next card holding the map), and this card meets it by naming any interface change of its own (AC5's `eraseUser`) in its handoff log for that sync.
- [ ] AC7 — `p6-f03-17b-rewrite-a-failing-part` Round 1 Finding 1 (Low) — src/modules/generation/attempt.ts:203 — The comment "Only the render that fits is read back, so only its PDF is kept" is no longer true. Each render that fits is stored as a step with its PDF bytes in `generation_steps`, and that now includes renders whose book then fails a check and is written again. Concrete failure: A book the judge fails twice keeps 3 screen PDFs in `generation_steps` for one attempt, not 1. The next reader of the comment will think only one is kept. This is storage growth only: no wrong output and no lost work.
- [ ] AC8 — `p6-f03-17b-rewrite-a-failing-part` Round 1 Finding 2 (Low) — src/modules/generation/attempt.ts:183 — The "no regeneration left" check is `leftOf(partRef) === 0`, not `<= 0`. The loop only stops because no verdict names the same part twice. Concrete failure: No failure scenario found. `validator.judge` reports each chapter once, and `freeVerdict` removes repeated parts. Only a verdict that named one chapter twice in a round could take `left` below 0, and the bound would then be lost.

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

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-747442ec (implementer of `p6-f03-17-one-attempt-in-the-worker`, coordinator's word): seeded from that card's round 1 (PASS), findings 1 (Medium) and 2-4 (Low) verbatim, AC5 the account-deletion gap of its notes, AC6 the map sync noted for the architect. `milestone: side`; depends on `p6-f03-17b` so it never holds `generation` ahead of A. Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-f266b915 (closer of `p6-f03-17b-rewrite-a-failing-part`, coordinator's word): AC7 and AC8 added, that card's round 1 Lows 1-2, verbatim. Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3: claimed.
