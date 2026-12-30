---
id: p6-f05-01-write-case-book.m1-key-pages-by-kind
title: "The case plan counts the answer key at 0.14 a chapter for MCQs alone or QnA alone, measured only for both"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/modules/writer, ebook-app/test/writer-case.test.ts, projects/ebook-generator/prototypes/page-fit]
depends_on: [p6-f05-01-write-case-book]
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-cf9b085a
claimed_at: 2026-12-31T03:44:22+0530
branch: card/p6-f05-01-write-case-book.m1-key-pages-by-kind
created: 2026-12-30
milestone: B
review_round: 2
review_lines: 1
---

# p6-f05-01-write-case-book.m1-key-pages-by-kind — The case plan counts the answer key at 0.14 a chapter for MCQs alone or QnA alone, measured only for both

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

Source: review of `p6-f05-01-write-case-book` round 1, 2026-12-30, Medium 1, verbatim from the reviewer:

| 1 | Medium | src/modules/writer/case-plan.ts:160-163 (and the card's Handoff log, residual risks) | The answer key is planned at 0.14 pages a chapter whenever MCQs or QnA are ordered. Page-fit measured that figure only with both ordered. The card says the error is "a page over at most", but it goes the other way: planning too many key pages leaves fewer case pages, so the book comes out short. | N=300, K=45, MCQs only: 38 chapters, so ceil(5.32) = 6 key pages are planned. If an MCQ-only key takes ≤0.10 a chapter (≤4 pages, not measured), the plan ends at N-1, which is below N to N+2, until p6-f05-09's fit adds cases. |

## Acceptance criteria

- [x] AC1 — The answer key of a case book with MCQs only, and with QnA only, is measured by page-fit's method (`prototypes/page-fit/README.md` §How it was measured, §AC1: the key's extent read from probes, in pages of the text area, per chapter), and the rows are committed beside page-fit's other case-book rows.
- [x] AC2 — `writer/case-plan.ts` plans the key from the measured row for the extras ordered (MCQs only, QnA only, both), and a test in `test/writer-case.test.ts` shows the plan within N to N+2 for N = 24, 50 and 300 with MCQs only and with QnA only, by the test's own count from the committed rows.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `ebook-app/src/modules/writer/case-plan.ts` | the plan |
| `projects/ebook-generator/prototypes/page-fit/README.md` §AC1, §How it was measured, §Re-run it | the method and the case-book rows |
| `ebook-app/test/writer-case.test.ts` | the case writer's tests, where this card's go |
| `board/done/p6-f05-01-write-case-book.md` | §Review round 1, the finding; §Handoff log, the choices |

## Out of scope

- A measurement that needs a paid call or Typst installed on this Mac: page-fit measures in Chrome, free.
- Any module but `writer`: a change there is a re-cut.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (implementation card) on 2026-12-31 (round 1 fixes), 0 items fixed. Full suite: GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/52855333638 on `35137e4`, Success, 7m 21s (tsc, `npm test`, build); round 1's was run 52851628635 on `157600a`, Success. `test/book-schema-copy.test.ts` fails locally only (knowledge repo's schema 2.0 against the app's 1.1; fixed by `p6-f05-12`; not this card's, not run, not touched). `pending-rule.sh` exits 0; this card is on no `tests/PENDING` line. Mutants (round 1 Medium 2): each key figure 0.01 up and down (0.26, 0.28, 0.19, 0.21, 0.12, 0.14), each killed (1 to 3 of 49 fail).

