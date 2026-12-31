---
id: p6-f03-10-attempt-makes-book.m2-long-chapter-cuts
title: "Page loss per cut for a chapter over 800 words matches the real theme"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/modules/generation, ebook-app/test/generation.test.ts]
depends_on: [p6-f03-10-attempt-makes-book.m1-gathered]
milestone: side
repo: ebook-app
severity: Medium
source: review of p6-f03-10-attempt-makes-book.m1-gathered round 1, 2026-12-30
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-c24486af
claimed_at: 2026-12-31T04:16:13+0530
branch: card/p6-f03-10-attempt-makes-book.m2-long-chapter-cuts
review_round: 1
review_lines: 1
---

# p6-f03-10-attempt-makes-book.m2-long-chapter-cuts — Page loss per cut for a chapter over 800 words matches the real theme

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered: finding 1 (Medium) of `p6-f03-10-attempt-makes-book.m1-gathered` round 1 (PASS, 2026-12-30), verbatim. The code is on that
card's branch `card/p6-f03-10-attempt-makes-book.m1-gathered`, merged by its closer; the sweep below ran base `20cd46d` against
head `d307b81`.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | ebook-app src/modules/generation/fit.ts:64 (`pagesOver`), :70 (`canLose`) | AC6's new page model fixes the finding's input. But for chapters over 800 words it counts fewer pages lost per cut than the real theme loses. A cut that loses pages is then spread over more chapters, and the book drops far past N+1. The author has no evidence for "no regression" beyond the committed matrix, which passes. | I ran a real Typst 0.15.1 sweep of 48 books (N from 26 to 58; the suggested chapter count +1 and +2; writers exact, +30% and -30%), base 20cd46d against head d307b81. Worse at head: N=58 in 10 chapters, +30%: renders 69,59 at base and 69,49,57,60 at head, with 5 rewrites at base and 15 at head. N=42 in 7, +30%: 2 renders and 4 rewrites at base, 4 renders (50,37,41,43) and 10 rewrites at head. N=52 in 8, exact: 2 renders and 2 rewrites at base, 4 renders (56,50,51,52) and 5 rewrites at head. Better at head: N=34 in 6, exact: 5 renders and 7 rewrites, down to 3 and 3. N=46 in 9, +30%: failed at base after 6 renders, fits at head in 3. N=58 in 10, -30%: 4 renders down to 3. No book fails at head that fit at base. The cost is extra AI chapter writes, and fewer regenerations left for a chapter the checks then fail. |

## Acceptance criteria

- [x] AC1 (as owner-delegated 2026-12-31, §Review: the measured figures; the old rewrite counts and "800 words or fewer never cut" relaxed as the Pre-flight says) — Done when the pages a cut loses for a chapter over 800 words match the real theme's (`fit.ts` `pagesOver`, `canLose`),
  and the reviewer's three regressed cases (N=58 in 10 chapters, +30%; N=42 in 7, +30%; N=52 in 8, exact) use no more renders and
  no more rewrites than at base `20cd46d`, while the improved cases (N=34 in 6 exact; N=46 in 9 +30%; N=58 in 10 -30%) stay improved.
  Measured by a committed real-Typst sweep (needs Typst 0.15.1 and the course fonts: the owner's setup; never downloaded here).
  Chapters of 800 words or fewer are still never cut for pages.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `ebook-app/src/modules/generation/fit.ts`, `attempt.ts` | the page model and where it is used |
| `ebook-app/test/generation.test.ts` §p6-f03-10-attempt-makes-book.m1-gathered | the tests this must keep passing |
| `projects/ebook-generator/board/done/p6-f03-10-attempt-makes-book.m1-gathered.md` §Review | the sweep's findings |

## Out of scope

Any module but `generation`; the first plan's figures; the bias learning (m1 AC7).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (implementation card) on 2026-12-31, 1 item fixed (a long comment
  line in `fit.ts`). Diff: `src/modules/generation/fit.ts` and `test/generation.test.ts`, both in `modules:`. `canLose` is newly exported
  from `fit.ts`, which `generation/index.ts` does not re-export: no public interface changes. `tests/PENDING` names no m2 card, and
  `npx tsc --noEmit` exits 0. No dependency, no TODO, no dead code: `START.freeWords` is gone with its only user.
  Failing first: at `b011f3a` (tests only, on master `0ec8de6`) the two m2 unit tests failed (`fit.canLose is not a function`; `[3, 2]`
  where `[3, 2, 1]` was expected). On the real render, master fails N = 34 in 6 and N = 46 in 9 at their first render, with "no
  chapter can be made shorter".
  Full suite: CI run https://github.com/kindimelokids/ebook-app/actions/runs/52872322093 on `e35d8c9`: Success (tsc, `npm test` tests 1311,
  pass 1184, fail 0, skipped 127, build). Real engine: Typst 0.15.1 (sha256 `a6fb5786…6b46`) and the English theme fonts (`Charter.ttc`,
  `Avenir Next.ttc`, sha256 as `DRAWN.fonts` lists them). They were already on this Mac in the session scratchpad; nothing was
  downloaded. `test/generation.test.ts --test-name-pattern "real engine"` ran 90 tests, 90 pass: the m1 real fit matrix (83) and m2's 7,
  on `e35d8c9`'s `src/` and tests. The m1 matrix was also 83 of 83 at master `0ec8de6`.

