---
id: p6-f05-01-write-case-book.m2-key-column-steps
title: "The case fit measures the real two-column answer key after the cases are written, and absorbs its spread of up to 2 pages"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/modules/generation, ebook-app/test/generation-case-key.test.ts]
depends_on: [p6-f05-01-write-case-book.m1-key-pages-by-kind, p6-f05-04-lay-out-case-book.f1-case-table-shape.f1-label-order-on-page, p6-f05-09-attempt-makes-every-type]
milestone: B
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-54179e75
claimed_at: 2027-01-02T07:07:40+0530
branch: card/p6-f05-01-write-case-book.m2-key-column-steps
created: 2026-12-31
review_round: 1
review_lines: 1
---

# p6-f05-01-write-case-book.m2-key-column-steps — The case fit measures the real two-column key and absorbs its spread

Implementer effort: Sonnet medium. Reviewer: reviewer-code, Opus high.

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Source: review of `p6-f05-01-write-case-book.m1-key-pages-by-kind` round 2, 2026-12-31, Medium 1, verbatim from the reviewer:

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | ebook-app `src/modules/writer/case-plan.ts:16` (MCQs only 0.20); the model is knowledge repo `prototypes/page-fit/ac1_key_by_kind.csv` | Page-fit measures the key as one continuous column. The app's `answer-key` (`render/adapters/typst/book.typ`, the same text on master and on `origin/card/p6-f05-04-lay-out-case-book`) sets two balanced columns of about 80 mm and keeps each chapter whole (`together`). A column holds 2 or 3 chapters, so the key's length jumps in steps instead of growing smoothly. I rendered real 38-chapter MCQs-only keys with Typst 0.15.1 on the layout branch's composed input. They came to 7 to 10 pages; the plan reserves 8. That spread (4 page counts) is wider than the N..N+2 band (3), so no fixed per-chapter figure can keep every realistic book inside it. The plan is made before any explanation is written, which makes this the case fit's problem (p6-f05-09) rather than a wrong figure on this card. | N=300, K=45, MCQs only, 38 chapters. The plan gives 301 pages with 8 key pages. Explanations as long as the author's measure (the sample's QnA sentences), with chapter headings 2 or 3 characters longer than "Chapter 12: Stomach, fever and urine" so they wrap, give a 10-page key and a 303-page book (N+3). The same happens at 30 chapters (N=240): 6 key pages planned, 8 real. With the sample's own shorter MCQ explanations the key is 7 pages and the book 300 (N, still in the band). At 25 chapters (N=200) the real key is 6 pages against 5 planned for every heading length I tried: N+2, or N+3 once the judge adds the disclaimer page. |

The case fit is `p6-f05-09-attempt-makes-every-type`'s (`generation`), not yet built, so this card follows it.

## Acceptance criteria

- [x] AC1 — After a case book's cases and extras are written, the attempt renders the real answer key (the app's two-column
      `answer-key`, each chapter kept whole) and measures its pages, rather than relying on the plan's per-chapter figure alone.
- [x] AC2 — The case fit absorbs a key that comes out up to 2 pages over or under the plan (for example by trimming or adding
      cases), so the book lands in N to N+2.
- [x] AC3 — Tests built from the reviewer's cases, each landing in N to N+2: N=300, K=45, MCQs only, 38 chapters, explanations
      as long as the sample's QnA sentences, chapter headings that wrap (key 10 pages against 8 planned); N=240, 30 chapters
      (6 planned, 8 real); N=200, 25 chapters (6 real against 5 planned), with and without the disclaimer page the judge adds;
      and the sample's own shorter MCQ explanations (key 7 pages, book at N).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `board/todo/p6-f05-09-attempt-makes-every-type.md` (or `done/`) | the case fit this card extends |
| `ebook-app/src/modules/writer/case-plan.ts` | the plan's key figures (0.20 / 0.13 / 0.27 a chapter) |
| `ebook-app/src/modules/render/adapters/typst/book.typ` `answer-key` | the two balanced columns, chapters kept whole |
| `projects/ebook-generator/prototypes/page-fit/README.md` §AC1 (case answer key by the extras it answers), §AC2: the fit loop | the measured key and the loop's stop rule |
| `board/done/p6-f05-01-write-case-book.m1-key-pages-by-kind.md` §Review round 2 | the reviewer's Typst numbers |

## Out of scope