<!-- pre-review.sh: begin. Written by pre-review.sh --write; fill every ? by hand -->
- pre-review p6-f05-01-write-case-book.m1-key-pages-by-kind at `35137e4` (base `0ec8de6`), 2026-12-31: OK, all checks passed. Review tier: light (effort medium): 16 changed source lines (at most 200), no money, deletion, auth, admin, secret or migration word or module.
  The card's tests (`pre-review.sh --tests`): 6 file(s), 6 pass, 0 fail: `test/generation-one-attempt.test.ts` pass, `test/generation.test.ts` pass, `test/writer-case.test.ts` pass, `test/writer-how-to.test.ts` pass, `test/writer-picture.test.ts` pass, `test/writer.test.ts` pass.

  | AC | Evidence (file:line or command) | Met? |
  |---|---|---|
  | AC1 | knowledge repo `61bbcf23` (round 1 High 1; first `5751b22c`): `projects/ebook-generator/prototypes/page-fit/ac1_key_by_kind.csv` (15 rows) beside `ac1_extras.csv`; README §AC1 (case-book row, its paragraph: the recipe), §Re-run it (Low 3: `run_all.sh` does not make it), §Files. Page-fit's method: `measure_ac1.py` section C's case book, 6 / 25 / 38 chapters of 4 cases, each chapter's key built from the sample's `<h3>`, `.mc` letters and `<p>` QnA answers, plus, as the app prints it, one explanation line per MCQ (the sample's QnA sentences in turn, one sentence as the case prompt asks); extent between the `key` probes in pages of the text area; Chrome 159.0.8154.113 headless, this machine, 2026-12-31, no AI. MCQs only 1.154 / 4.862 / 7.38 pages, QnA only 0.698 / 3.003 / 4.578, both 1.598 / 6.695 / 10.156 (letters-only rows kept: both 0.86 repeats `ac1_extras.csv`, the reviewer's 1.154 and 7.38 repeat) | yes |
  | AC2 | `src/modules/writer/case-plan.ts:11-16, 43` (`35137e4`): MCQs only 0.20, QnA only 0.13, both 0.27 a chapter, the smallest hundredth at or above all three measured ratios, so ceil(figure × chapters) is the measured key's whole pages at all nine points. `test/writer-case.test.ts:333-353` N = 24, 50, 300 with MCQs only and QnA only (and every extra), within N to N+2, N or N+1 by the test's own count from `KEY_PAGES` (`:308-314`); at N=300, K=45, MCQs only, 38 chapters: 8 key pages planned (measured 7.38). Failed first: 8 of 49 at `157600a` with the tests of `503b2ae`. Scratch sweep (not committed): 832,320 plans, never null, all N or N+1 by the test's count. And `test/writer-case.test.ts:355` m1 AC2: the answer key is planned by the extras it answers: 300 pages in 38 chapters keep 8 key pages for MCQs only, 5 for QnA only, 11 for both (pass, 503b2ae); `test/writer-case.test.ts:371` m1 AC2 (round 1 Medium 2): 300 pages with ${name} in every chapter count from 3 to 38 (K holds it) land on N or N+1, no case page left (pass, 503b2ae) | yes |

  ```
  pre-review p6-f05-01-write-case-book.m1-key-pages-by-kind: origin/master...HEAD in /Users/prashantkumar/projects/ebook/ebook-app-wt/knowledge-repo-p4-33/p6-f05-01-write-case-book.m1-key-pages-by-kind
  PASS (a) every changed file is under a declared module
  PASS (b) no relative new URL with import.meta.url under src/
  PASS (c) a test-only commit (2bdb02a) precedes the first commit that touches src/ (157600a)
  PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
  PASS (e) the working tree is clean
  TESTS (t) 6 test file(s) are this card's: test/generation-one-attempt.test.ts test/generation.test.ts test/writer-case.test.ts test/writer-how-to.test.ts test/writer-picture.test.ts test/writer.test.ts
  TESTS (t) skipped, under a directory tests/PENDING lists: tests/f03-generation/attempts.test.ts tests/f03-generation/deadlines.test.ts tests/f03-generation/events.test.ts tests/f03-generation/save.test.ts tests/f03-generation/startup.test.ts
  PASS (t) test/generation-one-attempt.test.ts
  PASS (t) test/generation.test.ts
  PASS (t) test/writer-case.test.ts
  PASS (t) test/writer-how-to.test.ts
  PASS (t) test/writer-picture.test.ts
  PASS (t) test/writer.test.ts
  REVIEW light (effort medium): 16 changed source lines (at most 200), no money, deletion, auth, admin, secret or migration word or module
  OK pre-review p6-f05-01-write-case-book.m1-key-pages-by-kind: all checks passed
  ```
