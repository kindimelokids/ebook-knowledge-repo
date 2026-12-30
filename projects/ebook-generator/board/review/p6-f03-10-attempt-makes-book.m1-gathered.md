---
id: p6-f03-10-attempt-makes-book.m1-gathered
title: "The map and ADR 0002 catch up with generation's own steps: generation_steps, no jobs.step, and the attempt's interface"
phase: 6
agent: architect
reviewer: reviewer-architecture
status: review
modules: [projects/ebook-generator/architecture/module-map.md, projects/ebook-generator/adr/known-issues-adr.md, ebook-app/src/modules/generation, ebook-app/test/generation.test.ts]
depends_on: [p6-f03-10-attempt-makes-book.f1-fit-on-the-real-theme, p6-f03-17-one-attempt-in-the-worker, p6-f03-08-attempt-policy-tests.m1-gathered]
milestone: side
repo: knowledge-repo
severity: Medium
source: review of p6-f03-10-attempt-makes-book round 1, 2026-12-30
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-c24486af
claimed_at: 2026-12-30T22:07:01+0530
branch: 
review_round: 1
review_lines: 1
---

# p6-f03-10-attempt-makes-book.m1-gathered — The map and ADR 0002 catch up with generation's steps

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered: finding 5 (Medium) of `p6-f03-10-attempt-makes-book` round 1 (FAIL, 2026-12-30, a fresh `reviewer-code`, Opus 5.5
at `high`), verbatim; the verdict is on that card's `## Review`. The map's `generation` and `jobs` rows, and ADR 0002 through
its known-issues list, must state what that card built, so that `p6-f03-17`, the `eraseUser` card and any retention card are
planned from them. Line numbers refer to the map at that review; re-find each one first. The code is on branch
`card/p6-f03-10-attempt-makes-book`, merged by that card's closer.

## Acceptance criteria

- [x] AC1 — Finding 5 (Medium), verbatim, below. Done when the map's `generation` row names its tables `generation_attempts`
  (stage, counts, failure) and `generation_steps` (each finished step's result, and the bytes of the pictures and of the render
  read back), and its interface as built (`createGeneration({now, writer, images, layout, render})` → `attempt(job)`, `status`;
  `start`, `stop`, `on`, `jobs`, `validator`, `freeChecks` to come with `p6-f03-17`, `-11`, `-12`), cited here by commit.
- [x] AC2 — Done when the map's `jobs` row either drops `step(name, fn)` and `jobs_steps` or names the card that builds them,
  and says that a step's result is its owner's to keep (as `generation_steps` does), cited here by commit.