- Changing the plan's per-chapter figures in `writer`: no fixed figure can hold a spread wider than the band (the finding).
- Any module but `generation`: a change there is a re-cut.
- A paid call or installing Typst on this Mac.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2027-01-02, 1 item fixed (a redundant `kind !== 'case'` term in `settled`: a how-to or picture book has no case to spare, so it was dead; mutant M1 below).
- Full suite: GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/53231979330 = Success at `498fd0b` (tsc, `npm test`, build). The real-Typst tests skip on CI (no Typst there).
- pre-review at `498fd0b`: 1 FAIL, kept on purpose: check (a) names `test/generation-case-key.test.ts`, this card's own new test file. `npm test` collects only `test/*.test.ts` and `tests/**` (package.json), never a file under `src/modules/generation`, so the card's tests cannot live in its module; the same as `p6-f05-09`'s `test/generation-types.test.ts`. It is no other module's code. Every other check passes; the card's 30 test files pass.
- What changed: `typed.ts:294-307` `settled`. The fit render already measured the whole book, the app's two-column key among it, and moved by whole cases (AC1's render is `p6-f05-09`'s). What the key's steps broke was the judge's page: a key a page over the plan left a book at N+2, kept, and the disclaimer page the AI judge adds later (`p6-f04-05`; `casePlan` plans N+1 for it) took it to N+3 (the reviewer's N=200 case). A case book's fit now stops at N to N+1 while a chapter has a case to spare; N+2 is kept on the 6th fit render and when no case can go. Picture and how-to fits are unchanged.
- Real Typst (re-measured on today's master, 2027-01-02; Typst 0.15.1, the case theme's Georgia and Avenir Next): the four cases' fit renders, with this test's fake writer (the sample's case parts; the card's explanations and headings), were N=300 long/wrap 305 -> 300, N=240 long/wrap 245 -> 240, N=200 half long 203 -> 201, N=300 sample explanations 302 -> 300 (scratch run with the sample's four cases cycled; the committed tests `:276` use its first case and pass, 14/14 with `RENDER_TYPST_PATH`/`RENDER_FONT_DIR` set). The first renders are 1 to 2 pages over the reviewer's (303, 243, 202, 300): this fake's cases and extras are not the reviewer's composed input. Removing 1 case lost 2 pages twice (a contents page with it): the real contents set about 35 lines a page against the plan's 33, so a change of cases can move a contents page too. A band of 2 pages (N to N+1) absorbs that: each fit ended in 2 renders, never bouncing.
- The fake render's key (`test/generation-case-key.test.ts:36-67`): two columns of 34 lines, the first page's 30, each chapter's answers whole in one column (heading 1 or 2 lines, chips 1, an explanation a line per 8 words, 1 below). Its sizes are set so each case's key has the pages the reviewer measured; the 25-chapter case takes half its chapters with long explanations, half the sample's, as no one size gave 6 pages there (the reviewer's inputs are not on the board).

