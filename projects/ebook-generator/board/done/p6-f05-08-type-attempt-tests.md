---
id: p6-f05-08-type-attempt-tests
title: "Failing tests: each type's pictures, the whole-page fit of case and picture books, and the how-to fit beyond ±25% writer bias"
phase: 6
agent: test-writer
reviewer: reviewer-code
status: done
modules: [ebook-app/tests/f05-types, ebook-app/tests/PENDING]
depends_on: [p6-f05-07-lay-out-picture-book.f1-worksheet-item-text, p6-f03-10-attempt-makes-book.f1-fit-on-the-real-theme]
milestone: B
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-54179e75
claimed_at: 2027-01-02T03:54:11+0530
branch: card/p6-f05-08-type-attempt-tests
created: 2026-12-29
review_round: 2
review_lines: 1
---

# p6-f05-08-type-attempt-tests — Failing tests for an attempt that makes every type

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

A failing suite, `ebook-app/tests/f05-types`, for `p6-f05-09`: the invariants an attempt must keep when it makes a case,
how-to or picture book. m = max(T, R) with R per type; required places first; case and picture books fitted by whole
pages before their pictures are made, so m is fixed; at most 6 fit renders; a how-to book fitted by words that lands
in N to N+2 or fails, also with a writer biased beyond the ±25% page-fit tested. A test-first card: its deliverable is
a suite that fails for the missing behaviour, not an import error.

## Why these dependencies

`p6-f03-10-attempt-makes-book` gives the attempt these tests call, on fakes. `p6-f05-07` is the last of the type cards,
so `writer`'s outlines, `layout.imagePlaces` and the real Typst templates of every type exist for the fixtures; the
suite needs no code from any card after `p6-f05-09`.

## Acceptance criteria

- [x] AC1 — Given fake `writer`, `images` and `render` and an order job's spec (f03 plan §Generation interface), when the
  suite runs, then its tests assert m = max(T, R) per type with R from plan §Type interface: Basic (T 5) how-to 5 (cover and the first 4 step
  figures in book order), a 30-case Basic case book 31, a Premium (T 10) picture book of 19 story pages 20, a 7-chapter
  Basic Course 8 (unchanged, f03-10); each picture at its place's size from `layout.imagePlaces(type, 'screen')`.
- [x] AC2 — Given the suite, when it runs, then its tests assert that a case or picture book whose first render is outside N to N+2 gets whole cases or story
  pages added (through `writePart` for one more) or removed (the last), each change one fit render, at most 6, on a
  render whose frames are empty; that the images stage starts only after the fit, with `status().images.total` = m
  fixed from then; and that a book still outside after 6 renders fails the attempt and never reaches the save.
- [x] AC3 (the how-to direction check fixed by `p6-f05-08-type-attempt-tests.f1-fit-direction-follows-askfor`, PASS; chain merged at app master `fd637bd`) — Given the suite, when it runs, then its tests run the how-to fit on the real Typst templates (`p6-f05-06`) with a fake writer biased +75% and −29%
  on every chapter (`p4-08`'s measured extremes; `known-issues-architecture.md` §p4-12-architecture-gate round 2,
  finding 1), at 24, 50 and 300 pages: each lands in N to N+2 within 6 fit renders or the attempt fails; no saved
  version is outside N to N+2; the renders each book took are written to the test report.
- [x] AC4 — Given the suite, when its fixtures are read, then they include N = 24 with every extra, N = 300 with none, a Hindi book of each type, a case part longer
  than its box and a picture-book page of 4 sentences; each test is named after the 09 criterion it checks.
- [x] AC5 — Given the suite run now, then every test fails with a message naming the missing behaviour (not an import
  error), uses only the shapes of plan §Type interface and the f03 plan's §Generation interface, and the exact command
  and the expected failures are in this card's handoff log.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/test-writer.md` | role |