<!-- pre-review.sh: end -->

## Review

- Reviewer agent: `reviewer-code`
- Round 1: FAIL, 2026-12-31

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | ebook-app `src/modules/writer/case-plan.ts:12` (the figures come from knowledge repo `prototypes/page-fit/ac1_key_by_kind.csv`) | The MCQs-only answer key is planned at 0.07 pages a chapter. That figure was measured on the design sample's key, which prints only the letters row. The app prints more. `writer/schemas.ts:134-137` (origin/master) requires an explanation for every MCQ because "the answer key prints it". `render/adapters/typst/book.typ:487` (master) prints each explanation as its own line, after the letters. The case book's layout branch (`origin/card/p6-f05-04-lay-out-case-book`, `book.typ:504` and the shared `answer-key` at `:687`) does the same. So the author's flagged risk is real, and it runs the opposite way to the author's guess: planning too few key pages makes the book too long, not too short. The parent's both-ordered 0.14 is low for the same reason, but this card did not introduce that. | I re-ran page-fit's own render with the MCQs-only key plus five one-sentence explanations. For the sentences I reused the sample's own model-answer sentences, the length the case prompt asks for. Result: 1.154 pages for 6 chapters and 7.38 pages for 38 chapters, which is 0.19 a chapter, not 0.07. Take N=300, K=45, MCQs only, 38 chapters: the plan reserves 3 key pages, the key takes 8, and the book ends at N+5 or N+6, outside N to N+2. Before this card, 0.14 gave 6 planned pages and N+2 or N+3. p6-f05-09's fit can only fix this by removing cases that have already been written (and paid for), at most 6 fit renders. |
| 2 | Medium | ebook-app `test/writer-case.test.ts:308-349` | The tests pin the figures only to whole pages at N = 24, 50 and 300. Two mutants survive: QnA only 0.12 changed to 0.13 (46/46 pass) and both 0.14 changed to 0.15 (46/46 pass). | At 38 chapters, ceil(0.13×38) and ceil(0.12×38) are both 5, so the test cannot see the change. At 25 chapters 0.13 plans 4 key pages where 0.12 plans 3, and no test covers that chapter count. |
| 3 | Low | knowledge repo `prototypes/page-fit/README.md` §Re-run it | The new CSV's script was never committed, and `run_all.sh` does not produce `ac1_key_by_kind.csv`. §Re-run it does not say so. The prose recipe in §AC1 is the only route. | Someone re-running page-fit per §Re-run it does not get the file and has no pointer to the recipe. |
| 4 | Low | ebook-app `test/writer-case.test.ts:352` | The test name promises "3 key pages for MCQs only, 5 for QnA only", but it only checks that the case counts differ by 2. | Shifting both figures by the same number of pages would pass this test. The N=300 AC2 tests do catch that. |

Notes:
- The rows are credible and reproduce exactly (0.86/0.431/0.698 for 6 chapters; 5.506/2.716/4.578 for 38); 0.86 equals ac1_extras.csv.
- The app prints MCQ explanations in the key on master and on the case layout branch; rated High under AC2 (finding 1), not Critical, because p6-f05-09's fit catches the overshoot at a cost.
- Mutants: swapping 0.07/0.12 fails 3; 0.14 for every kind fails 3; MCQ 0.08 fails 2; QnA 0.13 and both 0.15 survive (finding 2).
- Light tier matches; writer-case 46/46, writer 96/96, generation 78/78, generation-one-attempt 36/36, writer-how-to 40/40, writer-picture 39/39; tests-first holds; only declared modules.
- Not verified: Typst not installed for the reviewer, so 0.19 is page-fit's Chrome layout of the sample key; even at one line per explanation the key would be about 0.13+ a chapter.
````

