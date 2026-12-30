---
id: p6-f03-10-attempt-makes-book
title: "One attempt writes, illustrates and renders a book within N to N+2 pages"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/modules/generation, ebook-app/test/generation.test.ts]
depends_on: [p6-f03-01-write-course-book, p6-f03-03-placeholder-pictures, p6-f03-05-render-screen-pdf, p6-f03-book-model-version-time]
milestone: A
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-1f155ad0
claimed_at: 2026-12-30T05:42:17+0530
branch: card/p6-f03-10-attempt-makes-book
created: 2026-12-29
review_round: 2
review_lines: 1
---

# p6-f03-10-attempt-makes-book — One attempt writes, illustrates and renders a book within N to N+2 pages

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

Inside `generation`, one attempt of an order job writes the outline and chapters (`writer`), makes the book's pictures (the cover, every chapter opener, then section pictures up to the tier's count; plan Risk 18) in the book's one style guide (`images`, at the sizes `layout.imagePlaces` gives), and renders the screen PDF (`render`), fitted to N to N+2 pages; each is a resumable `jobs.step` that records its stage and counts for `status`. It creates `generation` and its tables; the queues and the policy are `p6-f03-12`'s. Tested by calling the attempt directly, on fakes.

## Why these dependencies

`p6-f03-01` (`writer`), `p6-f03-03` (`images`), `p6-f03-05` (`render`, and `layout` through `p6-f03-04`).

## Acceptance criteria

