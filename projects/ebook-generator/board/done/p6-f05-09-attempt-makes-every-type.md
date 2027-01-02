---
id: p6-f05-09-attempt-makes-every-type
title: "One attempt makes a case, how-to or picture book: its pictures by type and its fit to N to N+2 pages, English or Hindi"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/modules/generation, ebook-app/tests/PENDING, ebook-app/test/generation-types.test.ts]
depends_on: [p6-f05-08-type-attempt-tests, p6-f05-07-lay-out-picture-book.f1-worksheet-item-text]
milestone: B
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-54179e75
claimed_at: 2027-01-02T05:52:36+0530
branch: card/p6-f05-09-attempt-makes-every-type
created: 2026-12-29
review_round: 2
review_lines: 1
---

# p6-f05-09-attempt-makes-every-type — One attempt makes every type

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

`generation`'s attempt, built for Course by `p6-f03-10`, makes the other three types: it asks `writer` for the type's
outline and parts, makes m = max(T, R) pictures with R the type's required places, fits a case or picture book to N to
N+2 pages by whole cases or story pages before its pictures are made, and fits a how-to book by words as Course is.
Each new step is a resumable step of `generation`'s own (`step` in `generation/store.ts`, its result kept in `generation_steps`; `jobs` has no `step`: map row `jobs`) that records its stage and counts for `status`. It changes no save, end or
policy path (`p6-f03-11`, `-12`).

## Why these dependencies