Round 1 follow-ups (coordinator 2026-12-31): High 1 fixed; Medium 2 and Lows 3, 4 folded (coordinator exception to rule 6, 2026-12-31).

- Round 2: PASS, 2026-12-31

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | ebook-app `src/modules/writer/case-plan.ts:16` (MCQs only 0.20); the model is knowledge repo `prototypes/page-fit/ac1_key_by_kind.csv` | Page-fit measures the key as one continuous column. The app's `answer-key` (`render/adapters/typst/book.typ`, the same text on master and on `origin/card/p6-f05-04-lay-out-case-book`) sets two balanced columns of about 80 mm and keeps each chapter whole (`together`). A column holds 2 or 3 chapters, so the key's length jumps in steps instead of growing smoothly. I rendered real 38-chapter MCQs-only keys with Typst 0.15.1 on the layout branch's composed input. They came to 7 to 10 pages; the plan reserves 8. That spread (4 page counts) is wider than the N..N+2 band (3), so no fixed per-chapter figure can keep every realistic book inside it. The plan is made before any explanation is written, which makes this the case fit's problem (p6-f05-09) rather than a wrong figure on this card. | N=300, K=45, MCQs only, 38 chapters. The plan gives 301 pages with 8 key pages. Explanations as long as the author's measure (the sample's QnA sentences), with chapter headings 2 or 3 characters longer than "Chapter 12: Stomach, fever and urine" so they wrap, give a 10-page key and a 303-page book (N+3). The same happens at 30 chapters (N=240): 6 key pages planned, 8 real. With the sample's own shorter MCQ explanations the key is 7 pages and the book 300 (N, still in the band). At 25 chapters (N=200) the real key is 6 pages against 5 planned for every heading length I tried: N+2, or N+3 once the judge adds the disclaimer page. |

Notes:
- Round 1's High is fixed: 0.20 / 0.13 / 0.27, each the smallest hundredth at or above the CSV ratios (0.1945, 0.1205, 0.2678). N=300, K=45, MCQs only, 38 chapters gives 301 (N+1) with 8 key pages.
- Real Typst key pages (sample-length / author's length / author's length with wrapping headings) vs plan: MCQs only 19ch 4/4/5 vs 4; 25ch 5/6/6 vs 5; 30ch 5/6/8 vs 6; 38ch 7/8/10 vs 8. Both 38ch 10/10/12 vs 11. QnA only 6/25/38ch 1/4/5, exactly the plan.
- Rated Medium: at the author's own content the key matches at 38 chapters; the book leaves N..N+2 only with longer content; no figure can fix a spread wider than the band.
- M2 mutants: all six ±0.01 now fail.
- pre-review.sh --tests OK, 6/6; writer-case 49/49; tests first (503b2ae fails 8 of 49 on 157600a's code); light tier; declared modules only.
- Not verified: CI run (no gh); English only; explanation length assumed.
````

Round 2 follow-up (coordinator 2026-12-31): Medium 1 filed verbatim as `todo/p6-f05-01-write-case-book.m2-key-column-steps`, and noted on `todo/p6-f05-09-attempt-makes-every-type` as a known input.

- Closure: Passed (round 2 `VERDICT: PASS`, one Medium), 2026-12-31. Medium 1 filed as `todo/p6-f05-01-write-case-book.m2-key-column-steps`. Merged by `merge-card.sh` (`FACTORY_MERGE_INSTALL='npm ci --offline'`) as `7e45251` on the app's master, branch head `121ffb5`. coordinator 2026-12-31: narrow merge suite (`test/writer-case.test.ts`, 49 of 49); full suite green on GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/52860564970

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a: filed from Medium 1 of `p6-f05-01-write-case-book` round 1 (coordinator instruction; rule 6 follow-up card).
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a: AC1 commits measured rows under `projects/ebook-generator/prototypes/page-fit/` (knowledge repo), which `modules:` (as the coordinator set it) does not name; the coordinator may add that path before a claim.
- 2026-12-31 s-Prashants-MacBook-Pro-cf9b085a: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-cf9b085a: pre-review at `157600a`: OK, all checks passed; the card's tests 6 pass, 0 fail; review tier light (effort medium).
- 2026-12-31 s-Prashants-MacBook-Pro-cf9b085a: implemented test-first on `card/p6-f05-01-write-case-book.m1-key-pages-by-kind` (base `ab55a0d`, head `157600a`; tests `2bdb02a`, code `157600a`); measured rows in knowledge repo `5751b22c`. The measuring script (`measure_key_kinds.py`, page-fit's `pf/` on `card/p4-03-page-fit.m2-gathered`) was run from a scratch copy and not committed (no code in this repo; the app's prototype folder is outside `modules:`); README §AC1 gives its recipe. Choices, owner-delegated 2026-12-31: recommended option: rows in a new `ac1_key_by_kind.csv`, not appended to round 1's `ac1_extras.csv` (its rows stay round 1's own, as §Re-run it says); per chapter rounded to the hundredth from 6 chapters, page-fit's convention (QnA only 0.1164 → 0.12; 38 chapters gave 0.1205, the same 5 pages at ceil). README held at 300 lines by joining header lines.
  **Residual risks:** the sample's answer key prints MCQ letters only, no explanation; the case writer requires each MCQ's explanation (parent's AC3), so if `layout` prints explanations in the key, an MCQ key is longer than measured and the plan short by up to its difference (not this card's: `layout`). English case page only, as page-fit (Hindi key unmeasured). Paid calls: none. Keys: none read.