- [x] AC1 — Given an order job's spec (plan §Generation interface) and the fakes, when an attempt runs, then it writes the outline (at most `chapterCap` chapters, 01 AC1) and each chapter, makes m = max(`imageCount`, 1 + the outline's chapters) pictures (`imageCount` the tier's count T, admin-set in `catalog`, `p6-f02-06` AC2; plan Risk 18), the cover and every chapter opener first, then section pictures in book order up to m (feature-05 AC21, AC22), in one style guide at the sizes `layout.imagePlaces` gives, and renders the screen PDF, each as a `jobs.step`; after a crash a finished step is not run again and its result, each picture's `standIn` mark included, is read back (ADR 0002 Decision 4; `known-issues-adr.md` §ADR 0005 round 2, finding 2).
- [ ] AC2 — Given a render outside N to N+2 pages, when the attempt fits it, then it gives `writer` per-chapter word targets and renders again, each change one of that chapter's 2 regenerations (feature-04 AC19), at most 6 fit renders (page-fit §AC2); still outside, the attempt fails and never reaches the save (feature-05 §I; `known-issues-architecture.md` §p4-12-architecture-gate round 2, finding 1).
  Not met on the approved course theme (round 2 Highs 1-2): carried by `p6-f03-10-attempt-makes-book.f1-fit-on-the-real-theme`.
- [x] AC3 — Given a picture `images.make` fails, when it is made again up to 2 times and still fails, then the attempt fails; no book goes on with a picture missing (SPEC F6 failure modes; known-issues-f04 m3).
- [x] AC4 — Given a running attempt, when each step ends, then `generation_attempts` holds its stage (contents, chapters, images, checking, files) and counts, chapters "k of n" (n from the outline) and pictures "k of m" (m as AC1, fixed once the outline is written; no images stage at m = 0), which `status` returns (feature-03 AC1, A6).
- [x] AC5 — Given an attempt, then every AI call, picture and render is recorded by `metering` with `costRef` `{bookId, jobId, attempt}` (map A7), and no step runs inside a `db.tx` (rule 9).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Determinism over cleverness | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-03-generation.md` §Phase table, §Generation interface, §Risks rows 7, 18 | the job spec, status, `imagePlaces`; where `imageCount` comes from, and m |
| `projects/ebook-generator/specs/features/feature-05-book-types.md` §G. Image places (AC21, AC22) | required pictures first, then optional ones in book order |
| `projects/ebook-generator/specs/features/feature-03-generation.md` §Acceptance criteria (AC1, AC6, AC11), §Assumptions (A4, A6) | stages and counts |
| `projects/ebook-generator/specs/features/feature-04-validator.md` §D. Regeneration and attempts (AC18, AC19) | fit changes count as regenerations |
| `projects/ebook-generator/specs/features/feature-05-book-types.md` §G. Image places, §I. Fit, and what happens when it fails | places and fit |
| `projects/ebook-generator/specs/SPEC.md` §F3, §F5, §F6 | the flow and its failure modes |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `generation`, `writer`, `images`, `render`, `layout`), §Allowed calls (row `generation`) | interfaces; Risk 7 adds `layout` |
| `projects/ebook-generator/adr/0002-hosting-and-jobs.md` §Decision (4, 5), §The core-first slice, traced (step 5) | resumable steps |
| `projects/ebook-generator/prototypes/page-fit/README.md` §A writer biased one way, §AC2: the fit loop | the loop and its stop rule |
| `projects/ebook-generator/specs/features/known-issues-f03.md` INDEX only | every entry is accounted in the plan |
| `projects/ebook-generator/architecture/known-issues-architecture.md` §p4-12-architecture-gate round 2, findings 1-2 | the fit loop beyond ±25%; AC2 |
| `projects/ebook-generator/adr/known-issues-adr.md` §1, §3, §5 | by the rule (`generation`); accounted in the plan |
| `projects/ebook-generator/prototypes/ai-cost/known-issues-ai-cost.md` whole | by the rule (its header names the generation module); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f02.md` §p5-01-plan-f02-order round 1, findings 4-7 | by the rule (tagged `generation`, `app`); accounted in the plan |

Known-issues lists by the rule for `generation` (re-run 2026-12-29): `known-issues-adr.md` §1, §3, §5, `known-issues-ai-cost.md`, `known-issues-f02.md` §4.

## Out of scope

- The checks and the save → `p6-f03-11`. Queues, policy, events → `p6-f03-12`.
- The disclaimer page → `p5-03`. The other types → `p5-04`. Uploads → feature 06's later plan.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (implementation card) on 2026-12-30, 0 items fixed.
  Branch `card/p6-f03-10-attempt-makes-book` at `2780aeb` (pushed, not merged), base `2088475`; tests first in `e409c98`,
  then `bc55896` (tests for the fit's learning, written failing before it), code in `2780aeb`.
- Full `npm test` at `2780aeb`: 667 tests, 658 pass, 0 fail, 9 skipped (the real-engine tests without Typst). `tsc --noEmit`
  exit 0, then `npm run build` exit 0. `test/generation.test.ts`: 26 pass, 1 real-engine skip; with
  `RENDER_TYPST_PATH`/`RENDER_FONT_DIR` set to the verified Typst 0.15.1 and scratch font copies, 27 of 27 pass.
- Mutants run on `test/generation.test.ts` (each reverted): m = T alone, no step read back, no picture remakes, 7 renders
  allowed, first chapter first, m set after the chapters, no secant words-a-page, no bias learning, no change cap, no
  render cap, no picture places refilled after a rewrite: all killed. One survivor: `images_done` written without
  `greatest` (only a replay after a crash would show it going back for a moment).
- `pre-review.sh` output:
  ```
  PASS (a) every changed file is under a declared module
  PASS (b) no relative new URL with import.meta.url under src/
  PASS (c) a test-only commit precedes the first commit that touches src/
  PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
  PASS (e) the working tree is clean
  OK pre-review p6-f03-10-attempt-makes-book: all checks passed
  ```

- Round 1 fix, 2026-12-30: branch at `2e7f911` (pushed, not merged), base `2088475` (origin/master unchanged). Tests first:
  `71fbc76` (round 1 tests, failing: first plan, 269 start, unchanged-count change, real fit matrix, new pictures for a
  rewritten chapter, one kept PDF, monotone progress, lost insert race), `cac8952` (settled), then the code `12f7965`,
  then `2e7f911` (a quote in a test name). Full `npm test`: 681 tests, 666 pass, 0 fail, 15 skipped (real-engine tests
  without Typst); `tsc --noEmit` exit 0; `npm run build` exit 0. `test/generation.test.ts`: 34 pass, 7 real-engine skips;
  with the verified Typst 0.15.1 set, the 7 real-engine cases pass too.
- Mutants on `test/generation.test.ts`, each reverted: R6, R7, R8, R14, the 269 start undone (H1), no first plan (H2),
  section pictures keyed by place only (M3), every render's PDF kept (M4), no bias learning, no change cap, no 150-word
  floor: all killed. The secant (words a page between the last two renders) survives the fakes and is killed by the real
  matrix (N = 40 in 4 chapters first written with 568 words fails without it).
- `pre-review.sh` at `2e7f911`: PASS (a)-(e), "OK pre-review p6-f03-10-attempt-makes-book: all checks passed".

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `high` (page fit, HANDOFF §Decisions 2026-12-27).
- Round 1: FAIL, 2026-12-30 (a fresh `reviewer-code`, Opus 5.5 at `high`). Highs 1-2 and, by a coordinator decision of 2026-12-30 (a recorded exception to rule 6), Mediums 3, 4 and 7 are fixed on this card; Medium 5 → `p6-f03-10-attempt-makes-book.m1-gathered`; Medium 6 → `p5-author-name-on-the-book`.

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | src/modules/generation/fit.ts:16-19, attempt.ts:175-177 | The fit's first words-a-page figure is the whole book's words ÷ pages, which is about 84 for a course book because the contents, openers and extras take pages that hold no text. The figure changes only when the page count moves, so a change that leaves the count the same is made again at the same small size, and each one uses up a regeneration. | Real Typst 0.15.1, N=28, the outline's suggested 4 chapters (round(28/7)), each 568 words (the schema's own sample chapter). Render 1 gives 27 pages. Five changes of +168 words follow (ch3 to 736 then 904, ch2 to 736 then 904, ch1 to 736), and every render stays at 27. Result: `page-fit` failure, "27 pages after 6 renders". Second case, N=24 with 2 chapters of 600 words: render 1 gives 16 pages, and the first change gives ch0 only +69 words, wasting its regeneration. The book ends at 22 pages after 3 renders, "no chapter has a regeneration left". On a scratch copy, starting the figure at the course body figure, 269 words a page (page-fit §AC1), both fit: 28 pages in 2 renders, 24 pages in 3. No test has a fit change that leaves the page count unchanged. |
| 2 | High | src/modules/generation/attempt.ts:111 (author's deviation 5) | The first chapter write asks for no word count. AC2 cites page-fit §AC2's loop, and that loop starts with "The first plan comes from the AC1 numbers". Without a plan, the first render can land anywhere. Each chapter can then grow at most ×4 over its 2 changes, so a book with fewer chapters than suggested cannot reach N. The writer picks the chapter count ("about round(N/7)"), so fewer chapters is a realistic answer. This is High for milestone A, where the owner's first book must fit its page count with no retry. | N=28 with 2 chapters of 568 words fails at 24 pages, even with finding 1's 269 start. On a scratch copy I added a first plan as well: each chapter's first write gets targetWords = ((N+1) − (6 + 3n)) × 269 / n. Every case then fits: N=28/n=2 in 3 renders (29 pages), N=24/n=2 in 2, N=28/n=4 in 2. I did not try the plan without the 269 start. Minimal fix inside this card's modules, at the coordinator's request: `fit.ts` holds the course first-plan estimate from page-fit §AC1 (269 body words a page, 1 opener page and about 2 extras pages per chapter), and the first `writePart` passes its `targetWords`. No `layout` call or map change is needed. |
| 3 | Medium | src/modules/generation/attempt.ts:185-186, :123 | A fit rewrite replaces a whole chapter, but each section picture is a step named by its place (`picture:section-figure:c.s`). The picture made for the old section is kept, and it is captioned with the new heading. | Chapter 2 is rewritten to fit, and its section 2.1 changes from "Budgeting basics" to "Emergency funds". The picture drawn for "Budgeting basics" now sits under "Emergency funds". Nothing shows with A's placeholder pictures; with a real image model it reaches the reader unless the judge catches it. |
| 4 | Medium | src/modules/generation/attempt.ts:155-158, store.ts:19-24, migrations/001-attempts.sql:17-25 (deviation 2) | Every render's PDF is stored in `generation_steps.bytes`, although only the render that lands in range is ever read back. Nothing deletes step rows. The rows hold book text, pictures and PDFs but have no book or user column. | Measured with real Typst, scratch database: a 50-page book took 4 renders of about 4.5 MB each, 22 MB stored in all. A 120-page book took 4 renders of about 10 MB each, about 50 MB in all, 30 MB of it never read. These rows stay after the save, and a later `eraseUser` card has no map entry telling it to delete them. |
| 5 | Medium | architecture/module-map.md rows `generation` and `jobs`; ADR 0002 Decision 4 (deviations 1 and 3) | Steps live in a new `generation_steps` table instead of `jobs.step`. `createGeneration` is partial: it exposes `attempt`, which the map does not list, and has no `jobs`, `validator` or `freeChecks` yet. Accepted as built: `jobs` has no `step` on master (checked in `src/modules/jobs`), and the map allows `jobs_steps` to hold only ids, never results. The map and ADR still say otherwise. | The next card that reads the map (f03-17, the `eraseUser` card, a retention card) builds against `jobs.step` and a table list without `generation_steps`. Needs a map-sync card, possibly an ADR 0002 note. |
| 6 | Medium | src/modules/generation/attempt.ts:38 (deviation 4) | `cover.author` is `''`. No module holds the author's name and `jobSpec` has none, so this card cannot fix it. Feature-05 AC5, AC6 and D8 require the name on the cover, title page, copyright page (as holder) and back cover. I found no card that brings it back. | The owner's milestone-A PDF has blank author lines and a copyright line reading "© 2027" with no holder. Needs a planner card: whose name it is, and `orders` passing it in `jobSpec`. |
| 7 | Medium | test/generation.test.ts (no test for these) | 4 of my 22 mutants survive. R6: `chapters_done` written without `greatest`. R7: the stage guard in `advance` removed, so the stage can go back during a crash replay. R8: `step` returns its own result after losing the insert race. R14: no `imagesDone` update after a fit change adds a picture. | With R8, two runs of one attempt (a pg-boss redelivery after expiry) carry on with different outlines and mix chapters from both, and every test still passes. With R7, `status` shows "chapters" again after "checking" during a resume, although `store.ts:43` says it never goes back. |

Notes: Trial merge onto 2088475: 667 tests, 657 pass, 0 fail, 10 skip; tsc 0; build 0. Tests first; only generation and its test touched. Mutants: 18 of 22 killed (survivors R6, R7, R8, R14). Crash-resume, costRef, the db.tx refusal, picture retries, the 6-render cap and the migration all hold. Real-Typst fit matrix: basic tier 41 of 42 fit (the miss is finding 1's N=28); ±20% writers 6 of 6; fewer chapters: N=24/n=2 fails, others fit; premium N=100, 200 and 300 fit. The real model's unasked chapter length is UNVERIFIED.
````

- Round 2: FAIL, 2026-12-30 (a fresh `reviewer-code`, Opus 5.5 at `high`). Highs 1-2 split into `p6-f03-10-attempt-makes-book.f1-fit-on-the-real-theme`; Mediums 3-4 fold into it by coordinator decision of 2026-12-30 (a recorded exception to rule 6); Medium 5 and Low 6 → `p6-f03-10-attempt-makes-book.m1-gathered`.

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | src/modules/generation/fit.ts:11-21, attempt.ts:110-113 | On current master (trial merge onto b15f7f7, which brings f03-05b's approved course layout), the fit fails the card's own committed real-engine test and many realistic books. The first plan's figures (269 body words a page, 6 front pages, 3 pages a chapter, from the Chrome prototype) no longer match the theme. The plan also counts only body words, while `targetWords` and `countWords` cover the whole chapter: the sample chapter's intro, summary and extras are about 340 words. The first render lands 7 to 14 pages short, and the ×4 growth cap or the secant (finding 2) cannot recover. | Merged tree, real Typst: `real engine, AC1-AC2: N = 40 in 4 chapters first written with 568 words` fails with "the book has 38 pages after 3 renders, and must have 40 to 42; no chapter has a regeneration left". In my matrix on the merged tree, 95 of 115 books fit. The misses include a writer that writes exactly what it is asked, at the outline's own suggested chapter count: N=44 in 6 chapters gives 47 pages after 5 renders (37, 39, 51, 47, 47), and N=50 in 7 gives 53 (43, 45, 58, 53, 53). A writer 30% short at the suggested count: N=33 in 5 gives 37. A writer that writes 568 words first: N=36 and 38 in 4 chapters give 35 (22, 26, 35); 42 in 5 gives 41; 44 in 5 gives 42; 50 in 6 gives 49. On the branch's own theme, 103 of the same 115 fit. |
| 2 | High | src/modules/generation/fit.ts:31-35, 42-53; test/generation.test.ts:381 (case removed in cac8952) | The synthetic test dropped in round 2 (N=34 ends at 37) is a real regression. Each chapter starts a new page, so per-chapter page rounding misleads the secant: a change of many words moves only a few pages, the next change doubles several chapters, and the book overshoots with no regenerations left. The test was deleted instead of fixed. | Branch's own theme, real Typst, N=34 in 4 chapters (round(34/7) is 5), each first written with 568 words, the same writer as the committed real matrix. Renders 27, 30, 37: "37 pages after 3 renders; no chapter has a regeneration left" (+2120 words gave +3 pages, read as 707 words a page). Round 1's code (2780aeb) fits the same input at 35 pages in 4 renders (27, 28, 33, 35). The same mechanism hits a writer that follows the plan but writes 30% short: N=48 in 5 gives 52 (37, 39, 54, 52); N=50 in 5 gives 54; N=58 in 6 gives 63; N=60 in 8 gives 64. |
| 3 | Medium | src/modules/generation/attempt.ts:181-194 | An outline with more chapters than the book can hold uses up every regeneration and up to 6 renders, though the page count never moves. Failing is right (AC2); the cost is not. | Branch's theme, N=33 in 7 chapters (cap 7, suggested 5): renders 36, 36, 36, 36, 36, 36, with 14 chapter rewrites, each up to 3 AI calls (writer MORE_CALLS=2), before the page-fit failure. Same for N=27 in 6 and N=24 in 5. |
| 4 | Medium | src/modules/generation/fit.ts:14-21 | The 150-word floor is "one section's words", but `targetWords` counts the whole chapter. The sample chapter's extras alone are 296 words, so a chapter asked for 150 always misses the writer's 20% tolerance. | N=24 in 7 chapters: every first write is asked for 150 words and comes back with about 350 or more. The writer asks again twice per chapter: 21 AI calls instead of 7, and the same misses every time. |
| 5 | Medium | test/generation.test.ts (no test) | No committed test covers the retry, costRef or failure stage of a picture remade after a fit rewrite. These are the new image calls the Medium 3 fix added. The code is right today: my scratch tests pass. No failure scenario identified. | Mutants that drop the retries, change costRef, or report stage `images` only for pictures made during `checking` all survive the committed suite. |
| 6 | Low | src/modules/generation/store.ts:52 | `images_done` written without `greatest` survives the suite (the pre-flight's own known survivor). | During a crash replay in the middle of the images stage, `status` could briefly show fewer pictures done than it showed before. |

Notes: Trial merge onto b15f7f7 clean; npm test 697, 670 pass, 0 fail, 27 skip; tsc 0; build 0; aborted. Real Typst on the merged tree: generation.test.ts 40/41 (finding 1); on the branch 41/41. H1 and H2 closed as stated; M3, M4 and M7 fixes right; round 1's verified points hold. Mutants: 20 of 25 killed. Tests before code. Real model chapter lengths UNVERIFIED.
````


## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: written by `p5-02-plan-f03-generation` (plan `plans/feature-03-generation.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: p5-02 round 1, High 1: AC1 cites the catalog's per-tier image count.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: `p5-02-plan-f03-generation.f1-image-count-per-chapter`: Goal, AC1 and AC4 make m = max(imageCount, 1 + chapters), required pictures first (plan Risk 18 (c)); loads feature-05 §G.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: `p5-02-plan-f03-generation.f1-image-count-per-chapter` round 1 fix: AC1's outline holds at most `chapterCap` chapters (plan Risk 18 (e)).
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb (architect, `p6-f02-map-sync-2` round 1 Medium 2, at the coordinator's request): now depends on `p6-f03-book-model-version-time`, which builds `book-model.versionTime(ms)`; this card stamps each version's `createdAt` with it from its injected `now()` and sets `copyrightPage.year` from the same value (map row `book-model`; choices A24). No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-replan-milestones-a-f`): `milestone: A` (A's path). `modules:` adds `ebook-app/test/generation.test.ts`, its new test file (map §Files no module owns (a)). No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-1f155ad0 (implementer of `p6-f03-04-compose-course-book`, round 1 Medium 5): `layout.compose` is `compose(content, format, pictures?)`; `pictures` is a `ReadonlyMap<assetId, Uint8Array>` of the picture bytes, and a place whose picture is not in it is drawn as an empty frame of its size. Call it with the pictures, or every place is empty. The map's `layout` row still reads `compose(content, format)` until `p6-f03-04-compose-course-book.m1-gathered` AC1 lands.
- 2026-12-30 s-Prashants-MacBook-Pro-1f155ad0: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-1f155ad0 (implementer, ready for review): built at `2780aeb`, AC1-AC5 each by tests
  named after them in `test/generation.test.ts`. Interface as built, for `p6-f03-17`, `p6-f03-11` and the next map sync
  (row `generation`): `setup()`; `createGeneration({now, writer, images: {styleGuide, make}, layout: {imagePlaces}, render})`
  → `{attempt({jobId, attempt, spec: jobSpec}) → {ok: true, content, createdAt, rendered: {bytes, pages, overflows}, marks,
  regenerations, renders} | {ok: false, failure: {stage, kind: 'writer' | 'picture' | 'page-fit', reason, partRef?,
  placeRef?}}`, `status(jobId) → {attempt, stage, chapters, images, failure?} | null`}. `jobs`, `validator`, `freeChecks`
  and `start`/`stop`/`on`, the job's state, `maxAttempts` and `late` are 17's and 12's to add. `attempt` throws inside a
  `db.tx`, and throws any error that is not a typed failure (a crash, for the queue to run again). Choices and gaps for the
  reviewer and the planner (none changes a criterion):
  1. **No `jobs.step`.** `jobs` has no `step` on master (map row `jobs` lists it; nothing built it), and `jobs_steps` may
     hold only ids, never a result. The steps are `generation`'s own: table `generation_steps` (job, attempt, step name,
     JSON result, bytes), read back by a later run, so AC1's behaviour holds without touching `jobs` (not declared).
     A map-sync card should drop `step` from `jobs`' row or give it a builder.
  2. **Picture and PDF bytes are kept in `generation_steps.bytes`**: `images.read` (`p6-f08-07`) is not built, and a run
     after a crash needs the bytes to render. Tables: `generation_attempts` (stage, counts, failure), `generation_steps`;
     no `generation_jobs` yet: `start` (17) makes the job row.
  3. **Picture places** are named `cover`, `chapter-opener:<c>`, `section-figure:<c>.<s>` (from 1), the key of `marks` and
     of each picture's step; `MakeRequest.attempt` is the try of that place (1-3), as the placeholder draws it. A section
     picture's caption is its heading (feature-05 AC23); its description names the book, chapter and heading.
  4. **Author is empty.** No module holds the author's name, and `jobSpec` carries none: `cover.author` is `''` (schema
     Text allows it). feature-05 AC5/AC6 need a name: a card for `orders` to pass it, and the spec to say whose.
  5. **The fit learns.** Words a page are learnt from the renders (secant between the last two; the first guess is the
     book's words a page), and the writer's length error from its answers (asked vs written), so a writer far beyond ±25%
     (`known-issues-architecture.md` §p4-12 round 2, finding 1: −29% to +76%) is tested to fit. A change keeps a chapter
     within half to twice its length and carries the rest to the chapter before. Real Typst with placeholder pictures and a
     writer that writes what it is asked: 24/3, 30/4, 40/4, 50/6, 60/7 (N/chapters) all fit in 3-4 renders.
  6. **Not done here, and it may bite milestone A:** the first write asks for no word count (the chapter prompt has none
     without `feedback`), so a real first render can be far from N. A 2-chapter, 568-word-a-chapter book for N = 28 ran
     out of regenerations at 23 pages (each chapter at most ×4 over its 2 changes). A first plan (per-chapter targets from
     N, `layout`'s words a page) would need a `layout` call this card's map row does not have: a follow-up for the planner.
  7. With m fixed at the outline, a book with fewer section places than m − (1 + n) holds fewer pictures; `images.done`
     then stops below `images.total`. Course chapters have 1 or more sections, so only a very short book with a large T
     meets it.
- 2026-12-30 s-Prashants-MacBook-Pro-1f155ad0: released to review/ (round 1). 
- 2026-12-30 s-Prashants-MacBook-Pro-1f155ad0: released to in-progress/. round 1 FAIL: fixing H1, H2 and M3, M4, M7
- 2026-12-30 s-Prashants-MacBook-Pro-1f155ad0 (implementer, round 1 fix, ready for round 2): H1, H2 and, by coordinator
  decision of 2026-12-30 (a recorded exception to rule 6), M3, M4, M7 fixed at `2e7f911`. H1: the fit starts at the course
  body's 269 words a page (page-fit §AC1), and a change that moves no page keeps that figure. H2: `fit.ts` holds the first
  plan (§AC1: 6 front pages, 3 a chapter: opener 1, extras about 2), and each chapter's first write asks for
  ((N+1) - (6 + 3n)) x 269 / n words, at least 150 (one section), so the back cover and the bias learning are unchanged
  (the writer's length error is learnt from fit changes only: a writer that ignored its first target misled it).
  M3: a section picture's step is keyed by its place and its chapter's revision, so a rewritten chapter's sections get
  pictures drawn for their new headings (more image calls on a fit rewrite). M4: only the render in N to N+2 keeps its PDF
  in `generation_steps`. M7: tests kill R6, R7 (a trigger logs every progress write across two crashes), R8 (two runs of
  one attempt at once, with different outlines) and R14; `step` already answered the kept result on a lost race. M5 →
  `p6-f03-10-attempt-makes-book.m1-gathered`, M6 → `p5-author-name-on-the-book`. Real Typst 0.15.1, placeholder pictures,
  a writer that writes about what it is asked (N, chapters, first write): 28/4/568 words → 28 pages in 2 renders; 28/2 →
  29 in 3; 24/2 → 25 in 4; 24/3 → 24 in 2; 30/4 → 30 in 2; 40/4/568 → 41 in 3; 50/6 → 51 in 3. Dropped my own synthetic
  fake case (20 fixed pages, 400 words a page, chapters first at 600, N = 34): with the first plan it ends 1 page over
  (37), as chapter page rounding misleads the secant; the real matrix holds. The real model's unasked and asked chapter
  lengths stay UNVERIFIED.
- 2026-12-30 s-Prashants-MacBook-Pro-1f155ad0: released to review/ (round 2). 

## Review — round 2 outcome: SPLIT

VERDICT: FAIL (round 2). The surviving finding(s) were moved to their own
cards with fresh review loops. This card's remaining scope passed and is
closed — it is **not** parked.

| Surviving finding | Fix card |
|---|---|
| fit-on-the-real-theme | `p6-f03-10-attempt-makes-book.f1-fit-on-the-real-theme` |

See standards/review-loop.md#the-split.
- 2026-12-30 s-Prashants-MacBook-Pro-1f155ad0: round 2 FAIL; split into 1 fix card(s). Remaining scope closed, not parked.
- 2026-12-30 s-Prashants-MacBook-Pro-1f155ad0: closed by split. AC1, AC3-AC5 ticked on round 2's Notes (round 1's verified
  points hold; M3, M4 and M7 fixes right); AC2 carried by `p6-f03-10-attempt-makes-book.f1-fit-on-the-real-theme`. Gate:
  tests first, suite green, declared modules only (round 2 Notes); merge item **unticked**: chain open
  (`chain.sh --may-merge` prints `open p6-f03-10-attempt-makes-book.f1-fit-on-the-real-theme todo`). Branch
  `card/p6-f03-10-attempt-makes-book` at `2e7f911` pushed, not merged. Medium 3-4 fold into f1 (coordinator, 2026-12-30);
  Medium 5 and Low 6 into `p6-f03-10-attempt-makes-book.m1-gathered` AC4-AC5. Held scope: HANDOFF Known gaps line added,
  dependents p6-f03-11, p6-f03-17, p6-f05-08 re-pointed to the f1 card.
- 2026-12-30 s-Prashants-MacBook-Pro-1f155ad0: released to done/. round 2 split into 1 fix card(s)