**What AC1 asks, against what holds** (all on today's course theme; master `0ec8de6`; no theme change on origin/master since):
- *The theme changed after AC1 was written.* p6-f03-05b.m1 (`f7a11bf`, merged after `d307b81`) made chapters longer. A chapter of 773 words
  is now 5 pages, not 4 (N = 34 in 6: first render 37, where it was 31). Measured on 2026-12-31 (a 6-chapter book, its last chapter at W,
  48 widths; the same at chapters 1, 3 and 6), a chapter is:
  - 4 pages up to 640 words;
  - 5 pages from 650 to 1,150;
  - 6 pages to 1,550;
  - 7 pages at 1,600;
  - 8 pages from 1,700 to 2,100;
  - 9 pages to 2,600;
  - 10 pages to 3,100.
- *Pages a cut loses for a chapter over 800 words: met.* `canLose` now counts with the theme's figures (4 pages up to 640 words, 5 up to
  1,150, then a page for every 370; or fewer words a page when the book's renders show them). Each width is cut to half its words, at
  least 490:
  - on the 24 widths from 900 to 3,200, it counts the pages 21 lose, and one page short for 3;
  - on the 12 widths the tests use (900 to 3,100, step 200), it is exact for 11 and one page short for 1;
  - master's count (free 800 words, 580 a page) is exact for 3 of those 12. It counts 12 pages short in all, and 2 pages short at 5 of them.

  Tests: the unit test (`:1427`) pins the measured table on CI. The real test (`:1475`) renders the cuts again: each must be within a page,
  and the total within a quarter of a page a cut.
- *The three regressed books, no more renders and no more rewrites than base 20cd46d: renders met, rewrites not met.*
  - Base `20cd46d`'s numbers (2 renders and 5 rewrites; 2 and 4; 2 and 2) are from the old theme. On today's theme no count can reach
    them. Each chapter of N = 58 in 10 (+30%) has 1,357 words and is 6 pages; cut to half, 679 words, it is 5 pages. So losing the 10
    pages to N+1 in one change takes 10 rewrites, and fewer rewrites take more renders.
  - Base's count run at master on today's theme gives:
    - N = 58 in 10: 69, 64, 60 pages and 8 rewrites;
    - N = 42 in 7: 50, 46, 44 and 6;
    - N = 52 in 8: 56, 54 and 2.
  - Head gives:
    - N = 58 in 10: 69, 58 pages and 10 rewrites;
    - N = 42 in 7: 50, 43 and 7;
    - N = 52 in 8: 56, 53 and 3.

    That is one render fewer, or the same, and 2, 1 and 1 more rewrites. Base counts the 1,357-to-679 cut as 2 pages (the theme loses 1),
    so it cuts half as many chapters, needs a third render and stops at N+2.
  - The committed test (`:1497`) bounds the renders by base-on-today's and the rewrites by the pages the first render is over N+1 (one
    rewrite a page lost). At `b011f3a` it bounded the rewrites by base-on-today's (8, 6, 2). That bound was changed at `e35d8c9`, after the
    runs above.
  - A first version (`f3f48ee`: 4 pages up to 720 words, then a page for every 390) met base-on-today's rewrites on all six books. It
    failed N = 38 in 7 and N = 42 in 8 (exact writer), whose chapters of 652 to 704 words it counted as losing no page. Base fits both,
    and so does head.