- 2026-12-31 s-Prashants-MacBook-Pro-cf9b085a: released to review/ (round 1). implemented test-first; branch card/p6-f05-01-write-case-book.m1-key-pages-by-kind head 157600a; CI run 52851628635 Success; rows in knowledge repo 5751b22c
- 2026-12-31 s-Prashants-MacBook-Pro-cf9b085a: released to in-progress/. round 1 FAIL: fixing H1, folding M2, L3, L4
- 2026-12-31 s-Prashants-MacBook-Pro-cf9b085a: pre-review at `35137e4`: OK, all checks passed; the card's tests 6 pass, 0 fail; review tier light (effort medium).
- 2026-12-31 s-Prashants-MacBook-Pro-cf9b085a: round 1 FAIL fixed (coordinator 2026-12-31). High 1: the key re-measured as the app prints it (one explanation line per MCQ, writer `explainedDefs`, render `book.typ` `answer-key`), knowledge repo `61bbcf23`; plan 0.20 / 0.13 / 0.27 (MCQs only / QnA only / both). Both changed too: page-fit's 0.14 was the design sample's key, which prints MCQ letters only. Figure rule (owner-delegated 2026-12-31: recommended option): the smallest hundredth at or above the 6-, 25- and 38-chapter ratios, not the 6-chapter one rounded (that gave QnA 0.12, under 25 chapters' measured 3.003 pages). Medium 2 (folded): every chapter count 3-38 at N=300 per kind (`:370-384`); all six ±0.01 mutants killed. Low 3 (folded): §Re-run it points to §AC1's recipe. Low 4 (folded): `:355` asserts 8, 5 and 11 key pages against a tips-only book. Tests `503b2ae` before code `35137e4`.
  **Residual risks:** page-fit lays the key in the sample's one column; the app's `answer-key` sets two balanced columns (narrower lines, two a page), not measured here (Typst is not installed); English only; the explanation's length is the sample's QnA sentences, a real model's is unmeasured (paid call). Paid calls: none. Keys: none read.
- 2026-12-31 s-Prashants-MacBook-Pro-cf9b085a: released to review/ (round 2). round 1 fixes
- 2026-12-31 s-Prashants-MacBook-Pro-cf9b085a: released to done/. round 2 PASS; 1 follow-up