| `factory/standards/definition-of-done.md` §Code — a test-first card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Determinism over cleverness | fakes, injected clock |
| `projects/ebook-generator/plans/feature-05-book-types.md` §Type interface, §Risks rows 2, 4, 5, 6 | m, R, the fit order, the bias runs |
| `projects/ebook-generator/plans/feature-03-generation.md` §Generation interface, §Risks row 18 | `jobSpec`, `status`, Course's m |
| `projects/ebook-generator/specs/features/feature-05-book-types.md` §G. Image places, §I. Fit, and what happens when it fails, §Assumptions (A5) | what the tests hold |
| `projects/ebook-generator/specs/features/feature-04-validator.md` §D. Regeneration and attempts (AC18, AC19) | fit changes as regenerations |
| `projects/ebook-generator/prototypes/page-fit/README.md` §A writer biased one way, §AC2: the fit loop | the loop, the stop rule, the bias |
| `projects/ebook-generator/architecture/cost-model.md` §Text per book, per tier and type | the measured biases (column b) |
| `projects/ebook-generator/architecture/known-issues-architecture.md` §p4-12-architecture-gate round 2, findings 1-2 | AC3 |
| `projects/ebook-generator/specs/features/known-issues-f03.md` §p5-02-plan-f03-generation.f1-image-count-per-chapter round 1, findings 2-4; round 2, findings 1-3 | m and K, accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f05.md` §p5-04-plan-f05-book-types round 1, findings 3-10 | by the rule (tagged `generation`; finding 5 is this card); not fixed by the plan |
| `projects/ebook-generator/specs/features/known-issues-f05.md` §p5-04-plan-f05-book-types round 2, findings 2-5 | by the rule (tagged `generation`, the module it tests); not fixed by the plan |

Known-issues lists by the rule: the suite is no module; the lists for `generation`, the module it tests, are the two
above, and `p6-f05-09` loads the rest.

## Out of scope

- Making the tests pass → `p6-f05-09`. Course's attempt tests → `p6-f03-08`. Real AI calls → none (plan Risk 11).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (§Code — a test-first card, and the shared items) on 2027-01-02, 2 items fixed (the AC1 Course row counted opener places as optional because places were split by position, not by kind; an unused frame map in `support.ts` removed). `tsc --noEmit` clean; CI run 334 Success on `9d20803` (https://github.com/kindimelokids/ebook-app/actions/runs/53211098691: tsc, `npm test` with the suite skipped by its `tests/PENDING` line, build). `pre-review.sh` passes (b)-(e) and fails (a) on `tests/PENDING` only: the test-writer role requires the suite's line in the same diff (`factory/agents/test-writer.md` Method 8), and the card's `modules:` does not list the file. Same as `p6-f03-08`, where the coordinator added `ebook-app/tests/PENDING` to `modules:` (2026-12-30, owner-delegated: recommended option); no active card holds the file. For the coordinator: add `ebook-app/tests/PENDING` to this card's `modules:`. **Round 2** (2027-01-02): checked again after the round 1 fixes; `tsc --noEmit` clean; CI run 341 Success on `1f0768d` (https://github.com/kindimelokids/ebook-app/actions/runs/53216011485); `pre-review.sh` passes (a)-(e), `tests/PENDING` now in `modules:` (coordinator, 2027-01-02).

<!-- self-review: begin. Written once by pre-review.sh --write from factory/standards/review-lessons.md -->
Self-review (`factory/standards/review-lessons.md`): tick each class once checked, or say on its line why it cannot apply.
- [x] 1. A change to the code leaves its tests green (a mutant survives): For each behaviour you added, flip a condition, drop a guard, swap two arguments or return early in src, run your tests, restore; any mutant that survives gets a test ([Self-run mutants](#self-run-mutants)). A test-first card has no src: the mutants were run on a throwaway sketch of `p6-f05-09` (case, picture and how-to parts, the whole-page fit, m pictures) in a scratch clone, never committed. The unmutated sketch passes all 14 fake tests, so the suite can pass; each mutant below was killed; listed after this block. Round 2: the sketch gained a how-to fit by words (f03-10 AC2's loop: regenerate every chapter with regenerations left, each with its own target, at most 2 each); it passes the 4 new fake tests and the 14 earlier ones; the reviewer's two wrong sketches and 5 more mutants of the how-to fit below each fail
- [x] 2. A test does not assert what its name says: Read each test beside its name: "X comes before Y" checks the order, not only that both appear; a test named for an AC asserts that AC's outcome. Read each of the 20 names beside its assertions: "required places first" checks the order pictures are made (`pictures.test.ts:57`), "each through writePart for one more" checks the `case` index of each added case (`whole-page-fit.test.ts:79`, and the fake refuses any other index, `support.ts:221`), "never reaches the save" checks no version, no check and no picture (`:182-184`)
- [x] 3. A shape, name or URL clashes with the module map, surface map or a later card: Read the module-map and surface-map rows of every interface and route you touch, and the ACs of every todo card that depends on yours; match field names and URLs exactly (returnTo=, endedAt) and do not pin with strict equality a shape a later card must extend. Read `p6-f05-09`'s AC1-AC6 and its handoff log's known inputs: refs are plan §Type interface's and `writeCase`'s (AC6's `{kind: 'case', chapter, case: count}`); placeRef strings, how many units one fit change moves and which chapter or part gains or loses them are left to 09 (VERIFY.md §Output contract); an overflow of a story page may stay render's string or become `{kind: 'story-part', part}` (09's known input from p6-f05-07 round 1, Medium 3)
- [x] 4. Figures measured on a stale base, not on today's master: Re-measure every figure your card states on today's master and the merged theme, not the numbers written in the card. Frames are read live from `layout.imagePlaces` on master `1360e01`; T and K from `catalog/seed.json` (Basic 5, 7; Premium 10, 45); the how-to outline's plan from the real writer (`howToPlan`), not copied
- [x] 5. Layout checked by the text present, not by the page under real Typst: Render under real Typst and check positions, order and overflow marks; anything too big for its box is reported, never clipped silently. No layout change here. AC3 runs the real Typst templates: on the sketch (no fit) the 24-page how-to rendered 28 pages at +75% and 19 at −29%, so the real render reads the fake chapters, and a book with no fit fails the test
- [x] 6. Hindi or other non-Latin text set wrong: No letter-spacing on Devanagari, natural grammar, upright text; look at the rendered Hindi and Urdu, not only the Latin sample. No rendering of Hindi here (AC3 is English, the bias p4-08 measured); the Hindi fixtures are the helpers' reviewed Devanagari samples, and new Hindi text (`LONG_PART.hi`, `FOUR_SENTENCES.hi`, a new case's नया) is plain, natural Hindi
- [x] 7. Count everything the card names: List every item, word, field and case the card names, read the schema for each field before deciding what to measure, and check your output covers each one. AC1: how-to 5 (cover, first 4 step figures over 2 chapters), 30-case book 31, 19-page picture book 20, 7-chapter Course 8, sizes: `pictures.test.ts:21-26, :41, :57, :68`. AC2: added (case, story page), removed (the last), one render a change, at most 6, empty frames, images after, total m fixed, fails outside, no save: `whole-page-fit.test.ts:28-58, :70-110, :165-186`. AC3: +75%, −29% × 24, 50, 300, report: `how-to-bias.test.ts:126-157`. AC4: each fixture in VERIFY.md §Fixtures
- [x] 8. Two texts disagree after the change: Search every file that states the rule or value you changed (grep its key words) and bring each one in line, or name it out of scope. VERIFY.md, the test names and this card say the same numbers; no other file states them
- [x] 9. A fix covers one path and the class stays (half-fixed, or a fix that breaks something): After a fix, name the class of the defect and check every path that has it; re-run the tests the fix could break. The one fix (places split by kind) was re-run on both AC1 tests: the Course rows pass, the others fail by name
- [x] 10. An AC is ticked but not met: For each ticked AC, read its exact words against the evidence row; tick only what the evidence proves. AC3's "no saved version" is held on the book the attempt answers, which the save keeps as it is (`run.ts`: `addVersion(made.content, {screenPdf: made.rendered.bytes})`, p6-f03-11's)
- [x] 11. A claim the cited source does not support: Open each cited page and find the sentence that says it; otherwise tag the claim `UNVERIFIED`. +75% and −29% are the card's (cost-model §Text per book: how-to en +75%/+74%, picture en −29%); T and K from `catalog/seed.json`; the 4-page Let's talk and play from this card's known input (p6-f05-07 round 2, Medium 2)
- [x] 12. A file outside the card's declared modules is changed: Before each commit, check the diff's paths against the card's `modules:` (`pre-review.sh` check a). Round 2: `pre-review.sh` (a) passes, every changed file under `tests/f05-types` or `tests/PENDING` (added to `modules:` by the coordinator, 2027-01-02)
  Mutants, one line each: `- Mutant: <file:line> <change>, killed by <test file:line>`.
<!-- self-review: end -->

Self-run mutants (on the throwaway sketch of `p6-f05-09`, scratch clone, never committed; each restored after its run):
- Mutant: sketch `m = Math.max(T, R)` → `m = T`, killed by `pictures.test.ts:41` (2 of 2 fail).
- Mutant: sketch how-to steps placed in reverse chapter order, killed by `pictures.test.ts:52, :57`.
- Mutant: sketch picture asked at the frame's height × width (swapped), killed by `pictures.test.ts:68`.
- Mutant: sketch cover made last, after the other places, killed by `pictures.test.ts:57`.
- Mutant: sketch one picture made before the fit, killed by `whole-page-fit.test.ts:28` (10 of 12) and `:182` (2).
- Mutant: sketch final render given no pictures, killed by `whole-page-fit.test.ts:58` (10 of 12).
- Mutant: sketch removes a chapter's first case, not its last, killed by `whole-page-fit.test.ts:93`.
- Mutant: sketch `images.total` not set at the images stage, killed by `whole-page-fit.test.ts:51` (10 of 12).
- Mutant: sketch stops at 7 fit renders, not 6, killed by `whole-page-fit.test.ts:181`.
- Mutant: sketch renders twice with no change between, killed by `whole-page-fit.test.ts:39` and `:37` (10 of 12).
- Mutant: sketch writes a case after the images stage began, killed by `whole-page-fit.test.ts:47` (5 case tests).
- Mutant: sketch adds a case at index count + 1, killed by `support.ts:221` through `madeOf` (`whole-page-fit.test.ts:120`).
- Mutant: sketch never adds a case (gives up short), killed by `whole-page-fit.test.ts:120` (page-fit failure named).
- Mutant: sketch drops the overflows from the book answered, killed by `whole-page-fit.test.ts:200, :214`.
- Mutant: sketch counts an overflow as outside the fit, killed by `whole-page-fit.test.ts:193, :207` (page-fit failure named).
- Mutant: reviewer's sketch (a), a how-to rendered once and failed on the page fit when outside, killed by `how-to-fit.test.ts:26` (2 of 4) and `:75` (2 of 4), and on real Typst by `how-to-bias.test.ts:161` (N = 24 and 50, +75% and −29%: 4 of 4; renders 27, 18, 63, 39).
- Mutant: reviewer's sketch (b), the same how-to rendered 6 times with no chapter regenerated, killed by `how-to-fit.test.ts:42` (2 of 4) and `:75` (2 of 4), and on real Typst by `how-to-bias.test.ts:162` (4 of 4; 27 ×6, 18 ×6, 63 ×6, 39 ×6).
- Mutant: sketch regenerates a chapter with its outline target, not a new one, killed by `how-to-fit.test.ts:47` (4 of 4).
- Mutant: sketch asks for the words the wrong way (fewer when short), killed by `how-to-fit.test.ts:50` (2) and `:75` (2).
- Mutant: sketch regenerates a chapter with no word target, killed by `how-to-fit.test.ts:46` (4 of 4).
- Mutant: sketch allows 3 regenerations a chapter, killed by `how-to-fit.test.ts:49` (2 of 4; its third ask overshoots).
- Mutant: sketch writes each chapter twice a change, killed by `how-to-fit.test.ts:62` (3 of 4).

<!-- pre-review.sh: begin. Written by pre-review.sh --write; fill every ? by hand -->
- pre-review p6-f05-08-type-attempt-tests at `1f0768d` (base `ecf558f`), 2027-01-02: OK, all checks passed. Review tier: light (effort medium): 0 changed source lines (at most 200), no money, deletion, auth, admin, secret or migration word or module.
  The card's tests (`pre-review.sh --tests`): 0 file(s), 0 pass, 0 fail.

  | AC | Evidence (file:line or command) | Met? |
  |---|---|---|
  | AC1 | `tests/f05-types/pictures.test.ts:21-26` (rows: Basic how-to m 5, 3 chapters of 3 steps, so the first 4 step figures span two chapters; 30-case Basic case book 31; Premium picture book of 19 story pages 20; 7-chapter Basic Course 8), `:30-76` (per row: imagePlaces called with the type and `'screen'`; exactly m made; every required place filled; optional places filled in book order up to m and no more; made in the order required then optional; each request at its place kind's frame from the real `layout.imagePlaces`; content valid against `book-model`; `status().images.total` = m), `:78-90` (English and Hindi). The Course row passes on master and sits in the same test, so the test fails while any type fails (known-issues-f05 §p5-04 round 1, finding 5) | yes |
  | AC2 | `whole-page-fit.test.ts:24-65` `checkFit` (first render before any picture; every fit render given no picture of its content; at most 6; each fit render after a change of whole units; the fit ends at the first render in N..N+2; pictures only after the fit; no case or story page written after the first picture; exactly m made; `status().images.total` = m and stage `images` at every picture and render after; the book answered is the last render's, with every picture); `:70-85` cases added through `writePart({kind: 'case', chapter, case: count})`; `:87-97` removed cases are each chapter's last; `:99-115` story pages added by writing, removed the last; `:115-161` (case N−3 en, hi; N+5; N = 300 hi N+3; picture N−2 en, hi; N = 24 N+3, N+6); `:165-191` stuck at N+5 (case) and N−3 (picture) through the queue's handler, then attempt 1 read again (round 1 M2: no job state read, so f03-12's attempt policy cannot break it): attempt 1 failed on `page-fit` and answers its recorded failure without rendering again (`:176-184`), 2 to 6 renders, no picture, no check, no version (`:186-189`) | yes |
  | AC3 | `how-to-bias.test.ts:126-167`: +75% and −29% on every chapter at N = 24 (every extra), 50 (every extra), 300 (Premium, no extra), real Typst 0.15.1 through `createRender`, the writer's own outline plan; passes only if the book answered is in N..N+2 and is the last render, or the attempt failed on `page-fit` with its last fit render outside; at most 6 fit renders, counted by `fitRendersOf` (`support.ts:454`: up to the first render in range, round 1 L4) (`:157`); a first render outside N..N+2 needs 2 fit renders or more (`:161`) and a chapter regeneration (`:162`), round 1 H1; `t.diagnostic` writes each book's renders, fit renders and regenerations. Skipped without RENDER_TYPST_PATH and RENDER_FONT_DIR, as `test/generation.test.ts`'s real engine tests are (CI has no Typst); the `tests/PENDING` header's command now sets both and says so (round 1 M3). On the fakes, CI-independent of Typst: `how-to-fit.test.ts:20-66` `checkWordFit` (2 to 6 fit renders `:26-27`; before each fit render after the first, named chapters regenerated `:42`, each with a word target of its own `:46`, new `:47`, fewer than it last wrote when over N+2 and more when under N `:49-50`; at most 2 regenerations a chapter `:62`), `:69-85` over N+2 at first (English, Hindi: the book answered in N..N+2, the last render, valid), `:87-108` under N (English, Hindi: fitted, or page-fit with its last fit render outside); the fake render counts a how-to by its words (`support.ts:122`, `:319-326`) | yes |
  | AC4 | VERIFY.md §Fixtures; N = 24 with every extra (`pictures.test.ts:23` how-to, `whole-page-fit.test.ts:152-153` picture, `how-to-bias.test.ts:127`); N = 300 with none (`whole-page-fit.test.ts:128`, `how-to-bias.test.ts:129`); Hindi case, how-to, picture and Course (`pictures.test.ts:78-90`, Hindi rows), Hindi fit cases and the Hindi how-to fit (`how-to-fit.test.ts:69, :87`); a case part longer than its box (`support.ts:137`, `whole-page-fit.test.ts:195-207`); a picture-book page of 4 sentences (`support.ts:142`, `whole-page-fit.test.ts:209-221`). Every test name starts with the 09 criterion it checks (09 AC2, AC3, AC4) | yes |
  | AC5 | Run by hand (handoff log), file by file: 24 tests, 0 pass, 24 fail with the engine set (`pictures` 2, `whole-page-fit` 12, `how-to-fit` 4, `how-to-bias` 6); without it 18 fail, 6 skipped. Every failure is an assertion naming what generation does not do yet (a part the type does not have, `{kind: 'chapter'}`; "generation makes no picture-book book yet"; attempt 1 ended on `writer`, not the page fit), none an import error. Shapes: plan §Type interface's refs and outlines, f03 §Generation interface's `createGeneration`, `start`, `attempt`, `status`, `render`, `images.make`, `imagePlaces` | yes |

  ```
  pre-review p6-f05-08-type-attempt-tests: origin/master...HEAD in /Users/prashantkumar/projects/ebook/ebook-app-wt/knowledge-repo-p4-31/p6-f05-08-type-attempt-tests
  PASS (a) every changed file is under a declared module
  PASS (b) no relative new URL with import.meta.url under src/
  PASS (c) no commit touches src/, so there is nothing the tests must precede
  PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
  PASS (e) the working tree is clean
  TESTS (t) 0 test file(s) are this card's: none
  TESTS (t) skipped, under a directory tests/PENDING lists: tests/f05-types/how-to-bias.test.ts tests/f05-types/how-to-fit.test.ts tests/f05-types/pictures.test.ts tests/f05-types/whole-page-fit.test.ts
  PASS (t) no test file is this card's, so none ran
  REVIEW light (effort medium): 0 changed source lines (at most 200), no money, deletion, auth, admin, secret or migration word or module
  OK pre-review p6-f05-08-type-attempt-tests: all checks passed
  ```
<!-- pre-review.sh: end -->

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `test-writer`, Sonnet 5.5 at `high` (page fit, HANDOFF §Decisions 2026-12-27).
- Round 1: FAIL, 2027-01-02

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | ebook-app tests/f05-types/how-to-bias.test.ts:142-146 (also pictures.test.ts:23, support.ts:134/232) | Nothing in the suite checks that a how-to fit actually runs. In AC3, a `page-fit` failure passes if there was at least one render and the last render was outside N..N+2, so a single render followed by giving up counts as "the fit". No fake test drives the how-to fit: the how-to row in pictures.test renders N+1 on the first try, and the `howToWords` hook in support.ts, which was made for such a test, is never used. So 09 AC4's "uses f03-10 AC2's loop (per-chapter word targets, each change one of that chapter's 2 regenerations)" has no test anywhere. The case and picture tests for a book that never fits do require `renders >= 2`; the how-to tests have no such check. | Reproduced in a scratch copy with two wrong how-to attempts and no fit at all. (a) Render once, and fail `page-fit` if outside. (b) Render the same book 6 times, then fail. Both pass all 6 AC3 tests on real Typst 0.15.1. The pages were: N=24 +75% 28, −29% 19; N=50 63 / 39; N=300 −29% 150; N=300 +75% landed at 302 on the first render. The no-fit sketch also passes every how-to check in pictures.test. So a 09 with a broken or missing how-to fit meets AC1. Every real how-to order then fails its fit and is refunded (DeepSeek measured about +74%), and the board stays green. |
| 2 | Medium | whole-page-fit.test.ts:170-174 with support.ts:40 (`POLICY.maxAttempts: 4`) | The two tests for a book that never fits expect `status.state === 'ended'` after one failed attempt on a 4-attempt policy. That holds only today. p6-f03-12 AC2 makes "a failed attempt start the next". Its own suite already asserts that (tests/f03-generation/attempts.test.ts:59). | Once 09 removes the PENDING line, f03-12 implementing its AC2 turns both tests red (state stays `running` with attempt 2 enqueued). tests/f05-types is not in f03-12's modules, so its merge is refused until the coordinator re-scopes it. |
| 3 | Medium | tests/PENDING header command vs how-to-bias.test.ts:135 (`skip: absent`) | The hand-run command in the `tests/PENDING` header, which the last implementer and its reviewer run, does not set RENDER_TYPST_PATH or RENDER_FONT_DIR. Without them the 6 AC3 tests are skipped, and CI never runs them. 09 changes only `generation`, so review-loop does not require its reviewer to run real Typst. | 09 closes on "14 pass, 6 skipped, tests > 0". AC3, the only how-to bias check, is never run. The card's handoff log and VERIFY.md give the variables, which lowers the risk but does not remove it. |
| 4 | Low | how-to-bias.test.ts:153 | `renders.length <= 6` counts every render, not only the fit renders. That is right for f03-10's loop, where pictures come first, but it fails a how-to that fits with empty frames and then does one final render with pictures (6 + 1). | Only matters if 09 leaves the Course loop, which 09 AC4 rules out. |

Lessons: 1 → class 1

Notes:
- 20 of 20 tests fail on real Typst 0.15.1, each an assertion naming the missing behaviour; none is a setup error.
- The suite leaves open placeRef strings, how many units a change moves, which part moves, and titles; it fixes cover-first order and "one failed attempt ends the job" (#2).
- Case and picture checks catch pictures before the fit, the wrong m, a middle case removed, a copied page and a stale PDF.
- "Lands or fails, never outside" is the agreed contract; the 6-render cap matches MAX_RENDERS.
- Fixtures: Hindi for every type; N=24 with every extra; N=300 with none; long case part and 4-sentence page present.
````

- Round 1 fixes (2027-01-02, `1f0768d`): H1 fixed (`how-to-fit.test.ts`; `how-to-bias.test.ts:157-163`). M2, M3 and L4 folded, a coordinator exception to rule 6 (2027-01-02): M2 the never-fits tests read attempt 1's recorded failure, not the job's state (`whole-page-fit.test.ts:171-184`); M3 the `tests/PENDING` header's command sets RENDER_TYPST_PATH and RENDER_FONT_DIR and says the real-Typst tests, AC3's among them, are skipped without them; L4 the 6 counted over fit renders only (`support.ts:454` `fitRendersOf`).
- Round 2: FAIL, 2027-01-02

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | tests/f05-types/how-to-fit.test.ts:49 (also :50), as used by the "under N" tests at :88-90 | The check "when the book is over, a regenerated chapter's `feedback.targetWords` must be below the words it last wrote" (and the reverse when under) goes further than 09 AC4 and f03-10 AC2. f03-10's own loop (attempt.ts:206) sends `askFor(aim, asked)`, which corrects each target for the writer's bias. With a writer that writes short, a cut's corrected ask is larger than the words the chapter last wrote whenever the cut is under about 29%. | I ran a simulation with the real `wordTargets`, `wordsPerPage` and `askFor` from src/modules/generation/fit.ts on the suite's own page model (`HOWTO_WORDS_PER_PAGE` 250, the outline targets 851/854), for the English "under N" test (delta −2, writer ×0.71 on every write). Pages went 44, then 58 (over), then 51, which is inside N to N+2, so the book is valid. In the 58-page step, chapter 1 had written 1764 words and was asked for 1793. `checkWordFit` then fails with "a cut asks for fewer", even though the book landed and 09 AC4 ("uses f03-10 AC2's loop") is met word for word. 09 AC1 says the suite must pass unchanged, so a 09 that reuses f03-10's loop cannot pass. The simulation runs one chapter at a time. The real `writeAgain` groups chapters in runs of `k`, but the same `askFor` correction applies, so the inflated ask remains. |

Notes:
- The round 1 High is fixed: both wrong sketches (render once and fail; re-render the same book 6 times) now fail; N=300 at +75% landing on its first render is still accepted.
- The `notEqual(target, lastAsked)` check would also fail f03-10's "ask once more for LEAST_CHAPTER_WORDS" branch; these fixtures cannot reach it (Low).
- M2 and `fitRendersOf` are correct.
- Without Typst, how-to-fit 4/4, pictures 2/2 and whole-page-fit 12/12 fail, each an AssertionError naming the missing behaviour; none is a setup error.
````


## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: written by `p5-04-plan-f05-book-types` (plan `plans/feature-05-book-types.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3 (`p5-11-planning-gate`, coordinator edit for its AC3): AC1-AC4 put in Given/when/then form only (AC1 gains "when the suite runs, then its"; AC2-AC3 "Given the suite, when it runs, then its"; AC4 "Given the suite, when its fixtures are read, then they"). Every assertion, number, fixture and reference is unchanged; no criterion's meaning changed.
- 2027-01-02 s-Prashants-MacBook-Pro-54179e75: claimed.
- 2027-01-02 s-Prashants-MacBook-Pro-54179e75: pre-review at `9d20803`: FAIL, 1 problem(s); the card's tests 0 pass, 0 fail; review tier light (effort medium).
- 2027-01-02 s-Prashants-MacBook-Pro-54179e75: suite `tests/f05-types` written (3 test files, `support.ts`, VERIFY.md) and its `tests/PENDING` line (`tests/f05-types  p6-f05-09-attempt-makes-every-type`), branch head `9d20803` (master `1360e01` merged in). CI run 334 Success (https://github.com/kindimelokids/ebook-app/actions/runs/53211098691). **The command** (the `tests/PENDING` header's, with Typst for AC3):
  `RENDER_TYPST_PATH=<typst 0.15.1> RENDER_FONT_DIR=<folder with Avenir Next.ttc, Charter.ttc, Devanagari Sangam MN.ttc, Kohinoor.ttc> node --import ./test/helpers/tsx-register.ts --test --test-concurrency=1 'tests/f05-types/**/*.test.ts'`
  **Expected failures today** (20 tests, 0 pass, 20 fail; without the two variables 14 fail and the 6 of `how-to-bias.test.ts` are skipped):
  `pictures.test.ts` (2, English and Hindi): each lists the how-to and case rows, "the attempt failed at chapters (writer): a how-to / case book has no part {"kind":"chapter","chapter":0}", and the picture row, "the attempt threw, a crash and not a book: generation makes no picture-book book yet"; the Course rows pass. `whole-page-fit.test.ts` (12): the 7 case tests fail with the case book's writer failure above, the 4 picture tests with the crash, and the two stuck books with "the attempt ended on "writer" at chapters: … must end it on the page fit (09 AC3)" (case) and "the queue's handler threw: generation makes no picture-book book yet" (picture). `how-to-bias.test.ts` (6): "generation did not fit the how-to (p6-f05-09): the attempt failed (writer): a how-to has no part {"kind":"chapter","chapter":0} …; only the page fit may fail it here".
  **For `p6-f05-09`:** on a throwaway sketch (no fit for a how-to) the writer's own 24-page plan first rendered 28 pages at +75% and 19 at −29% on the real how-to template, N+4 and N−5; the 50- and 300-page books were not rendered here (the 300-page one will take the longest). The suite fixes no placeRef string, no number of units a fit change moves and no chapter or part that gains or loses them (VERIFY.md §Output contract).
- 2027-01-02 s-Prashants-MacBook-Pro-54179e75: released to review/ (round 1). suite tests/f05-types at 9d20803, CI run 334 Success; pre-review (a) fails on tests/PENDING only (coordinator: add it to modules, as on p6-f03-08)

- coordinator 2027-01-02: added `ebook-app/tests/PENDING` to modules; a test-writer card adds its suite line there in the same diff (precedent p6-f03-08, 2026-12-30).
- 2027-01-02 s-Prashants-MacBook-Pro-54179e75: released to in-progress/. round 1 FAIL: H1 fixed; M2, M3, L4 folded (coordinator exception to rule 6, 2027-01-02)
- 2027-01-02 s-Prashants-MacBook-Pro-54179e75: pre-review at `1f0768d`: OK, all checks passed; the card's tests 0 pass, 0 fail; review tier light (effort medium).
- 2027-01-02 s-Prashants-MacBook-Pro-54179e75: round 1 fixes at `1f0768d` (master `ecf558f` merged in), CI run 341 Success (https://github.com/kindimelokids/ebook-app/actions/runs/53216011485). New `how-to-fit.test.ts` (4 tests, English and Hindi, fake writer with `howToWords` and a words page model). **Expected failures today:** 24 tests, 0 pass, 24 fail with the two variables set (the header's command); `how-to-fit.test.ts`'s 4 fail with "generation did not fit the how-to (p6-f05-09): the attempt failed at chapters (writer): a how-to has no part {"kind":"chapter","chapter":0}"; the never-fits tests now fail with "attempt 1 ended on "writer" at chapters" (case) and "the queue's handler threw: generation makes no picture-book book yet" (picture). **For `p6-f05-09`:** a how-to is fitted by regenerating chapters with word targets; the suite fixes no fit formula, only that each change regenerates named chapters with new targets in the pages' direction, at most 2 each, within 6 fit renders. On the round 2 sketch's real-Typst runs (N = 24, 50) the first renders were 27 and 18 (N = 24), 63 and 39 (N = 50) pages.
- 2027-01-02 s-Prashants-MacBook-Pro-54179e75: released to review/ (round 2). round 2: H1 fixed (how-to-fit.test.ts, AC3 needs a fit); M2, M3, L4 folded; app 1f0768d, CI run 341 Success

## Review — round 2 outcome: SPLIT

VERDICT: FAIL (round 2). The surviving finding(s) were moved to their own
cards with fresh review loops. This card's remaining scope passed and is
closed — it is **not** parked.

| Surviving finding | Fix card |
|---|---|
| fit-direction-follows-askfor | `p6-f05-08-type-attempt-tests.f1-fit-direction-follows-askfor` |

See standards/review-loop.md#the-split.
- 2027-01-02 s-Prashants-MacBook-Pro-54179e75: round 2 FAIL; split into 1 fix card(s). Remaining scope closed, not parked. The verdict's one Low (`notEqual(target, lastAsked)` vs the LEAST_CHAPTER_WORDS re-ask) is folded into the fix card by the coordinator's direction; no Medium. Branch not merged: the chain merges when the fix card passes.
- 2027-01-02 s-Prashants-MacBook-Pro-54179e75: released to done/. round 2 split into 1 fix card(s)
- 2027-01-02 s-Prashants-MacBook-Pro-54179e75: AC3 ticked: its fix card passed round 1; the chain (this branch and the fix card's) merged into app master `fd637bd`, CI https://github.com/kindimelokids/ebook-app/actions/runs/53220838046.