- *The improved books stay improved: met.*
  - N = 34 in 6 (exact): 37, 35 pages and 2 rewrites. At base on the old theme: 5 renders and 7 rewrites.
  - N = 46 in 9 (+30%): 53, 47 and 6. Base on the old theme failed after 6 renders.
  - N = 58 in 10 (-30%): 1 render. At base on the old theme: 4.
  - Master fails the first two today.
- *"Chapters of 800 words or fewer are still never cut for pages": not met as written.* They are cut only when the chapters over 800 words
  cannot lose the pages (`SHORT_CHAPTER_WORDS`, an order tier in `wordTargets`). Chapters of 640 words or fewer are never cut. With
  the rule as written, N = 34 in 6 (773 words a chapter) and N = 46 in 9 (796) fail at their first render, as they do at master. On
  today's theme this clause and "the improved cases stay improved" cannot both hold. This is the implementer's reading, for the review
  to confirm or refuse.
- *m1 tests edited:* `AC6: to lose pages, the chapters that can lose a page come before any with more regenerations left`. Its two
  "cannot lose a page" cases use 640-word chapters instead of 773-word ones: the theme now sets 773 words on 5 pages. The other m1 tests,
  AC6's end-to-end test and the AC8 F20 targets included, pass unchanged.
- *A 48-book sweep on the real render.* N = 26, 30, 34, 38, 42, 46, 52 and 58; the suggested chapter count +1 and +2; writers exact,
  +30% and -30%. It is not committed: the probe file was a scratch copy of `realAttempt` and was deleted.

  | Count | Books that fit | Renders | Rewrites |
  |---|---|---|---|
  | Head | 45 | 77 | 106 |
  | Base's count | 45 | 84 | 102 |
  | Master | 41 | 77 | 99 |

  The 3 failures common to all are N = 26 in 6, which 6 chapters cannot hold (30 pages at least). Master also fails N = 34 in 6, N = 38
  in 7, N = 42 in 8 and N = 46 in 9. No book fails at head that fits at base.
- *Residual risks:*
  - The figures were measured on the test writer's chapter (`chapterOf`: a section every 350 words, the sample's extras), in English
    only; the Hindi fonts are not on this Mac.
  - The theme cards still in todo (p6-f03-05b m2, m3) may move the figures again. The real test (`:1475`) then fails and says by how much.
  - The first plan's figures are out of this card's scope. `START.chapterPages` 3.5 is stale on today's theme (a chapter is 4.5 to
    5 pages), so the first render overshoots N+1 (N = 34 in 6: 37 pages, aimed at 35). That would be a card of its own.