`p6-f05-08` (its failing tests). `p6-f05-07` (the last type card: every type's outline, template and `imagePlaces`). No open card is before this one on `generation`: `p6-f03-17b` is done, and C's `p6-f03-11`, `-12`, `p6-f04-05`, `-07` now follow it (`p6-f03-11` waits on this card) (`p5-reorder-milestones-b-to-e` round 2: B before C before D before E).

## Acceptance criteria

- [x] AC1 — Given `p6-f05-08`'s tests, when this card ends, then each passes, unchanged, and `p6-f03-08`'s still pass.
- [x] AC2 — Given an order job of any type, when an attempt runs, then it makes m = max(T, R) pictures, R = 1 + cases
  (case), 1 (how-to), 1 + story pages (picture), 1 + chapters (Course, as f03-10), the required places first, then the
  optional ones (how-to steps, Course sections) in book order up to m (feature-05 AC21, AC22, A5), each at the size
  `layout.imagePlaces(type, 'screen')` gives (`known-issues-adr.md` §ADR 0005 round 1, finding 3).
- [x] AC3 — Given a case or picture book, when it is fitted, then the fit runs before the images stage, on a render with
  its frames empty (plan Risk 6): outside N to N+2 it adds a case or story page through `writePart` or removes the
  last, at most 6 fit renders, else the attempt fails before any picture is made; from the images stage `status`
  shows pictures "k of m" with m fixed (feature-03 AC1, A6).
- [x] AC4 — Given a how-to book, when it is fitted, then it uses f03-10 AC2's loop (per-chapter word targets, each change
  one of that chapter's 2 regenerations, at most 6 fit renders) and, with the writer biased +75% or −29%, lands in N to
  N+2 or fails the attempt, never saving a book outside; the renders each book took are recorded by `metering`
  (`known-issues-architecture.md` §p4-12-architecture-gate round 2, finding 1; `known-issues-adr.md` §ADR 0002 round 1,
  finding 7).
- [x] AC5 — Given a crash during the whole-page fit, when the attempt resumes, then the finished step is not run again
  and its result is read back (ADR 0002 Decision 4; `known-issues-adr.md` §ADR 0002 round 1, finding 3); a Hindi book
  of each type completes on the fakes; every AI call, picture and render is recorded against `costRef`, and no step
  runs inside a `db.tx` (map rule 9).
- [x] AC6 — Given a case book, when the fit (AC3) or any step writes a new case (`writePart({kind: 'case', chapter: c, case: count})`), then
  generation appends `{title}` (the title written) to `spec.outline.chapters[c].cases` before writing the next part, so the writer
  checks the next new case against it (`writeCase`'s JSDoc; `p6-f05-01-write-case-book.m2-case-titles-held` round 1, Medium 1);
  a test shows two cases added to one chapter end up with distinct titles.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Determinism over cleverness | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-05-book-types.md` §Phase table, §Type interface, §Risks rows 2, 4, 5, 6, 8 | m, R, the fit order, overlaps with `p5-03` |
| `projects/ebook-generator/plans/feature-03-generation.md` §Generation interface, §Risks rows 7, 18 | the job spec, status, `imagePlaces`, Course's m |
| `projects/ebook-generator/specs/features/feature-05-book-types.md` §G. Image places, §I. Fit, and what happens when it fails, §Assumptions (A5) | places and fit |
| `projects/ebook-generator/specs/features/feature-03-generation.md` §Acceptance criteria (AC1, AC11), §Assumptions (A6) | stages and counts |
| `projects/ebook-generator/specs/features/feature-04-validator.md` §D. Regeneration and attempts (AC18, AC19) | fit changes as regenerations |
| `ebook-app/src/modules/writer/index.ts` `writeCase`'s JSDoc | AC6: the outline is the book's written titles; generation adds each new case |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `generation`, `writer`, `images`, `render`, `layout`), §Allowed calls (row `generation`) | interfaces |
| `projects/ebook-generator/adr/0002-hosting-and-jobs.md` §Decision (4, 5) | resumable steps |
| `projects/ebook-generator/prototypes/page-fit/README.md` §A writer biased one way, §AC2: the fit loop | the loop and its stop rule |
| `projects/ebook-generator/specs/features/known-issues-f03.md` INDEX only | every entry is accounted in the plan |
| `projects/ebook-generator/architecture/known-issues-architecture.md` §p4-12-architecture-gate round 2, findings 1-2 | AC4 |
| `projects/ebook-generator/adr/known-issues-adr.md` §ADR 0005 round 1, findings 3-6; §ADR 0002 round 1, findings 3-9; §ADR 0002 fix card .f1-retention-sweep, round 1, findings 1-6 | by the rule (`generation`); AC2, AC4, AC5 |
| `projects/ebook-generator/prototypes/ai-cost/known-issues-ai-cost.md` whole | by the rule (header: the generation module); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f02.md` §p5-01-plan-f02-order round 1, findings 4-7 | by the rule (tagged `generation`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f05.md` §p5-04-plan-f05-book-types round 1, findings 3-10 | by the rule (tagged `generation`); not fixed by the plan |
| `projects/ebook-generator/specs/features/known-issues-f05.md` §p5-04-plan-f05-book-types round 2, findings 2-5 | by the rule (tagged `generation`); not fixed by the plan |

Known-issues lists by the rule for `generation` (re-run 2026-12-29): `known-issues-adr.md` §1, §3, §5,
`known-issues-ai-cost.md`, `known-issues-f02.md` §4, and `known-issues-f03.md` (accounted in the plan).

## Out of scope

- The checks, the save and the regeneration of a failing part → `p6-f03-11`; policy, queues, events → `p6-f03-12`.
- The disclaimer page in an attempt → `p6-f04-05` (done before this card; plan Risk 8). Real pictures → `p4-09`. Uploads → feature 06.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2027-01-02, 1 item fixed (an unused `BookType` import in `types.ts`).
- Full suite: GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/53226181324 = Success at `82af4f4` (tsc, `npm test`, build), after the round 1 fixes; round 1's was https://github.com/kindimelokids/ebook-app/actions/runs/53223962985 at `3090e33`.
- pre-review at `82af4f4`: OK, all checks passed. At `3090e33` check (a) named 2 files, both kept on purpose: `tests/PENDING` (implementer Method 5: the last implementer card removes its own line, which no module declares) and `test/generation-types.test.ts` (a new file, this card's own tests for AC5, AC6 and two handoff-log inputs; the card declared no test file, and no other card can edit a file that did not exist). Neither is another module's code.
- Known inputs handled: `p6-f05-07` round 1 Medium 3 (a story place `body.parts[p].pages[q]` / `.title` is its part written again, `run.ts` `partOf`; `test/generation-types.test.ts:75`); `p6-f05-12...m2` Low 2 (`Rewrite.partRef`, `AttemptFailure.partRef` widened to `PartRef | StoryRef`; `'lets-talk-and-play'` maps to `{kind: 'lets-talk-and-play'}`); `p6-f05-01` Low 5 (`failed.ts` `partName` names every ref; `:86`); `p6-f05-07` round 2 Medium 2 and `p6-f05-01.m1` Medium 1 (the plan's short Let's talk and play, the key's steps): absorbed by the whole-unit fit, which moves by the render's measured pages (`whole-page-fit.test.ts:155` N=24 every extra). Not handled here: `p6-f05-05` L6 (fold `StoryRef` into `PartRef`, `book-model`, not this card's module); `p6-f05-04` round 2 Medium 3 (the band's overflow mark, fix card `p6-f05-04-lay-out-case-book.m3-chapter-title-overflow-target`).
- For the module map (not this card's file): `generation`'s `layout` dep is `imagePlaces(LaidOutType, format)`; `Made.regenerations` keys for the new types are `case:<c>.<j>`, `extras:<c>`, `howto-chapter:<c>`, `story-part:<p>`, `lets-talk-and-play`, `back-cover`; the fit's step names are `fit-render:<n>`.

<!-- self-review: begin. Written once by pre-review.sh --write from factory/standards/review-lessons.md -->
Self-review (`factory/standards/review-lessons.md`): tick each class once checked, or say on its line why it cannot apply.
- [x] 1. A change to the code leaves its tests green (a mutant survives): For each behaviour you added, flip a condition, drop a guard, swap two arguments or return early in src, run your tests, restore; any mutant that survives gets a test ([Self-run mutants](#self-run-mutants))
- [x] 2. A test does not assert what its name says: Read each test beside its name: "X comes before Y" checks the order, not only that both appear; a test named for an AC asserts that AC's outcome
- [x] 3. A shape, name or URL clashes with the module map, surface map or a later card: Read the module-map and surface-map rows of every interface and route you touch, and the ACs of every todo card that depends on yours; match field names and URLs exactly (returnTo=, endedAt) and do not pin with strict equality a shape a later card must extend
- [x] 4. Figures measured on a stale base, not on today's master: Re-measure every figure your card states on today's master and the merged theme, not the numbers written in the card
- [x] 5. Layout checked by the text present, not by the page under real Typst: Render under real Typst and check positions, order and overflow marks; anything too big for its box is reported, never clipped silently. The how-to ran on real Typst (AC4 row); a case or story overflow reaches the book answered (`whole-page-fit.test.ts:195, 209`); this card draws nothing.
- [x] 6. Hindi or other non-Latin text set wrong: No letter-spacing on Devanagari, natural grammar, upright text; look at the rendered Hindi and Urdu, not only the Latin sample. Cannot apply beyond the fakes: this card sets no text; Hindi books of every type run on the fakes (`test/generation-types.test.ts:49`, the suite's Hindi rows).
- [x] 7. Count everything the card names: List every item, word, field and case the card names, read the schema for each field before deciding what to measure, and check your output covers each one
- [x] 8. Two texts disagree after the change: Search every file that states the rule or value you changed (grep its key words) and bring each one in line, or name it out of scope
- [x] 9. A fix covers one path and the class stays (half-fixed, or a fix that breaks something): After a fix, name the class of the defect and check every path that has it; re-run the tests the fix could break
- [x] 10. An AC is ticked but not met: For each ticked AC, read its exact words against the evidence row; tick only what the evidence proves
- [x] 11. A claim the cited source does not support: Open each cited page and find the sentence that says it; otherwise tag the claim `UNVERIFIED`. The only figure cited, 126 step words a page, is `writer/howto-plan.ts:10` (`STEP_WORDS_PER_PAGE`).
- [x] 12. A file outside the card's declared modules is changed: Before each commit, check the diff's paths against the card's `modules:` (`pre-review.sh` check a). Two files outside, kept on purpose and named above: `tests/PENDING`, `test/generation-types.test.ts`.
  Mutants, one line each: `- Mutant: <file:line> <change>, killed by <test file:line>`.
- Mutant: src/modules/generation/typed.ts:147 m = min(T, places) instead of max(T, R), killed by tests/f05-types/pictures.test.ts:79 (both)
- Mutant: src/modules/generation/typed.ts:248 a new case's title not added to the outline, killed by test/generation-types.test.ts:61
- Mutant: src/modules/generation/typed.ts:299 MAX_RENDERS + 1 fit renders, killed by tests/f05-types/whole-page-fit.test.ts:169 (case)
- Mutant: src/modules/generation/typed.ts:87 a part's write step named without its count (a rewrite reads the first write back), killed by test/generation-types.test.ts:75
- Mutant: src/modules/generation/run.ts:37 a story place mapped to no part (final), killed by test/generation-types.test.ts:75
- Mutant: src/modules/generation/typed.ts:288 the fit render not a step (run again after a crash), killed by test/generation-types.test.ts:16
- Mutant: src/modules/generation/typed.ts:233 the how-to fit writes no chapter again, killed by tests/f05-types/how-to-fit.test.ts:62, 79 (all 4)
- Mutant: src/modules/generation/typed.ts:294 pictures made before the fit, killed by tests/f05-types/whole-page-fit.test.ts:117, 130 (4)
- Mutant: src/modules/generation/typed.ts:174 a part's pages kept from its end, not its start, killed by tests/f05-types/whole-page-fit.test.ts:155 (2)
- Mutant: src/modules/generation/typed.ts:306 m not set in status at the images stage, killed by tests/f05-types/whole-page-fit.test.ts:117, 130 (4)
- Mutant: src/modules/generation/typed.ts:319 the `spent` guard deleted (round 1 High 1), killed by test/generation-types.test.ts "round 1 High 1" (case and story part: 2 of 2)
- Mutant: src/modules/generation/run.ts:38 `const part = 0` (round 1 M1), killed by test/generation-types.test.ts "round 1 High 2" (both)
- Mutant: src/modules/generation/run.ts:30 the `|title` alternative dropped (round 1 M2), killed by test/generation-types.test.ts "round 1 High 2: the free checks' failures name the part"
- Mutant: src/modules/generation/run.ts:35 the `'lets-talk-and-play'` mapping dropped (round 1 M3), killed by the same test
- Mutant: src/modules/generation/typed.ts:153 `pictureKey` without the step-figure revision (round 1 Medium 4, M6), killed by test/generation-types.test.ts "round 1 Medium 4 (M6)"
- Mutant: src/modules/generation/typed.ts:311 `known()` always true (round 1 Medium 4, M8), killed by test/generation-types.test.ts "round 1 Medium 4 (M8)"
- Round 1 Medium 3, and Medium 4's M5 and M7: follow-up `todo/p6-f05-09-attempt-makes-every-type.m1-gathered` (milestone C), rows verbatim.
<!-- self-review: end -->

<!-- pre-review.sh: begin. Written by pre-review.sh --write; fill every ? by hand -->
- pre-review p6-f05-09-attempt-makes-every-type at `82af4f4` (base `fd637bd`), 2027-01-02: OK, all checks passed. Review tier: full (effort high): 619 changed source lines, over 200.
  The card's tests (`pre-review.sh --tests`): 28 file(s), 28 pass, 0 fail: `test/generation-one-attempt.test.ts` pass, `test/generation-rewrite.test.ts` pass, `test/generation-types.test.ts` pass, `test/generation.test.ts` pass, `test/instrumentation.test.ts` pass, `test/library-being-made.test.ts` pass, `test/library-book-page.test.ts` pass, `test/library-download-local.test.ts` pass, `test/library-link.test.ts` pass, `test/orders-draft.test.ts` pass, `test/orders-form-complete.test.ts` pass, `test/orders-local-make.test.ts` pass, `test/orders-not-offered-yet.test.ts` pass, `test/orders-order-words.test.ts` pass, `test/orders-topic-refusal.test.ts` pass, `test/start-up-database.test.ts` pass, `test/tsx-modules.test.ts` pass, `test/worker-concurrency.test.ts` pass, `test/worker-entry.test.ts` pass, `test/worker-render.test.ts` pass, `tests/f05-types/how-to-bias.test.ts` pass, `tests/f05-types/how-to-fit.test.ts` pass, `tests/f05-types/pictures.test.ts` pass, `tests/f05-types/whole-page-fit.test.ts` pass, `tests/f08-download/address.test.ts` pass, `tests/f08-download/invariants.test.ts` pass, `tests/f08-download/link.test.ts` pass, `tests/f08-download/who.test.ts` pass.

  | AC | Evidence (file:line or command) | Met? |
  |---|---|---|
  | AC1 | tests/f05-types unchanged (no file of it in the diff): `RENDER_TYPST_PATH=<Typst 0.15.1> RENDER_FONT_DIR=<Avenir Next, Charter, Devanagari Sangam MN, Kohinoor> node --import ./test/helpers/tsx-register.ts --test --test-concurrency=1 'tests/f05-types/**/*.test.ts'` at `b3edecd` = tests 24, pass 24, fail 0, skipped 0 (how-to-bias's 6 on real Typst). Its `tests/PENDING` line removed (`b3edecd`). p6-f03-08's: `test/generation.test.ts` 90 pass, 94 skipped (the real-Typst matrix, not run here), `test/generation-one-attempt.test.ts` 36/36, `test/generation-rewrite.test.ts` 23/23; full suite, tsc and build: GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/53223962985 = Success at `3090e33` | yes |
  | AC2 | `tests/f05-types/pictures.test.ts:79` (English, Hindi: how-to 5, 30-case book 31, 19-page picture book 20, Course 8; required first, optional in book order, each at `layout.imagePlaces(type, 'screen')`'s frame): pass. `typed.ts` `mOf` = min(max(T, R), places): a book with fewer places than T fills them all | yes |
  | AC3 | `tests/f05-types/whole-page-fit.test.ts:117, 130, 142, 155` (cases / story pages added through `writePart` or the last removed, before the images stage, on empty frames, ≤ 6 fit renders, `status().images.total` = m fixed), `:169` (still outside: page-fit failure, no picture, no check, no version), `:195, :209` (a fixed box's overflow moves no page and reaches the book): 12/12 pass | yes |
  | AC4 | `tests/f05-types/how-to-fit.test.ts:62, 79` (fakes, English and Hindi, +75% then asked / −29%): 4/4 pass; `tests/f05-types/how-to-bias.test.ts:135` on real Typst 0.15.1, 6/6 pass, renders (pages): N=24 +75% 28, 32, 26 → 26 made; N=50 +75% 63, 60, 52 → 52; N=300 +75% 302 (no fit); N=24 −29% 19, 21, 24 → 24; N=50 −29% 39, 46, 50 → 50; N=300 −29% 150, 225, 302 → 302 (64 regenerations over 38 chapters). Each render recorded by `metering` (real `createRender`). The how-to's fit reuses f03-10's `wordTargets`, `wordsPerPage`, `askFor`, `shortest` with a how-to `FitTheme` (`fit.ts` `howToFit`: 126 step words a page, least = a chapter's other words + one step) | yes |
  | AC5 | `test/generation-types.test.ts:22` AC5: a crash during the whole-page fit resumes from its last finished step: no part written, and no fit render made, twice (pass, b3edecd); `test/generation-types.test.ts:55` AC5: a Hindi ${kind} book completes on the fakes, every AI call, picture and render against the attempt's costRef and none inside a db.tx (pass, b3edecd) | yes |
  | AC6 | `test/generation-types.test.ts:67` AC6: two cases added to one chapter: the second is written from an outline holding the first's title, and the two titles differ (pass, b3edecd) | yes |

  ```
  pre-review p6-f05-09-attempt-makes-every-type: origin/master...HEAD in /Users/prashantkumar/projects/ebook/ebook-app-wt/knowledge-repo-p4-31/p6-f05-09-attempt-makes-every-type
  PASS (a) every changed file is under a declared module
  PASS (b) no relative new URL with import.meta.url under src/
  PASS (c) the failing tests came from p6-f05-08-type-attempt-tests, a done test-writer card this card depends on
  PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
  PASS (e) the working tree is clean
  TESTS (t) 28 test file(s) are this card's: test/generation-one-attempt.test.ts test/generation-rewrite.test.ts test/generation-types.test.ts test/generation.test.ts test/instrumentation.test.ts test/library-being-made.test.ts test/library-book-page.test.ts test/library-download-local.test.ts test/library-link.test.ts test/orders-draft.test.ts test/orders-form-complete.test.ts test/orders-local-make.test.ts test/orders-not-offered-yet.test.ts test/orders-order-words.test.ts test/orders-topic-refusal.test.ts test/start-up-database.test.ts test/tsx-modules.test.ts test/worker-concurrency.test.ts test/worker-entry.test.ts test/worker-render.test.ts tests/f05-types/how-to-bias.test.ts tests/f05-types/how-to-fit.test.ts tests/f05-types/pictures.test.ts tests/f05-types/whole-page-fit.test.ts tests/f08-download/address.test.ts tests/f08-download/invariants.test.ts tests/f08-download/link.test.ts tests/f08-download/who.test.ts
  TESTS (t) skipped, under a directory tests/PENDING lists: tests/f03-generation/startup.test.ts
  PASS (t) test/generation-one-attempt.test.ts
  PASS (t) test/generation-rewrite.test.ts
  PASS (t) test/generation-types.test.ts
  PASS (t) test/generation.test.ts
  PASS (t) test/instrumentation.test.ts
  PASS (t) test/library-being-made.test.ts
  PASS (t) test/library-book-page.test.ts
  PASS (t) test/library-download-local.test.ts
  PASS (t) test/library-link.test.ts
  PASS (t) test/orders-draft.test.ts
  PASS (t) test/orders-form-complete.test.ts
  PASS (t) test/orders-local-make.test.ts
  PASS (t) test/orders-not-offered-yet.test.ts
  PASS (t) test/orders-order-words.test.ts
  PASS (t) test/orders-topic-refusal.test.ts
  PASS (t) test/start-up-database.test.ts
  PASS (t) test/tsx-modules.test.ts
  PASS (t) test/worker-concurrency.test.ts
  PASS (t) test/worker-entry.test.ts
  PASS (t) test/worker-render.test.ts
  PASS (t) tests/f05-types/how-to-bias.test.ts
  PASS (t) tests/f05-types/how-to-fit.test.ts
  PASS (t) tests/f05-types/pictures.test.ts
  PASS (t) tests/f05-types/whole-page-fit.test.ts
  PASS (t) tests/f08-download/address.test.ts
  PASS (t) tests/f08-download/invariants.test.ts
  PASS (t) tests/f08-download/link.test.ts
  PASS (t) tests/f08-download/who.test.ts
  REVIEW full (effort high): 619 changed source lines, over 200
  OK pre-review p6-f05-09-attempt-makes-every-type: all checks passed
  ```
<!-- pre-review.sh: end -->

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `high` (page fit, HANDOFF §Decisions 2026-12-27).
- Round 1: FAIL, 2027-01-02

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | src/modules/generation/typed.ts:319 | The `spent` guard is the only thing that stops the case/how-to/picture check-rewrite loop, and no test covers it. `run.ts` `check()` accepts any round number, and `tests/f03-generation` (the pending suite for p6-f03-11) tests Course chapters only, so no later card's test will cover it either. Mutant: delete line 319. It survives `test/generation-types.test.ts` (7/7) and `tests/f05-types/whole-page-fit.test.ts` (12/12). | With line 319 gone, CI stays green. Then a case the free checks fail every time (for example `LONG_PART`'s overflow, which a rewrite without feedback does not shorten) is written again, re-rendered and re-checked forever. Each round makes writer, freeChecks, judge and render calls against `costRef`, so the AI spend has no bound. |
| 2 | High | src/modules/generation/run.ts:27-37 (`STORY_PLACE`, `partOf`) | The part mappings this card added for the handoff log's known inputs are mostly untested. Only `body.parts[0].pages[q]` has a test (`generation-types.test.ts:75`). Three mutants survive generation-types, whole-page-fit, generation-rewrite and generation.test: (M1) `const part = 0`, (M2) the `\|title` alternative dropped, (M3) the `'lets-talk-and-play'` mapping dropped. | M2 shipped: a picture book whose part title overflows its tab or running head (`body.parts[p].title`) fails the whole attempt as final, after its pictures are made. M3: a validator failure named `lets-talk-and-play` ends the attempt instead of rewriting that section (p6-f05-12 m2 Low 2). M1: a 4-sentence page in part 3 rewrites part 1, then spends part 1's regenerations and fails. All three pass CI. |
| 3 | Medium | typed.ts:323-335 with :153 | When the check path rewrites a story part or a case, the part keeps every picture it already had: `pictureKey` of a story-picture or case-photo is just its placeRef. Only how-to step figures are keyed by revision. This is the regeneration path, which the card puts out of scope (p6-f03-11), so it is a follow-up. | The handoff-log test's part 0 is rewritten after its pictures are made. Its 5 pages get new text, but the pictures were drawn from the old pages' `pictureDescriptions`. |
| 4 | Medium | typed.ts:153, :270-271, fit.ts howToFit `leastWords`, typed.ts:311-317 | More of my mutants survive the card's tests. (M6) `pictureKey` without the step-figure revision: a rewritten how-to chapter keeps its old figures, though the JSDoc at :62 promises new ones. (M5) growing a story part spends no regeneration. (M7) the how-to least words drop the "+ one step". (M8) `known()` always true. | Each is a wrong behaviour that CI would not catch. For example, with M6 a how-to chapter rewritten by the post-picture fit (:368) or by a check shows the figures of steps that no longer exist. |

Lessons: 1 → class 1; 2 → class 1

Notes:
- Course unchanged: generation-one-attempt 36/36, generation-rewrite 23/23, generation.test 90 pass / 94 skipped.
- generation-types 7/7, whole-page-fit 12/12, pictures 2/2, how-to-fit 4/4; how-to-bias 6/6 on real Typst.
- 64 regenerations is within f03-10 AC2's limit; no unbounded AI-call path exists in the code as written.
- The fit runs before pictures on empty assets, at most 6 fit renders; resume repeats nothing; m fixed from images on.
- The mapping code is correct; both Highs are missing tests.
````
- Round 2: PASS, 2027-01-02

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| (none) | | | | |

Notes:
- Both round 1 Highs fixed. Each mutant run alone on test/generation-types.test.ts:
  - delete typed.ts:319: 2 fail ("the checks ran 11 times: the rewrites are not bounded");
  - M1 `const part = 0`: 2 fail;
  - M2 drop `|title`: 1 fails;
  - M3 drop `lets-talk-and-play`: 1 fails.
- High 1's tests pin the bound exactly (3 writes, 3 checks, 1+3 renders).
- Exporting `freeVerdict` changes no behaviour.
- generation-types 13/13; pictures 2/2; whole-page-fit 12/12; how-to-fit 4/4.
- Medium 3, M5 and M7 are filed as p6-f05-09-attempt-makes-every-type.m1-gathered.
````

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: written by `p5-04-plan-f05-book-types` (plan `plans/feature-05-book-types.md`). Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73 (planner, `p5-reorder-milestones-b-to-e`): depends_on `p6-f04-07` → `p6-f04-05` (the disclaimer fields, and the card before it on `generation`); `p6-f04-07` now follows this card. Why rewritten; no criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73 (planner, `p5-reorder-milestones-b-to-e` round 2): depends_on: `p6-f04-05` dropped (no criterion needs the disclaimer page; it was the card before on `generation`); C's `generation` cards follow this card through `p6-f03-11`. Why rewritten; no criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a (note from `p6-f05-01-write-case-book` round 1, Low 5, coordinator instruction; modules unchanged): `book-model`'s `PartRef` now has `{kind: 'case', chapter, case}` and `{kind: 'extras', chapter}`. `generation`'s two-way checks still type-check but name every non-chapter ref wrongly; when this card passes a case or extras ref, make them name it. Verbatim: | 5 | Low | src/modules/generation/attempt.ts:26, 179 (outside this card's modules; note for p6-f05-09) | Since `PartRef` now includes `case` and `extras`, generation's two-way checks still type-check (`ref.kind === 'chapter' ? … : 'the back cover'`; `leftOf`), but they name every non-chapter ref wrongly. | Once p6-f05-09 passes a `{kind:'case'}` ref, a failure report calls it "the back cover"; `tsc` will not flag it. |
- 2026-12-31 s-Prashants-MacBook-Pro-cf9b085a (coordinator exception to rule 6, 2026-12-31; from `p6-f05-01-write-case-book.m2-case-titles-held` round 1, Medium 1; modules unchanged): AC6 added and `writer/index.ts` (`writeCase` JSDoc) added to Files to load. Verbatim: | 1 | Medium | projects/ebook-generator/board/todo/p6-f05-09-attempt-makes-every-type.md (AC3, Files to load, Handoff log); architecture/module-map.md:50 (`writer` row); ebook-app src/modules/writer/index.ts:172-179 (JSDoc) | AC2 is only met if `generation` adds each new case's written title to `spec.outline.chapters[c].cases` before it writes the next part. That requirement is written down in two places only: `writeCase`'s JSDoc and this card's Handoff log. Neither p6-f05-09's card, nor p6-f05-08's card, nor the module-map `writer` row mentions it. p6-f05-09's Files to load does not include `writer/index.ts`. The parent's Low 5 was noted on p6-f05-09. This requirement has not been. | p6-f05-09's fit (its AC3) adds two cases to chapter 0 by calling `writePart({kind:'case', chapter:0, case: count})` twice and never adds the first one to the outline. Both prompts are the same and list the same taken titles, so the model can answer "Zebra" both times. The writer accepts both, because it has no state, and the book prints two cases called "Zebra". This is not a defect in this card's code, and the card's Out of scope allows it to describe the expected shape instead of building it. The fix is a note on p6-f05-09 (and the map row) when this card closes. |
- 2026-12-31 s-Prashants-MacBook-Pro-cf9b085a: from p6-f05-05 round 1: fold StoryRef into PartRef and make module-map.md:39 true (L6); picture plan lands at exactly N in 288/8864 plans, fit must handle it (L7).
- 2026-12-31 s-Prashants-MacBook-Pro-cf9b085a (known input from `p6-f05-01-write-case-book.m1-key-pages-by-kind` round 2, Medium 1, coordinator instruction; modules unchanged): the case plan's answer key (0.20 / 0.13 / 0.27 pages a chapter) is a one-column measure; the real two-column key steps by whole chapters and came to 7 to 10 pages against 8 planned at 38 chapters, MCQs only (Typst, reviewer). The fit must absorb it; follow-up `todo/p6-f05-01-write-case-book.m2-key-column-steps` depends on this card. Verbatim:
  | 1 | Medium | ebook-app `src/modules/writer/case-plan.ts:16` (MCQs only 0.20); the model is knowledge repo `prototypes/page-fit/ac1_key_by_kind.csv` | Page-fit measures the key as one continuous column. The app's `answer-key` (`render/adapters/typst/book.typ`, the same text on master and on `origin/card/p6-f05-04-lay-out-case-book`) sets two balanced columns of about 80 mm and keeps each chapter whole (`together`). A column holds 2 or 3 chapters, so the key's length jumps in steps instead of growing smoothly. I rendered real 38-chapter MCQs-only keys with Typst 0.15.1 on the layout branch's composed input. They came to 7 to 10 pages; the plan reserves 8. That spread (4 page counts) is wider than the N..N+2 band (3), so no fixed per-chapter figure can keep every realistic book inside it. The plan is made before any explanation is written, which makes this the case fit's problem (p6-f05-09) rather than a wrong figure on this card. | N=300, K=45, MCQs only, 38 chapters. The plan gives 301 pages with 8 key pages. Explanations as long as the author's measure (the sample's QnA sentences), with chapter headings 2 or 3 characters longer than "Chapter 12: Stomach, fever and urine" so they wrap, give a 10-page key and a 303-page book (N+3). The same happens at 30 chapters (N=240): 6 key pages planned, 8 real. With the sample's own shorter MCQ explanations the key is 7 pages and the book 300 (N, still in the band). At 25 chapters (N=200) the real key is 6 pages against 5 planned for every heading length I tried: N+2, or N+3 once the judge adds the disclaimer page. |
- 2026-12-31 s-Prashants-MacBook-Pro-54179e75: known input from `p6-f05-04-lay-out-case-book` round 2, finding 3 (Medium), verbatim: "| 3 | Medium | book.typ:563 (the band's `<overflow>` mark, `partRef` = the first case's) | The band's mark is bounded but misattributed. PartRef has no chapter-title member, so the run's rewrite path (generation/run.ts `freeVerdict` → `rewrite`) will write case 0 again. That never shortens the title. Each attempt then spends case 0's 2 regenerations and fails, naming "case 1 of chapter 1". It does not loop: REGENERATIONS bounds it, and a later attempt writes a new outline. | Real Typst: the band holds about 91 to 104 English characters (en, 105 characters: overflow neededPt 70.55, boxPt 51.84) and more than 107 Hindi characters with no overflow. So it takes a title over about 100 characters. Acceptable as a known input to p6-f05-09 if it is recorded there. Alternatives are a PartRef for the outline, or a length limit in the outline prompt. Neither is in this card's modules. Follow-up card. |" A fix is filed as `p6-f05-04-lay-out-case-book.m3-chapter-title-overflow-target`; until it closes, a case-book overflow whose `boxPt` equals the band's (`frame.bandMm` in pt) is the chapter title's, not case 1's.
- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7: `p6-f05-12-app-on-book-schema-2.m1-extras-count-check.m2-lets-talk-part-name` (milestone C) gives Let's talk and play one
  name in `freeChecks`' failures (`counts` names it `'letsTalkAndPlay'`, `schema` `'body'`); pick the name `generation` rewrites it by here, and it follows.
- 2026-12-31 s-Prashants-MacBook-Pro-0e0fb9a0 (from `p6-f05-12-app-on-book-schema-2.m1-extras-count-check.m2-lets-talk-part-name` round 1, Low 2): `generation`'s `isPart`, `nameOf`, `partName` and `Rewrite.partRef` types must widen to `PartRef | StoryRef`, so that the string `'lets-talk-and-play'` `validator` now names Let's talk and play by can be mapped to `{kind: 'lets-talk-and-play'}` and sent to `writer.writePart`.
- 2027-01-02 s-Prashants-MacBook-Pro-54179e75 (from `p6-f05-07-lay-out-picture-book` round 1, Medium 3; owner-delegated 2027-01-02: recommended option): a known input for this card. `render`'s overflow `partRef` for a picture book is a string: `body.parts[p].pages[q]` (a story page's text box) or `body.parts[p].title` (a part's tab or running head), indexes from 0 (layout's `StoryPlace`, `render.ts` `STORY_PLACE`). Today generation's `run.ts` `freeVerdict` treats any string `partRef` as final, so an over-long story page would fail the whole attempt after its pictures are made. This card maps either string to `{kind: 'story-part', part: p, pages}` in `run.ts`, so that the page's part is rewritten, not final; the same mapping covers a title. The section's id is `lets-talk-and-play`, the validator's name. See `p6-f05-07`'s handoff log, 2027-01-01.
- 2027-01-02 s-Prashants-MacBook-Pro-54179e75 (from `p6-f05-07-lay-out-picture-book` round 2, Medium 2, folded by its fix card `.f1-worksheet-item-text` as a coordinator exception to rule 6, 2027-01-02): a known input. In the writer's shape (tip headings, the worksheet's instructions, every extra ordered) "Let's talk and play" takes 4 pages, not the 3 `writer/picture-plan.ts:10` counts (2.59 of a page, rounded up): tips, worksheet, quiz and questions each end on their own page. So `picturePlan` is one page short whenever all four extras are ordered: an N=24 order plans 16 story pages for a 25-page book (N+1) and the renderer makes 26 (N+2), inside N to N+2 with no slack left, so any further growth costs a fit render. This card's plan or fit takes the 4 pages into account.
- 2027-01-02 s-Prashants-MacBook-Pro-54179e75: claimed.
- 2027-01-02 s-Prashants-MacBook-Pro-54179e75: pre-review at `3090e33`: FAIL, 2 problem(s); the card's tests 28 pass, 0 fail; review tier full (effort high).
- 2027-01-02 s-Prashants-MacBook-Pro-54179e75: implemented at app `3090e33` (branch `card/p6-f05-09-attempt-makes-every-type`): `generation/typed.ts` makes case, how-to and picture books (writes, a fit before the pictures on empty frames, m = max(T, R), checks and rewrites), `failed.ts` names every part, `run.ts` maps render's story places, `fit.ts` takes a how-to `FitTheme`. tests/f05-types 24/24 (real Typst for how-to-bias), its PENDING line removed; CI https://github.com/kindimelokids/ebook-app/actions/runs/53223962985 Success. Released to review, tier full (effort high).
- 2027-01-02 s-Prashants-MacBook-Pro-54179e75: released to review/ (round 1). implemented at app 3090e33; CI Success

- coordinator 2027-01-02: added `ebook-app/tests/PENDING` (implementer Method 5 removes the suite line) and the new `ebook-app/test/generation-types.test.ts` (AC5, AC6 evidence) to modules.
- 2027-01-02 s-Prashants-MacBook-Pro-54179e75: released to in-progress/. round 1 FAIL: 2 Highs, missing tests
- 2027-01-02 s-Prashants-MacBook-Pro-54179e75: round 1 FAIL (2 Highs, missing tests): tests added at app `82af4f4` for High 1 (the check rewrites stop at the `spent` bound), High 2 (each story place and Let's talk and play maps to its part; `run.ts` exports `freeVerdict` for it) and Medium 4's M6 and M8 (coordinator exception to rule 6, 2027-01-02); every named mutant killed. Medium 3, M5 and M7 filed as `p6-f05-09-attempt-makes-every-type.m1-gathered`.
- 2027-01-02 s-Prashants-MacBook-Pro-54179e75: pre-review at `82af4f4`: OK, all checks passed; the card's tests 28 pass, 0 fail; review tier full (effort high).
- 2027-01-02 s-Prashants-MacBook-Pro-54179e75: CI https://github.com/kindimelokids/ebook-app/actions/runs/53226181324 Success at `82af4f4`; pre-review OK; released to review for round 2.
- 2027-01-02 s-Prashants-MacBook-Pro-54179e75: released to review/ (round 2). round 1 fixes at app 82af4f4; CI Success
- 2027-01-02 s-Prashants-MacBook-Pro-54179e75: merged into app master `16bd0f4` by merge-card.sh. coordinator 2027-01-02: narrow merge suite; full suite green on GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/53229081504
- 2027-01-02 s-Prashants-MacBook-Pro-54179e75: released to done/. round 2 PASS