- [x] AC3 — Done when `adr/known-issues-adr.md` holds a note under ADR 0002 that Decision 4's `jobs.step` is not built and
  that `generation` keeps its own steps in `generation_steps`, with this card as its source, and the account-deletion table
  (`architecture/account-deletion.md`, if the map's row points there) names what becomes of `generation_steps` rows.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 5 | Medium | architecture/module-map.md rows `generation` and `jobs`; ADR 0002 Decision 4 (deviations 1 and 3) | Steps live in a new `generation_steps` table instead of `jobs.step`. `createGeneration` is partial: it exposes `attempt`, which the map does not list, and has no `jobs`, `validator` or `freeChecks` yet. Accepted as built: `jobs` has no `step` on master (checked in `src/modules/jobs`), and the map allows `jobs_steps` to hold only ids, never results. The map and ADR still say otherwise. | The next card that reads the map (f03-17, the `eraseUser` card, a retention card) builds against `jobs.step` and a table list without `generation_steps`. Needs a map-sync card, possibly an ADR 0002 note. |

- [x] AC4 — Round 2 finding 5 (Medium), verbatim, below (by coordinator decision of 2026-12-30). App code: an implementer's
  criterion, which the coordinator routes or cuts into a card of its own. Done when committed tests kill the three mutants
  the row names (no retries for a picture remade after a fit rewrite, its `costRef` changed, its failure stage reported
  as `images` while the attempt is at `checking`).

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 5 | Medium | test/generation.test.ts (no test) | No committed test covers the retry, costRef or failure stage of a picture remade after a fit rewrite. These are the new image calls the Medium 3 fix added. The code is right today: my scratch tests pass. No failure scenario identified. | Mutants that drop the retries, change costRef, or report stage `images` only for pictures made during `checking` all survive the committed suite. |

- [x] AC5 — Round 2 finding 6 (Low), verbatim, below. App code, as AC4. Done when a test fails with `images_done` written
  without `greatest` in `src/modules/generation/store.ts`.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 6 | Low | src/modules/generation/store.ts:52 | `images_done` written without `greatest` survives the suite (the pre-flight's own known survivor). | During a crash replay in the middle of the images stage, `status` could briefly show fewer pictures done than it showed before. |

- [x] AC6 — Round 1 finding 1 (Medium) of `p6-f03-10-attempt-makes-book.f1-fit-on-the-real-theme`, verbatim, below (PASS, 2026-12-30). Done when a fit change that loses pages never rewrites a chapter whose cut cannot move a page (on the approved theme, a chapter under about 800 words), shown by a test on the finding's inputs.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | src/modules/generation/fit.ts:58, :73 | To lose pages, the fit takes chapters with the most regenerations left first, before the longest. `canLose` also counts any cut above 490 words as a whole page. On the approved theme a chapter is 4 pages up to about 800 words. So chapters under 800 words get cut to 490 and no page moves. The rewrites are wasted, and the book uses 5 of its 6 renders. | Real Typst, N=34 in 6 chapters (suggested + 1), a writer that writes what it is asked. Renders: 31, 37, 37, 37, 35. Chapters 1 to 4 are rewritten from 773 to 490 words over two renders and the page count does not move: 4 of 7 rewrites wasted. The same pattern: N=39 in 7 (36, 42, 42, 42, 41); N=54 in 9, 30% short (44, 57, 57, 57, 56); N=200 in 30, 568 words first (133, 204, 204, 204, 202). 16 of 1,156 books took 5 renders; none took 6. |

- [x] AC7 — Round 1 finding 2 (Medium) of `p6-f03-10-attempt-makes-book.f1-fit-on-the-real-theme`, verbatim, below (PASS, 2026-12-30). Done when the first fit change allows for the bias the first writes showed, or a test records why it does not; the finding's N=50 in 1 chapter, 30% over, is the reproduction.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 2 | Medium | src/modules/generation/attempt.ts:203, fit.ts:113 | The first fit change ignores the bias the first writes already showed. `askFor` learns only from fit changes, while `wordTargets` aims from the words actually written. With one chapter, which has only 2 regenerations, a writer 30% over runs out of changes. | Real Typst, N=50 in 1 chapter, 30% over. Asked 24,070 words, got 31,291 (66 pages). Asked 22,591, got 29,368 (62). Then 53 pages: "53 pages after 3 renders ... no chapter has a regeneration left". One chapter at N=50 is far from the suggested 7, so this is not a realistic outline. One chapter at N=24, 30 and 40 fits with every realistic writer. |

- [x] AC8 — Round 1 finding 3 (Medium) of `p6-f03-10-attempt-makes-book.f1-fit-on-the-real-theme`, verbatim, below (PASS, 2026-12-30). Done when committed tests kill F20 (`open.every` to `open.some`), F3 (words a page from the last change only) and F24 (the lower threefold clamp removed), or the card records why a survivor is equivalent.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 3 | Medium | attempt.ts:190; fit.ts:48, :52 | 3 of my 30 mutants survive the committed suite. F20: `open.every` changed to `open.some` in the guard of the "as short as they can be" branch. F3: words a page from the last change only, instead of least squares. F24: the lower threefold clamp removed. | F20 survives the suite without Typst. I did not run it against the committed real matrix, but none of my real cases at that matrix's chapter counts changed under it. On my real cases it makes N=32 in 5 chapters (30% short) fail with "no chapter has a regeneration left" (26, 35, 35, 26, 31). It also makes N=29 in 5 (exact) need all 6 renders. F3 survives the committed real matrix as well (checked). It needs one more render in 3 of 124 multi-render books, with no miss. F24: no failure scenario identified. |

- [x] AC9 — Round 1 finding 4 (Low) of `p6-f03-10-attempt-makes-book.f1-fit-on-the-real-theme`, verbatim, below (PASS, 2026-12-30). Done when the fix card's Pre-flight carries the `| AC | Evidence | Met? |` table (or, the card being closed, the template or the next chain card's Pre-flight does).

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 4 | Low | board card, §Pre-flight | The pre-flight has a bullet for each AC but not the `\| AC \| Evidence \| Met? \|` table that review-loop.md §Pre-flight requires. | A reviewer has to find the evidence in the bullets. Nothing is wrong in the evidence itself. |

- [x] AC10 — Round 1 finding 5 (Low) of `p6-f03-10-attempt-makes-book.f1-fit-on-the-real-theme`, verbatim, below (PASS, 2026-12-30). Done when `generation`'s tolerance is tied to the writer's `LENGTH_TOLERANCE` through the writer's public interface, or the coupling is recorded in the module map.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 5 | Low | src/modules/generation/fit.ts:12 | `TOLERANCE = 0.2` copies the writer's `LENGTH_TOLERANCE` (writer/checks.ts:5) instead of being tied to it. | If the writer's tolerance changes, `shortest` disagrees with the writer. A chapter is then either asked again for nothing, or judged as short as it can be too early. Nothing fails today. |

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `projects/ebook-generator/board/review/p6-f03-10-attempt-makes-book.md` (or `done/`) §Review, §Handoff log | the finding and the interface as built |
| `projects/ebook-generator/architecture/module-map.md` §Modules rows `generation`, `jobs` | the rows to change |
| `projects/ebook-generator/adr/0002-hosting-and-jobs.md` §Decision 4 | what the note qualifies |
| `projects/ebook-generator/adr/known-issues-adr.md` INDEX, §ADR 0002 | where the note goes |

## Out of scope

- Building `jobs.step`, or any app code. An accepted ADR is not edited: supersede it if the decision itself changes.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s module-map checklist (and, for the app part, `reviewer-code`'s: tests
  first, mutants, tsc) on 2026-12-30, 4 items fixed (the map's `generation` row said `eraseUser` was planned, and `app`'s named a branch
  head of a card now merged; `account-deletion.md` named `jobs_steps`; the ADR index order). App branch `card/p6-f03-10-attempt-makes-book.m1-gathered`,
  head `d307b81` on origin/master `20cd46d`; `pre-review.sh` passed (a)-(e); `npx tsc --noEmit` 0; `test/generation.test.ts` 65 of 65
  (the real-engine cases skip without Typst), `generation-one-attempt` 36, `generation-rewrite` 21. Full suite (tsc, `npm test`, build): GitHub Actions run 76 on `d307b81`, Success: https://github.com/kindimelokids/ebook-app/actions/runs/52795835642

| AC | Evidence | Met? |
|----|----------|------|
| AC1 | `architecture/module-map.md` row `generation`: tables `generation_attempts` (stage, counts, failure) and `generation_steps` (each step's result, the bytes of each picture and of the render read back), `createGeneration({now, jobs, writer, images, layout, render, validator, freeChecks})` → `start`, `attempt`, `status`; `eraseUser` built; `stop`, events planned; read against ebook-app `a7e123f` (header line 11; `git diff a7e123f origin/master -- src` touches only `writer`) | yes |
| AC2 | row `jobs`: no `step`, no `jobs_steps`; "a step's result is its owner's to keep"; `account-deletion.md` lines 38, 51, 111 agree | yes |
| AC3 | `adr/known-issues-adr.md` §ADR 0002 Decision 4, `jobs.step` not built (INDEX 10); `account-deletion.md` row `generation_steps`: erased by `eraseUser`, cascade with the attempt | yes |
| AC4 | `test/generation.test.ts` "AC4: a picture made again after a fit rewrite ..." (3 tests); mutants M1 (no retries while `checking`), M2 (`costRef` changed), M3 (stage `images`) each killed, by `mutants.py` run before and after the fix | yes |
| AC5 | "AC4: a run after a crash in the pictures ... never moves the count of pictures done back"; mutant M4 (`images_done` without `greatest`, `store.ts:52`) killed | yes |
| AC6 | `fit.ts` `canLose`/`pagesOver` (`START.freeWords` 800); test "a change that loses pages never rewrites a chapter of 800 words or fewer" on the finding's renders 31, 37, 37, 37, 35 (a theme of 450 words a page reproduces them exactly): failed before the fix (`d60ca97`), passes after (`d307b81`); and the `wordTargets` unit test | yes |
| AC7 | recorded by a test, not fixed (owner-delegated 2026-12-30: recommended option): "a one-chapter book of N = 50 with a writer 30% over runs out of changes ... on purpose" reproduces the finding's 66, 62, 53 pages and asks 24,070 and 22,591 words, and shows N = 40 in 1 chapter fits at +30%, 0 and -30%; the reason is in its comment | yes |
| AC8 | tests "(F20)", "(F3)", "(F24)"; each mutant killed (`mutants.py`: F20 `open.some`, F3 last change only, F24 lower clamp removed) | yes |
| AC9 | this table is the `\| AC \| Evidence \| Met? \|` table; the f1 card is closed | yes |
| AC10 | recorded in the map's row `generation` and in `fit.ts`'s comment on `TOLERANCE`, since `writer` does not export `LENGTH_TOLERANCE` and is not a module this card holds (owner-delegated 2026-12-30: recommended option) | yes |

Also folded in (coordinator, 2026-12-30): `p6-f03-04-compose-course-book.m2-module-map-row` AC1-AC2: `layout` row `compose(content, format, pictures?)`
(`src/modules/layout/index.ts:23`), `jobs` row `DEFAULT_POLLING_SECONDS` (`jobs/polling.ts`, exported by `jobs/index.ts:3`), `app` row: compositions kept on
`globalThis` (`src/app/composition.ts:29-41`), a reload under dev stops every other kept one (`composition.ts:142`).
Existing test changed: "with no regeneration left to spend" now writes a 4,000-word chapter whose cuts move a page, as a chapter of 800 or fewer, which cannot, now ends the fit at once (AC6).

## Review

- Reviewer agent: `reviewer-architecture`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-1f155ad0: seeded by the implementer of `p6-f03-10-attempt-makes-book` after its round 1
  (FAIL), finding 5 verbatim, by coordinator decision of 2026-12-30. Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-1f155ad0: AC4-AC5 added, round 2 finding 5 (Medium) and 6 (Low) of
  `p6-f03-10-attempt-makes-book` verbatim, by coordinator decision of 2026-12-30; `modules:` gains the app's `generation` and
  its test, and `depends_on` names the chain's open fix card. Not claimed.
- 2026-12-30 coordinator: depends_on gains p6-f03-17-one-attempt-in-the-worker, so this side card cannot hold `generation` ahead of milestone A step 4.
- 2026-12-30 s-Prashants-MacBook-Pro-1f155ad0: AC6-AC10 added, round 1 findings 1-5 of
  `p6-f03-10-attempt-makes-book.f1-fit-on-the-real-theme` verbatim (coordinator decision). Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-6ecbcbef (planner, `p6-f03-08-attempt-policy-tests.m1-gathered`; owner-delegated 2026-12-30: recommended option): `depends_on` gains `p6-f03-08-attempt-policy-tests.m1-gathered`: plan §Generation interface's `status` row now holds the stage rule AC4 reads (`checking` covers render, free checks and judge; `files` the PDF put in the library; `ready` once succeeded). `tests/f03-generation`'s `images.total` check (max(T, 1 + chapters) with `imageCount` 2 as well as 5) is made by `p6-f03-08a-suite-author-image-total-start-up`, not here; this card's own test (`test/generation.test.ts`) still owns m. No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-c24486af: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-c24486af (architect; owner-delegated 2026-12-30: recommended option for each choice): done. Choices: (1)
  `jobs` drops `step` and `jobs_steps` from its row (no card builds them; account closure keeps its steps' state on its own rows), the
  ADR is left as accepted and qualified by a note; (2) AC7 recorded by a test, the first writes' bias is not learnt; (3) AC10 recorded
  in the map; (4) AC6's 800 words is `START.freeWords`, measured by the f1 reviewer on the approved theme. Board: map rows `jobs`,
  `layout`, `generation`, `app`; `account-deletion.md`; `known-issues-adr.md`. App: branch head `d307b81` (tests first at `d60ca97`).
  For the coordinator: `p6-f05-09-attempt-makes-every-type` (line 35) and `plans/feature-05-book-types.md` still say "a resumable
  `jobs.step`": it does not exist; that card's steps are `generation`'s own (`store.ts` `step`). `known-issues-architecture-part3.md`
  finding 5 (Low, `jobs_steps` in Owns) is now done by this edit. `p6-f03-04-compose-course-book.m2-module-map-row` is done here: the coordinator closes it.
- 2026-12-30 s-Prashants-MacBook-Pro-c24486af: released to review/ (round 1). 