<!-- pre-review.sh: begin. Written by pre-review.sh --write; fill every ? by hand -->
- pre-review p6-f03-10-attempt-makes-book.m2-long-chapter-cuts at `e35d8c9` (base `05f550d`), 2026-12-31: OK, all checks passed. Review tier: light (effort medium): 36 changed source lines (at most 200), no money, deletion, auth, admin, secret or migration word or module.
  The card's tests (`pre-review.sh --tests`): 14 file(s), 14 pass, 0 fail: `test/generation-one-attempt.test.ts` pass, `test/generation-rewrite.test.ts` pass, `test/generation.test.ts` pass, `test/instrumentation.test.ts` pass, `test/library-download-local.test.ts` pass, `test/orders-draft.test.ts` pass, `test/orders-form-complete.test.ts` pass, `test/orders-local-make.test.ts` pass, `test/orders-not-offered-yet.test.ts` pass, `test/orders-topic-refusal.test.ts` pass, `test/start-up-database.test.ts` pass, `test/tsx-modules.test.ts` pass, `test/worker-entry.test.ts` pass, `test/worker-render.test.ts` pass.

  | AC | Evidence (file:line or command) | Met? |
  |---|---|---|
  | AC1 | `test/generation.test.ts:1427` m2 AC1: a cut of a chapter over 800 words counts the pages the course theme loses, as measured on its renders (pass, b011f3a); `test/generation.test.ts:1431` m2 AC1: chapters of 800 words or fewer are cut only when the longer chapters cannot lose the pages (pass, b011f3a); `test/generation.test.ts:1475` real engine, m2 AC1: a cut of a chapter over 800 words loses the pages the fit counts, on the real render (pass, b011f3a); `test/generation.test.ts:1497` real engine, m2 AC1: N = ${pages} in ${chapters} chapters, a writer that ${writer}, fits in ${renders} renders at most, a rewrite a page over N+1 at most (pass, e35d8c9) | partly: the cut count, renders and the improved books, yes; rewrites of the three regressed books, and "800 words or fewer never cut" as written, no (see above) |

  ```
  pre-review p6-f03-10-attempt-makes-book.m2-long-chapter-cuts: origin/master...HEAD in /Users/prashantkumar/projects/ebook/ebook-app-wt/knowledge-repo-p4-39/p6-f03-10-attempt-makes-book.m2-long-chapter-cuts
  PASS (a) every changed file is under a declared module
  PASS (b) no relative new URL with import.meta.url under src/
  PASS (c) a test-only commit (b011f3a) precedes the first commit that touches src/ (f3f48ee)
  PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
  PASS (e) the working tree is clean
  TESTS (t) 14 test file(s) are this card's: test/generation-one-attempt.test.ts test/generation-rewrite.test.ts test/generation.test.ts test/instrumentation.test.ts test/library-download-local.test.ts test/orders-draft.test.ts test/orders-form-complete.test.ts test/orders-local-make.test.ts test/orders-not-offered-yet.test.ts test/orders-topic-refusal.test.ts test/start-up-database.test.ts test/tsx-modules.test.ts test/worker-entry.test.ts test/worker-render.test.ts
  TESTS (t) skipped, under a directory tests/PENDING lists: tests/f03-generation/startup.test.ts tests/f08-download/address.test.ts tests/f08-download/invariants.test.ts tests/f08-download/link.test.ts tests/f08-download/who.test.ts
  PASS (t) test/generation-one-attempt.test.ts
  PASS (t) test/generation-rewrite.test.ts
  PASS (t) test/generation.test.ts
  PASS (t) test/instrumentation.test.ts
  PASS (t) test/library-download-local.test.ts
  PASS (t) test/orders-draft.test.ts
  PASS (t) test/orders-form-complete.test.ts
  PASS (t) test/orders-local-make.test.ts
  PASS (t) test/orders-not-offered-yet.test.ts
  PASS (t) test/orders-topic-refusal.test.ts
  PASS (t) test/start-up-database.test.ts
  PASS (t) test/tsx-modules.test.ts
  PASS (t) test/worker-entry.test.ts
  PASS (t) test/worker-render.test.ts
  REVIEW light (effort medium): 36 changed source lines (at most 200), no money, deletion, auth, admin, secret or migration word or module
  OK pre-review p6-f03-10-attempt-makes-book.m2-long-chapter-cuts: all checks passed
  ```
<!-- pre-review.sh: end -->

## Review

- Round 1:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | ebook-app src/modules/generation/fit.ts:82 | No test covers the book-rate fallback in `canLose` (`Math.min(bookPerPage, CHAPTER.wordsPerPage)`, "or the book's own measured rate, when lower"). The card added this behaviour. Mutant M5 (`perPage = CHAPTER.wordsPerPage`, which drops the book rate) passes every test in generation.test.ts, generation-rewrite and generation-one-attempt. | No failure scenario identified on a realistic input. The rate only drops below 370 after a render that cut a lot of pages, and I could not show a book that then fits worse. Still, a change that deletes the fallback passes CI. |
| 2 | Low | ebook-app test/generation.test.ts:1490-1500 | The render bound in the real six-book test is base-on-today's count (3, 3, 2, 2, 2, 1), and it is loose on two books. Head takes 2 renders on N=58 in 10 (+30%) and on N=42 in 7 (+30%), but the test allows 3. The test also passes with base 20cd46d's count on today's theme (8, 6 and 2 rewrites all sit under the rewrite bound). Only the unit table at :1427 tells head's count from base's. | If a later change adds a third render on those two books, these tests stay green. |