<!-- self-review: begin. Written once by pre-review.sh --write from factory/standards/review-lessons.md -->
Self-review (`factory/standards/review-lessons.md`): tick each class once checked, or say on its line why it cannot apply.
- [x] 1. A change to the code leaves its tests green (a mutant survives): For each behaviour you added, flip a condition, drop a guard, swap two arguments or return early in src, run your tests, restore; any mutant that survives gets a test ([Self-run mutants](#self-run-mutants)) — six mutants, each killed; the one survivor was a redundant term, removed
- [x] 2. A test does not assert what its name says: Read each test beside its name: "X comes before Y" checks the order, not only that both appear; a test named for an AC asserts that AC's outcome — each test's name read against its asserts (first render, key pages, band, the judge's page)
- [x] 3. A shape, name or URL clashes with the module map, surface map or a later card: Read the module-map and surface-map rows of every interface and route you touch, and the ACs of every todo card that depends on yours; match field names and URLs exactly (returnTo=, endedAt) and do not pin with strict equality a shape a later card must extend — no interface, field or route changed; no todo card depends on this one
- [x] 4. Figures measured on a stale base, not on today's master: Re-measure every figure your card states on today's master and the merged theme, not the numbers written in the card — re-measured on today's master under real Typst (above)
- [x] 5. Layout checked by the text present, not by the page under real Typst: Render under real Typst and check positions, order and overflow marks; anything too big for its box is reported, never clipped silently — no layout change; the fit renders checked on real Typst by their page counts
- [x] 6. Hindi or other non-Latin text set wrong: No letter-spacing on Devanagari, natural grammar, upright text; look at the rendered Hindi and Urdu, not only the Latin sample — not applicable: no text is set; the fit counts pages in any language
- [x] 7. Count everything the card names: List every item, word, field and case the card names, read the schema for each field before deciding what to measure, and check your output covers each one — each case the card names (N=300, 240, 200 with and without the disclaimer page, the sample's key) has a test
- [x] 8. Two texts disagree after the change: Search every file that states the rule or value you changed (grep its key words) and bring each one in line, or name it out of scope — `casePlan`'s JSDoc already says the judge's page takes the book to N+2; `runTyped`'s JSDoc (N to N+2) still holds
- [x] 9. A fix covers one path and the class stays (half-fixed, or a fix that breaks something): After a fix, name the class of the defect and check every path that has it; re-run the tests the fix could break — the class (a fit that stops at N+2 with no room for a later page) is only the case fit's; a picture book cannot gain a disclaimer page from a case removal and is left as it was (residual below)
- [x] 10. An AC is ticked but not met: For each ticked AC, read its exact words against the evidence row; tick only what the evidence proves — each AC read against its rows
- [x] 11. A claim the cited source does not support: Open each cited page and find the sentence that says it; otherwise tag the claim `UNVERIFIED` — the reviewer's figures are quoted from the card; mine are from the runs named
- [x] 12. A file outside the card's declared modules is changed: Before each commit, check the diff's paths against the card's `modules:` (`pre-review.sh` check a) — one test file outside, explained above
  Mutants, one line each: `- Mutant: <file:line> <change>, killed by <test file:line>`.
- Mutant: typed.ts:302 `pages < range[1]` -> `pages <= range[1]`, killed by test/generation-case-key.test.ts:193 (both N=200 cases: 202 kept)
- Mutant: typed.ts:307 `settled(pages, fitting)` -> `fits(pages)` (the old rule), killed by test/generation-case-key.test.ts:193 (both); on real Typst also :276 (N=300 sample, 302 kept)
- Mutant: typed.ts:302 drop `|| fitting === MAX_RENDERS`, killed by test/generation-case-key.test.ts:246 (fails on the page fit at render 6, N+2)
- Mutant: typed.ts:302 drop `|| cases.every((list) => list.length <= 1)`, killed by test/generation-case-key.test.ts:237 (3 single-case chapters at N+2 fail)
- Mutant: typed.ts:302 `list.length <= 1` -> `list.length <= 0`, killed by test/generation-case-key.test.ts:237
- Mutant: typed.ts:302 `cases.every(...)` -> `false`, killed by test/generation-case-key.test.ts:237 and :257 (a picture book's N+2 refitted)
- Mutant (survived, then removed): `kind !== 'case' ||` dropped from `settled` survived: it was redundant (no case in a how-to or picture book), so the term is gone; :257 pins the behaviour.
<!-- self-review: end -->

<!-- pre-review.sh: begin. Written by pre-review.sh --write; fill every ? by hand -->
- pre-review p6-f05-01-write-case-book.m2-key-column-steps at `498fd0b` (base `16bd0f4`), 2027-01-02: FAIL, 1 problem(s). Review tier: light (effort medium): 12 changed source lines (at most 200), no money, deletion, auth, admin, secret or migration word or module.
  The card's tests (`pre-review.sh --tests`): 30 file(s), 30 pass, 0 fail: `test/generation-case-key.test.ts` pass, `test/generation-one-attempt.test.ts` pass, `test/generation-rewrite.test.ts` pass, `test/generation-types.test.ts` pass, `test/generation.test.ts` pass, `test/instrumentation.test.ts` pass, `test/library-being-made.test.ts` pass, `test/library-book-page.test.ts` pass, `test/library-download-local.test.ts` pass, `test/library-link.test.ts` pass, `test/library-list.test.ts` pass, `test/orders-draft.test.ts` pass, `test/orders-form-complete.test.ts` pass, `test/orders-local-make.test.ts` pass, `test/orders-not-offered-yet.test.ts` pass, `test/orders-order-words.test.ts` pass, `test/orders-topic-refusal.test.ts` pass, `test/start-up-database.test.ts` pass, `test/tsx-modules.test.ts` pass, `test/worker-concurrency.test.ts` pass, `test/worker-entry.test.ts` pass, `test/worker-render.test.ts` pass, `tests/f05-types/how-to-bias.test.ts` pass, `tests/f05-types/how-to-fit.test.ts` pass, `tests/f05-types/pictures.test.ts` pass, `tests/f05-types/whole-page-fit.test.ts` pass, `tests/f08-download/address.test.ts` pass, `tests/f08-download/invariants.test.ts` pass, `tests/f08-download/link.test.ts` pass, `tests/f08-download/who.test.ts` pass.

  | AC | Evidence (file:line or command) | Met? |
  |---|---|---|
  | AC1 | `test/generation-case-key.test.ts:209` AC1: the fit renders come after every case and extras is written, each with every chapter's answers, and the fit moves by the pages the render measured, not the plan's key (pass, 9de1124); `test/generation-case-key.test.ts:276` AC1, AC3 on real Typst: ${name}: the fit renders the real two-column key and stops in N to N+1 (pass, 498fd0b) | yes |
  | AC2 | `test/generation-case-key.test.ts:226` AC2: a key 2 pages under the plan (N-1) is absorbed by cases added, the book in N to N+1 (pass, 9de1124); `test/generation-case-key.test.ts:237` AC2: a book at N+2 with no chapter that can spare a case is kept at N+2, not failed (pass, 9de1124); `test/generation-case-key.test.ts:246` AC2: a case book still at N+2 on its last fit render is kept there, not failed on the page fit (pass, 0000464); `test/generation-case-key.test.ts:257` AC2: the page left for the judge's disclaimer page is the case fit's alone: a picture book's first render at N+2 is kept (pass, 0000464) | yes |
  | AC3 | `test/generation-case-key.test.ts:183` AC3: N=300, K=45, MCQs only, 38 chapters, explanations as long as the sample's QnA sentences, headings that wrap: key 10 pages against 8 planned, first render N+3, the book in N to N+2 with and without the judge's disclaimer page (pass, 9de1124); `test/generation-case-key.test.ts:188` AC3: N=240, 30 chapters, the same explanations and headings: key 8 pages against 6 planned, the book in N to N+2 with and without the judge's disclaimer page (pass, 9de1124); `test/generation-case-key.test.ts:193` AC3: N=200, 25 chapters, headings ${wraps ? 'that wrap' : 'of one line'}: key 6 pages against 5 planned, first render N+2, the book in N to N+1 without the judge's disclaimer page and N to N+2 with it (pass, 9de1124); `test/generation-case-key.test.ts:201` AC3: N=300, 38 chapters, the sample's own shorter MCQ explanations: key 7 pages against 8 planned, the book at N after one fit render (pass, 9de1124); `test/generation-case-key.test.ts:276` AC1, AC3 on real Typst: ${name}: the fit renders the real two-column key and stops in N to N+1 (pass, 498fd0b) | yes |

  ```
  pre-review p6-f05-01-write-case-book.m2-key-column-steps: origin/master...HEAD in /Users/prashantkumar/projects/ebook/ebook-app-wt/knowledge-repo-p4-31/p6-f05-01-write-case-book.m2-key-column-steps
  FAIL (a) test/generation-case-key.test.ts is not under any of the card's modules (modules: src/modules/generation)
  PASS (b) no relative new URL with import.meta.url under src/
  PASS (c) a test-only commit (9de1124) precedes the first commit that touches src/ (e6becb2)
  PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
  PASS (e) the working tree is clean
  WARN (m) the card changes code (src/ or factory/scripts/) and its Pre-flight lists no mutant: break your own code, then list each as '- Mutant: <file:line> <change>, killed by <test>' (factory/standards/review-lessons.md, Self-run mutants)
  TESTS (t) 30 test file(s) are this card's: test/generation-case-key.test.ts test/generation-one-attempt.test.ts test/generation-rewrite.test.ts test/generation-types.test.ts test/generation.test.ts test/instrumentation.test.ts test/library-being-made.test.ts test/library-book-page.test.ts test/library-download-local.test.ts test/library-link.test.ts test/library-list.test.ts test/orders-draft.test.ts test/orders-form-complete.test.ts test/orders-local-make.test.ts test/orders-not-offered-yet.test.ts test/orders-order-words.test.ts test/orders-topic-refusal.test.ts test/start-up-database.test.ts test/tsx-modules.test.ts test/worker-concurrency.test.ts test/worker-entry.test.ts test/worker-render.test.ts tests/f05-types/how-to-bias.test.ts tests/f05-types/how-to-fit.test.ts tests/f05-types/pictures.test.ts tests/f05-types/whole-page-fit.test.ts tests/f08-download/address.test.ts tests/f08-download/invariants.test.ts tests/f08-download/link.test.ts tests/f08-download/who.test.ts
  TESTS (t) skipped, under a directory tests/PENDING lists: tests/f03-generation/startup.test.ts
  PASS (t) test/generation-case-key.test.ts
  PASS (t) test/generation-one-attempt.test.ts
  PASS (t) test/generation-rewrite.test.ts
  PASS (t) test/generation-types.test.ts
  PASS (t) test/generation.test.ts
  PASS (t) test/instrumentation.test.ts
  PASS (t) test/library-being-made.test.ts
  PASS (t) test/library-book-page.test.ts
  PASS (t) test/library-download-local.test.ts
  PASS (t) test/library-link.test.ts
  PASS (t) test/library-list.test.ts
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
  REVIEW light (effort medium): 12 changed source lines (at most 200), no money, deletion, auth, admin, secret or migration word or module
  FAIL pre-review p6-f05-01-write-case-book.m2-key-column-steps: 1 problem(s)
  ```
<!-- pre-review.sh: end -->

## Review

- Reviewer agent: `reviewer-code`
- Round 1: PASS, 2027-01-02

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| — | — | — | No findings at any severity | — |

Notes:
- Light tier, 12 source lines; test-only commit 9de1124 precedes e6becb2.
- AC1-AC3 met (tests :183-:257); AC3 asserts N..N+1, stricter than asked.
- The stop rule cannot loop: at N+2 exactly one case (one page, or two with a contents page) is removed; no regeneration spent; capped at 6 renders; how-to and picture fits unchanged.
- Cannot drop below N or remove a chapter's last case.
- generation-case-key 10 pass / 4 skipped (real Typst); whole-page-fit 12/12; generation-types 13/13; how-to-fit 4/4; pictures 2/2; generation 90 pass / 94 skipped.
- Own mutants: 5 run, all killed.
- A case book at N+2 on render 6 still reaches N+3 with the disclaimer; left to p6-f04-05 AC3, recorded in the handoff log.
````

- Closure: merged at `14efb92` (app master). coordinator 2027-01-02: narrow merge suite; full suite green on GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/53234129789

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-cf9b085a: filed from Medium 1 of `p6-f05-01-write-case-book.m1-key-pages-by-kind` round 2 (coordinator instruction; rule 6 follow-up card). `modules:` is `p6-f05-09`'s (`generation`, which owns the case fit); `p6-f05-09` is not built yet, so this card depends on it, and the Medium is on its Handoff log as a known input.
- 2027-01-02 s-Prashants-MacBook-Pro-54179e75: claimed.
- 2027-01-02 s-Prashants-MacBook-Pro-54179e75: pre-review at `498fd0b`: FAIL, 1 problem(s); the card's tests 30 pass, 0 fail; review tier light (effort medium).
- 2027-01-02 s-Prashants-MacBook-Pro-54179e75 (implementer, Opus 5.5): built at `498fd0b` on `card/p6-f05-01-write-case-book.m2-key-column-steps`, CI https://github.com/kindimelokids/ebook-app/actions/runs/53231979330 Success. The pre-review FAIL (a) is the card's own new test file, explained in Pre-flight. For the reviewer: the real-Typst tests (`test/generation-case-key.test.ts:276`, 4 books, about 55 s) run with `RENDER_TYPST_PATH` and `RENDER_FONT_DIR` set; never run `test/generation.test.ts` with them. Residual, not this card's: a picture book's fit still stops at N+2, where a disclaimer page the judge adds would take it to N+3 (the picture plan's room for that page is `writer`'s; `p6-f04-05` re-fits after adding the page, its AC3).
- 2027-01-02 s-Prashants-MacBook-Pro-54179e75: released to review/ (round 1). built at 498fd0b; CI Success

- coordinator 2027-01-02: added the card's own new test file `ebook-app/test/generation-case-key.test.ts` to modules (p6-f05-09 precedent).
- 2027-01-02 s-Prashants-MacBook-Pro-54179e75: released to done/. round 1 PASS
