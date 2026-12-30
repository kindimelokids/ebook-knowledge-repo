---
id: p6-f03-08a-suite-author-image-total-start-up
title: "Make the f03 suite's image-total check real, give its jobs an author, and start its worker through the stub entry"
phase: 6
agent: test-writer
reviewer: reviewer-code
status: done
modules: [ebook-app/tests/f03-generation, ebook-app/test/helpers/worker-stub-entry.ts]
depends_on: [p6-f03-08-attempt-policy-tests.m1-gathered]
milestone: C
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-b1f31906
claimed_at: 2026-12-30T17:45:08+0530
branch: card/p6-f03-08a-suite-author-image-total-start-up
created: 2026-12-30
review_round: 1
review_lines: 1
---

# p6-f03-08a-suite-author-image-total-start-up — Three fixes to the f03 suite before `p6-f03-12` un-pends it

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Three edits to `ebook-app/tests/f03-generation`, none of which changes what the suite expects of `generation` except where a criterion says so. They come from `p6-f03-08-attempt-policy-tests.m1-gathered` (AC3 and AC5), which is a planning card and writes no test code. `p6-f03-12` waits for this card, because it un-pends the suite and its AC1 says the suite passes unchanged.

## Acceptance criteria

- [x] AC1 — Given `attempts.test.ts` (the status test near line 145, "images.total is m = max(T, 1 + chapters)") and `support.ts` (`IMAGES = 5`, 3 chapters, so max(5, 4) = 5), when one more job is started with `startJob(w, {imageCount: 2})` and its status is read once its outline is written, then the suite expects `images.total` to be 4 (max(2, 1 + 3)), so a model that uses `imageCount` alone (2) fails. The existing T = 5 check stays. `p6-f03-10` (AC1, AC4) owns m in `generation`'s own test and does not touch this suite.
- [x] AC2 — Given `support.ts`'s `startJob` (the `spec` near line 405), when it builds the job spec, then `spec` carries `author`, a non-empty name (an option may override it), as `generation.start` requires from `p6-f03-17` AC1 on (plan §Generation interface; `p5-author-name-on-the-book`); and `save.test.ts` reads the kept version back once and expects `content.cover.author` to equal that name.
- [x] AC3 — Given `startup.test.ts` (`startWorker`), when it starts the worker, then it runs `test/helpers/worker-stub-entry.ts` (as `test/worker-entry.test.ts` does, with `RENDER_TYPST_PATH` the stub Typst and `RENDER_FONT_DIR` a temporary font folder it removes), not `src/worker/index.ts` with no `RENDER_*` settings; the test that leaves `IMAGE_PROVIDER` unset still expects the worker to stop and name `IMAGE_PROVIDER`, and does not pass because the render check stopped it (it expects the message to name the images setting). Failure it prevents: when `p6-f03-12` un-pends the suite, AC5's and AC6's start-up test fails with "exited with 1 before it was ready: The renderer cannot start: RENDER_TYPST_PATH is not set", whatever `generation` does (round 1 of `p6-f03-17c-render-in-worker`, Medium 1).
- [x] AC4 — Given the suite as run today (`node --import ./test/helpers/tsx-register.ts --test --test-concurrency=1 'tests/f03-generation/**/*.test.ts'`), then it still fails only because `generation` does not exist yet (no import error, no type error: `tsc --noEmit` and `npm run build` clean), `startup.test.ts` run un-pended fails on missing `generation` tables, not on the renderer, and `tests/PENDING` is unchanged (`p6-f03-12` ends it).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/test-writer.md` | role |
| `ebook-app/tests/f03-generation/VERIFY.md` | Settled interfaces items 8-9 and §Run |
| `ebook-app/tests/f03-generation/attempts.test.ts` | the status test (AC1) |
| `ebook-app/tests/f03-generation/support.ts` | `startJob`, `IMAGES` (AC1, AC2) |
| `ebook-app/tests/f03-generation/save.test.ts` | the kept-version read-back (AC2) |
| `ebook-app/tests/f03-generation/startup.test.ts` | `startWorker` (AC3) |
| `ebook-app/test/helpers/worker-stub-entry.ts` | the stub entry and `STUB_TYPST` (AC3) |
| `ebook-app/test/worker-entry.test.ts` | how the stub entry and a temporary font folder are used (AC3) |
| `projects/ebook-generator/plans/feature-03-generation.md` | §Generation interface, rows `generation.start` and `status` |

## Out of scope

- Making the suite pass → `p6-f03-11`, `p6-f03-12`.
- Any other change to what the suite expects.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (test-first card) on 2026-12-30, 1 item fixed (a world build that
  failed part-way left its Postgres open, so `attempts.test.ts` never ended: found on the first hand run, fixed in `support.ts`).

Branch `card/p6-f03-08a-suite-author-image-total-start-up`, head `04b6644` (one commit, tests only, on origin/master `b6d3cc4`; no `src/`
change). Hand run (`tests/PENDING` header command, `tests/f03-generation`): 42 tests, 2 pass, 40 fail, 13 s, exit 1. 39 fail on
`generation does not export stop(...)` (the world build; `generation` on master is `p6-f03-17`'s one-attempt module, with no `stop`
or `on`); the worker start-up test fails on `generation.events (5,000 tries, expiry 900 s) is defined by the worker; found
generation.attempts:2:3600`. The 2 that pass were passing before this card (web `register()` tables; the worker naming an unset
`IMAGE_PROVIDER`). `npx tsc --noEmit` clean; `pre-review.sh` all five PASS; `pending-rule.sh --card` all ok. Full suite: GitHub Actions run
https://github.com/kindimelokids/ebook-app/actions/runs/52751810935 on `04b6644` (`npm ci`, `tsc --noEmit`, `npm test`, `npm run build`):
Success, 7 m 45 s (read from the run page: the API was rate-limited for this host until 18:32).

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | `tests/f03-generation/attempts.test.ts:158` "p6-f03-12 AC5: images.total is m = max(T, 1 + chapters), not T alone": `startJob(w, {book, imageCount: 2})`, held at its first part, expects `images.total` 4 and, once succeeded, `{done: 4, total: 4}`; the T = 5 check at `:145` is unchanged. Fails today at the world build (no `stop`), so its own assertion is not yet reached | yes |
| AC2 | `support.ts:151` `AUTHOR = 'Meera Iyer'`, `:427` `spec.author: o.author ?? AUTHOR`; `save.test.ts:199-200` (the one kept-version read-back, AC3 test) expects `content.cover.author` to be `AUTHOR` | yes |
| AC3 | `startup.test.ts:65-90`: `node test/helpers/worker-stub-entry.ts` in an empty temp folder, `RENDER_TYPST_PATH` = `STUB_TYPST`, `RENDER_FONT_DIR` a temp folder of empty `Charter.ttc`/`Avenir Next.ttc`, all removed in `after`; `:130` the unset-`IMAGE_PROVIDER` test also refuses any mention of the renderer. Master's `startup.test.ts` run by hand on this tree: fails "exited with 1 before it was ready: ... The renderer cannot start: RENDER_TYPST_PATH is not set"; this card's fails on `generation.events` instead | yes |
| AC4 | Hand run above: no import or type error, the suite ends (13 s); `tsc` clean; `tests/PENDING` untouched (diff has no `tests/PENDING`). `npm run build`: green in CI run 52751810935. Deviation, recorded: the worker test now fails on the missing `generation.events` queue, not on missing `generation` tables, because `p6-f03-17` put `generation_jobs` and `generation_attempts` on master; it is the renderer that must not be the cause, and it is not | yes |

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `test-writer`, Sonnet 5.5 at `high`.
- Round 1: PASS, 2026-12-30

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | tests/f03-generation/save.test.ts:199 | `assert.equal(j.spec.author, AUTHOR)` checks the suite's own helper (`startJob`), not `generation`. The check that matters is on line 200 (`content.cover.author`). | None found. It cannot fail for any `generation`, so it adds nothing. |
| 2 | Low | tests/f03-generation/support.ts:416 | `startJob`'s `author` override, which AC2 asks for, is never used by any test. | None found. It is an option nobody uses. A blank-author case would belong to `p6-f03-17`'s own suite anyway. |

Notes:
- At 04b6644: `tsc` exit 0; the hand-run command gives 42 tests, 2 pass (already passing before), 40 fail, each on a named missing piece of `generation`; no import or type error; nothing left behind.
- `pending-rule.sh --card` exit 0. CI run 52751810935: Success, 7m 45s, on 04b6644.
- AC4 wording change acceptable: the renderer is not the cause; the worker fails on `generation`'s own missing `generation.events` queue.
- `support.ts` clean-up fix sound: each resource is undone in reverse order, and the file now ends instead of hanging.
- Each test can pass for a correct implementation and fail for a wrong one (by reading; the runs do not reach AC1/AC2 yet).
- Scope: only `tests/f03-generation` (5 files); `tests/PENDING` and `src/` unchanged.
````

- Low 1: folded, a coordinator exception to rule 6 (coordinator 2026-12-30): the helper-only assertion at `save.test.ts:199` (`assert.equal(j.spec.author, AUTHOR)`) deleted in app commit `de965a6`; the `content.cover.author` check stays.
- Low 2: no change: required by AC2.
- Merge: coordinator 2026-12-30: narrow merge suite; full suite green on GitHub run 52751810935 (test-only one-line change after). `merge-card.sh` with `FACTORY_MERGE_INSTALL='npm ci --offline'`, AI keys emptied, `--suite 'npx tsc --noEmit'` (the suite is listed in `tests/PENDING`): merged as `a6a01cf` on the app's master.
- Closure: Passed (round 1 `VERDICT: PASS`), 2026-12-30. Merged by `merge-card.sh` as `a6a01cf` on the app's master.

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-6ecbcbef (planner, `p6-f03-08-attempt-policy-tests.m1-gathered`; owner-delegated 2026-12-30: recommended option): written for AC3 (finding 3 and the `author` line) and AC5 (`p6-f03-17c` Medium 1) of that card. AC5's coordinator decision allowed the files to go to `p6-f03-12` or to a new card after it; a new card keeps `p6-f03-12`, already at the edge of a day (plan Risk 16), to its own work, and leaves its AC1 ("passes, unchanged") true. Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-b1f31906: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-b1f31906 (test-writer; owner-delegated 2026-12-30: recommended options): branch `card/p6-f03-08a-suite-author-image-total-start-up` at `04b6644`, pushed, not merged. Hand-run command: `cd ebook-app && node --import ./test/helpers/tsx-register.ts --test --test-concurrency=1 'tests/f03-generation/**/*.test.ts'`. Expected today: 42 tests, 40 fail (39 on `generation does not export stop(...)`, 1 on `generation.events` not defined by the worker), 2 pass (pre-existing: web start-up tables; unset `IMAGE_PROVIDER` named). Choices taken as recommended: AC1 is a test of its own (a failure names T = 2 → 4, apart from the D2 status test); the worker is spawned as `test/worker-entry.test.ts` does, plain `node <stub entry>` in an empty temp folder (no repo `.env`, no blob folder in the repo), `test/helpers/worker-stub-entry.ts` unchanged; `support.ts`'s world build now lets go of its Postgres and connections when it fails part-way (without it, `attempts.test.ts` hung for good on today's master, since `generation` exists but lacks `stop`, and left a temp folder behind); AC4's "fails on missing `generation` tables" is now "fails on the missing `generation.events` queue", as `p6-f03-17` put the tables on master. Residual risks: the AC1 and AC2 assertions are not reached until `generation` has `stop` and `on` (`p6-f03-11`/`-12`), so they are proved by reading, not by a run that reaches them; CI does not run this suite (`tests/PENDING` skips it); CI run 52751810935 (Success) is the full-suite evidence.
- 2026-12-30 s-Prashants-MacBook-Pro-b1f31906: released to review/ (round 1), claimed as 's-Prashants-MacBook-Pro-b1f31906'. tests on card/p6-f03-08a-suite-author-image-total-start-up 04b6644; CI run 52751810935 Success
- 2026-12-30 s-Prashants-MacBook-Pro-b1f31906: round 1 PASS; Low 1 folded in `de965a6` (coordinator exception to rule 6), Low 2 no change; merged as app master `a6a01cf`; released to done and cleaned up. `tests/PENDING` still lists `tests/f03-generation` for `p6-f03-11` and `p6-f03-12`.
- 2026-12-30 s-Prashants-MacBook-Pro-b1f31906: released to done/. round 1 PASS