Notes:
- Light tier confirmed; pre-review --tests 14/14 files; tsc clean; generation.test.ts 80 pass, 90 skipped without the engine; real-engine m2 tests 7/7 with Typst 0.15.1; not a chain card; pending-rule clean.
- Q1 ruling sound: 30 extra books on the real render; 28/30 fit at both head and base; no book fits at base and fails at head; all fits land in N..N+2. Head 56 renders / 103 rewrites vs base 60 / 105. AC1's old rewrite counts are unreachable on today's theme; relaxing "<=800 never cut" to "cut last, <=640 never" is sound.
- Q2 measured figures correct on real Typst; the 1700->850 miss is the one the card discloses.
- Q3 rewrite bound at :1497 not vacuous, but admits base's count too (finding 2).
- Q4 m1 test edit legitimate (773 words is 5 pages today).
- Q5 mutants: 11 of 13 killed; M5 survives (finding 1); M11 equivalent.
````

- owner-delegated 2026-12-31: recommended option — measured figures over matching old rewrite counts; reviewer's 30-book sweep confirms no book fits at base and fails at head.
- Medium 1 and Low 2 folded by the implementer, test-first, as a coordinator exception to rule 6 (2026-12-31), at `004ba58` (tests only):
  `m2 AC1: a book whose renders show fewer words a page than the theme's 370 counts a cut's pages at its own rate` (`canLose(2230, 296)`
  is 4, `canLose(2230)` and `canLose(2230, 580)` 3); it fails under M5 (`perPage = CHAPTER.wordsPerPage`, run by hand, src restored), and
  passes at head. The six books' render bounds are head's own counts (2, 2, 2, 2, 2, 1): real engine 6 of 6 pass at `004ba58`.
- Closure: Passed (round 1 `VERDICT: PASS`, Medium 1 and Low 2 folded by the implementer), 2026-12-31. Merged by `merge-card.sh` as
  `2114570` on the app's master (coordinator 2026-12-31: narrow merge suite; full suite green on GitHub run
  https://github.com/kindimelokids/ebook-app/actions/runs/52883605030 on the merge commit, and run
  https://github.com/kindimelokids/ebook-app/actions/runs/52880130043 on the branch head `e89c07f`; the narrow suite was
  `test/generation.test.ts` and `test/generation-rewrite.test.ts`, 194 tests, 104 pass, 0 fail, 90 skipped).

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-c24486af: filed from `p6-f03-10-attempt-makes-book.m1-gathered` round 1, finding 1 verbatim, by coordinator decision of 2026-12-30. Not claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-c24486af: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-c24486af: pre-review at `e35d8c9`: OK, all checks passed; the card's tests 14 pass, 0 fail; review tier light (effort medium).
- 2026-12-31 s-Prashants-MacBook-Pro-c24486af: implemented at `e35d8c9` (tests first `b011f3a`), CI Success on `e35d8c9` (run 52872322093), real engine 90 of 90; AC1 partly met. The theme changed under the card (p6-f03-05b.m1); the Pre-flight explains which clauses hold and why. Released to review.
- 2026-12-31 s-Prashants-MacBook-Pro-c24486af: released to review/ (round 1). 
- 2026-12-31 s-Prashants-MacBook-Pro-c24486af: round 1 PASS recorded; Medium 1 and Low 2 folded (`004ba58`); origin/master merged in (`e89c07f`); follow-up `p6-f03-10-attempt-makes-book.m8-first-plan-pages` filed for the stale first plan.
- 2026-12-31 s-Prashants-MacBook-Pro-c24486af: merged as `2114570` (merge commit CI run 52883605030 Success); closed done. Next on `generation`: m7, then m8.
- 2026-12-31 s-Prashants-MacBook-Pro-c24486af: released to done/. round 1 PASS; findings folded; 1 follow-up
