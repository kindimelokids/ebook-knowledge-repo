---
id: p6-f03-08a-suite-author-image-total-start-up
title: "Make the f03 suite's image-total check real, give its jobs an author, and start its worker through the stub entry"
phase: 6
agent: test-writer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/tests/f03-generation, ebook-app/test/helpers/worker-stub-entry.ts]
depends_on: [p6-f03-08-attempt-policy-tests.m1-gathered]
milestone: C
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-b1f31906
claimed_at: 2026-12-30T17:45:08+0530
branch: card/p6-f03-08a-suite-author-image-total-start-up
created: 2026-12-30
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

- [ ] AC1 — Given `attempts.test.ts` (the status test near line 145, "images.total is m = max(T, 1 + chapters)") and `support.ts` (`IMAGES = 5`, 3 chapters, so max(5, 4) = 5), when one more job is started with `startJob(w, {imageCount: 2})` and its status is read once its outline is written, then the suite expects `images.total` to be 4 (max(2, 1 + 3)), so a model that uses `imageCount` alone (2) fails. The existing T = 5 check stays. `p6-f03-10` (AC1, AC4) owns m in `generation`'s own test and does not touch this suite.
- [ ] AC2 — Given `support.ts`'s `startJob` (the `spec` near line 405), when it builds the job spec, then `spec` carries `author`, a non-empty name (an option may override it), as `generation.start` requires from `p6-f03-17` AC1 on (plan §Generation interface; `p5-author-name-on-the-book`); and `save.test.ts` reads the kept version back once and expects `content.cover.author` to equal that name.
- [ ] AC3 — Given `startup.test.ts` (`startWorker`), when it starts the worker, then it runs `test/helpers/worker-stub-entry.ts` (as `test/worker-entry.test.ts` does, with `RENDER_TYPST_PATH` the stub Typst and `RENDER_FONT_DIR` a temporary font folder it removes), not `src/worker/index.ts` with no `RENDER_*` settings; the test that leaves `IMAGE_PROVIDER` unset still expects the worker to stop and name `IMAGE_PROVIDER`, and does not pass because the render check stopped it (it expects the message to name the images setting). Failure it prevents: when `p6-f03-12` un-pends the suite, AC5's and AC6's start-up test fails with "exited with 1 before it was ready: The renderer cannot start: RENDER_TYPST_PATH is not set", whatever `generation` does (round 1 of `p6-f03-17c-render-in-worker`, Medium 1).
- [ ] AC4 — Given the suite as run today (`node --import ./test/helpers/tsx-register.ts --test --test-concurrency=1 'tests/f03-generation/**/*.test.ts'`), then it still fails only because `generation` does not exist yet (no import error, no type error: `tsc --noEmit` and `npm run build` clean), `startup.test.ts` run un-pended fails on missing `generation` tables, not on the renderer, and `tests/PENDING` is unchanged (`p6-f03-12` ends it).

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

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist (test-first card) on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `test-writer`, Sonnet 5.5 at `high`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-6ecbcbef (planner, `p6-f03-08-attempt-policy-tests.m1-gathered`; owner-delegated 2026-12-30: recommended option): written for AC3 (finding 3 and the `author` line) and AC5 (`p6-f03-17c` Medium 1) of that card. AC5's coordinator decision allowed the files to go to `p6-f03-12` or to a new card after it; a new card keeps `p6-f03-12`, already at the edge of a day (plan Risk 16), to its own work, and leaves its AC1 ("passes, unchanged") true. Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-b1f31906: claimed.
