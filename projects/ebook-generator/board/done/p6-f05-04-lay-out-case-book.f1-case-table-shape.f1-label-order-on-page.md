---
id: p6-f05-04-lay-out-case-book.f1-case-table-shape.f1-label-order-on-page
title: "Case tables: a real-Typst test pins each label immediately before its own column's cell, so a label drawn after its cell or on another cell fails"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/modules/layout/templates/case.ts, ebook-app/src/modules/render/adapters/typst/book.typ, ebook-app/test/render-case.test.ts, ebook-app/test/layout-case.test.ts, ebook-app/test/helpers/case-book.ts]
depends_on: []
repo: ebook-app
severity: High
milestone: B
parent: p6-f05-04-lay-out-case-book.f1-case-table-shape
depth: 2
source: review of p6-f05-04-lay-out-case-book.f1-case-table-shape round 2, 2026-12-31
created: 2026-12-31
claimed_by: s-Prashants-MacBook-Pro-54179e75
claimed_at: 2026-12-31T07:13:38+0530
branch: card/p6-f05-04-lay-out-case-book.f1-case-table-shape.f1-label-order-on-page
review_round: 1
review_lines: 1
---

# p6-f05-04-lay-out-case-book.f1-case-table-shape.f1-label-order-on-page — Case tables: each label pinned before its own cell on the page

## INDEX
1. [The finding, verbatim](#the-finding-verbatim) — the contract
2. [Reproduction](#reproduction)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## The finding, verbatim

Paste the reviewer's row and its concrete failure from `p6-f05-04-lay-out-case-book.f1-case-table-shape`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

> | # | Severity | File:line | Finding | Concrete failure |
> |---|----------|-----------|---------|------------------|
> | 1 | High | test/render-case.test.ts:465-503 (the test for src/modules/render/adapters/typst/book.typ:582-595 `numbered-line`) | The only test of how Typst draws a label is named "draw each dose's column name **before** it". It only checks that each row's 8.5 pt text contains every label somewhere on the row's lines. It never checks that a label comes before its own cell, or which cell it belongs to. In the code that matters (book.typ is where a label is placed against a cell), the label could be on the wrong side or on the wrong cell and every test would still pass. This falls under "missing test for the behaviour the card added". It is also a test that does not assert what its name says, which reviewer-code.md lists as Critical by default. I graded it High because the current output is correct. Round 1's H2 was the same class of finding and was also High. | I ran mutants against real Typst 0.15.1 with the `f1 H1` tests. **T1** draws the label after its cell (`span(theme, c)` first, then the label). Result: 2 pass, 0 fail. The PDF of the reviewer's English table then reads "1. Paracetamol **1 tablet every 6 hours** ADULT: half a tablet every 6 hours CHILD:" (from the run positions: y 111.3, x 83.7 dose, 124.0 "ADULT:", 138.5 child dose). A reader takes the child's dose to be the adult's. **T2** changes `labels.at(k)` to `labels.at(2 - k)`, giving "CHILD: Paracetamol ADULT: **1 tablet…** half a tablet…", where the child dose has no label again. Result: 2 pass, 0 fail. This is round 2's original ambiguity coming back with every test green. The layout tests pin `labels[k]` only in the data handed to render, not on the page. |

Also in this card's scope, as a coordinator exception to rule 6 (2026-12-31), the same verdict's two Lows, verbatim:

> | # | Severity | File:line | Finding | Concrete failure |
> |---|----------|-----------|---------|------------------|
> | 2 | Low | test/render-case.test.ts:462-463; src/modules/layout/templates/case.ts:65-66 | Two comments still say a labelled line costs one line of the row ("the line still costs one line of the row"; "a table costs a line a row"). The card measured that a labelled English row can take 2 lines. | The next session plans Treatment's space from the comment. In fact the reviewer's English table takes 5 lines, not 3, and a 3-row table with "Adult dose / Child dose" labels needs 88.2 pt against a 75 pt box (see Notes). |
> | 3 | Low | src/modules/layout/templates/case.ts:21 (`shownName`) | A name ending in other punctuation is labelled with doubled punctuation. Only a colon is stripped, and the Hindi visarga used as a colon is not. | `Dose.` prints "DOSE.:". `टिप्पणीः` (with the visarga) is labelled "टिप्पणीः:" when it should print bare, and the label also costs space. |

## Reproduction

```sh
# in the app worktree, at the chain's tip (`chain.sh --tip p6-f05-04-lay-out-case-book.f1-case-table-shape.f1-label-order-on-page`),
# with RENDER_TYPST_PATH (Typst 0.15.1) and RENDER_FONT_DIR (the case theme's fonts) set:
# T1: in src/modules/render/adapters/typst/book.typ `numbered-line`, draw the label after its cell (span(theme, c) first)
# T2: there, read `labels.at(2 - k)` for `labels.at(k)`
node --import ./test/helpers/tsx-register.ts --test --test-name-pattern='f1 H1' test/render-case.test.ts
```

Observed 2026-12-31 (reviewer, round 2): under each mutant the `f1 H1` tests give 2 pass, 0 fail, while the page reads "1. Paracetamol **1 tablet every 6 hours** ADULT: half a tablet every 6 hours CHILD:" (T1) or "CHILD: Paracetamol ADULT: **1 tablet…** half a tablet…" (T2).

## Acceptance criteria

- [x] AC1 — A real-Typst test reads each labelled row's text runs in page order (by baseline, then x) and asserts that every label
  comes immediately before its own cell's text, and that the label is its own column's name: for the reviewer's three two-dose
  tables (English and both Hindi), every row. It fails under the reproduction's T1 and T2 and passes on the code as it is.
- [x] AC2 — The class: every place a label is set against a cell (the layout data `labels[k]` for cell `k`, and Typst's
  `numbered-line`) is pinned by a test on the page, not only in the data; the card states which tests and what each mutant gave.
- [x] AC3 — Low 2: the two comments that say a labelled line costs one line of the row say what was measured (a labelled English
  row can take two lines; a part over its room is reported).
- [x] AC4 — Low 3: `shownName` strips a trailing `.` and the visarga `ः` as well as the colon, so a non-usual `Child.` is labelled `Child:`
  (not `Child.:`), and `Dose.` in the dose column and `टिप्पणीः` in the note column print bare as usual names. A test fails on the code as it is.

## Files to load

| Path | Why |
|---|---|
| `ebook-app/test/render-case.test.ts` (`f1 H1` tests), `ebook-app/src/modules/render/adapters/typst/book.typ` (`numbered-line`) | the defect: the test, and what it must pin |
| `ebook-app/src/modules/layout/templates/case.ts` (`shownName`, the `table` case) | Low 2, Low 3 |
| `projects/ebook-generator/board/done/p6-f05-04-lay-out-case-book.f1-case-table-shape.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.
- How a label looks or where it goes: the owner-delegated round 1 ruling of the parent stands (a label before its cell); only its test is missing.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (two kinds: Implementation card and Chain card) on 2026-12-31, 0 items fixed.
- **Commits:** tests first 31421d8 (the page-order test, and the Low 3 layout test, which failed on the code as it was), fix bc6f68c (Low 3 in `shownName`, Low 2 comments). `book.typ` is unchanged: the page was already right, only its test was missing. The card's own diff (`94b2edb..bc6f68c`): 3 files, `src/modules/layout/templates/case.ts`, `test/render-case.test.ts`, `test/layout-case.test.ts`, +55 −5.
- **AC1, the High:** `test/render-case.test.ts:519` (real Typst 0.15.1, fonts typst-verify plus links to Georgia, Kohinoor, Devanagari Sangam MN) reads each row of the reviewer's three tables (English, two Hindi) in page order, by baseline then x, joining neighbouring runs of one kind (label 8.5 pt, dose in the bold face, other text) with white space dropped, and asserts the row reads exactly: number and drug, label 1, dose cell, label 2, third cell. So each label is immediately followed by its own column's cell, and is its own column's name.
- **Mutants of `book.typ` `numbered-line`, real Typst, the `f1` render-case tests** (run at 861b009; each file restored after): T1 label after its cell: the new test fails (the two `f1 H1` tests pass, as the reviewer found). T2 `labels.at(2 - k)`: the new test fails (`f1 H1` pass). T3 `labels.at(calc.rem(k + 1, 3))`: the new test fails (`f1 H1` pass). T4 label not drawn: the new test and `f1 H1` (466) fail. Unmutated: all pass.
- **AC2, the class:** a label is set against a cell in two places. The layout data, `labels[k]` for cell `k` (`templates/case.ts`), is pinned in the data by `test/layout-case.test.ts:361`, `:391` (round 1) and, through the page, by `render-case:519`; mutant "labels reversed in layout" fails 3 layout-case tests. Typst's `numbered-line` is pinned on the page by `render-case:519` (T1-T4 above). The general set prints no numbered labelled line (What to do is a list), so there is no other place.
- **AC3, Low 2:** the comments at `templates/case.ts` (the `table` case) and `render-case.test.ts` (the `f1 H1` section) now say a labelled row can wrap (an English two-dose row measured two lines) and a part over its five lines is reported. Comments only.
- **AC4, Low 3:** `shownName` strips a trailing run of white space, colons, full stops and the visarga (U+0903). `test/layout-case.test.ts:413`: `Dose.` (dose column) and `खुराकः` / `टिप्पणीः` print bare; `Child.` gets `Child:`; `बड़ों के लिएः` and `बच्चों के लिए :` get one colon; `Adult dose.:` gets `Adult dose:`. Mutants: full stop kept, visarga kept, colon kept: each fails it. **Residual:** a Hindi column name whose last letter is a real visarga (`प्रातः`, morning) is labelled without it (`प्रात:`), still readable; the coordinator's scope asked for the visarga to go.
- **Real Typst, the case files:** at bc6f68c, `render-case`, `layout-case`, `render`, `layout`, `writer-case`: 225 tests, 225 pass, 0 skipped. After the origin/master merge (861b009, e4e991c: book schema 2.0, clean): `render-case`, `layout-case`, `writer-case`, `book-schema-2`: 122/122, 0 skipped. `npx tsc --noEmit` clean.
- **pre-review's 10 FAIL (a) lines and its AC table's `book-schema-2` rows are the origin/master merge e4e991c**, not this card (book-model, `writer/schemas.ts`, pg helpers and their tests): pre-review diffs against the chain's tip 94b2edb. Its REVIEW line, full (effort high), "814 changed source lines", counts that merge too; its check (c) named main's commits, and this card's own order is 31421d8 (tests) before bc6f68c. Every test file it ran passed.
- **Full suite (CI):** https://github.com/kindimelokids/ebook-app/actions/runs/52882216227 — Success on `861b009` (tsc, npm test, build).
- **Chain:** `chain.sh --check-base` exit 0 at 861b009; `chain.sh --may-merge` exit 0 (no other chain card open), so this card merges the chain after its PASS. Not on any `tests/PENDING` line.

<!-- pre-review.sh: begin. Written by pre-review.sh --write; fill every ? by hand -->
- pre-review p6-f05-04-lay-out-case-book.f1-case-table-shape.f1-label-order-on-page at `861b009` (base `94b2edb`), 2026-12-31: FAIL, 10 problem(s). Review tier: full (effort high): 814 changed source lines, over 200.
  The card's tests (`pre-review.sh --tests`): 23 file(s), 23 pass, 0 fail: `test/book-schema-2.test.ts` pass, `test/generation-one-attempt.test.ts` pass, `test/generation-rewrite.test.ts` pass, `test/generation.test.ts` pass, `test/instrumentation.test.ts` pass, `test/layout-case.test.ts` pass, `test/layout.test.ts` pass, `test/library-download-local.test.ts` pass, `test/orders-draft.test.ts` pass, `test/orders-form-complete.test.ts` pass, `test/orders-local-make.test.ts` pass, `test/orders-not-offered-yet.test.ts` pass, `test/orders-topic-refusal.test.ts` pass, `test/pg-shared.test.ts` pass, `test/render-case.test.ts` pass, `test/render.test.ts` pass, `test/schema-check.test.ts` pass, `test/start-up-database.test.ts` pass, `test/tsx-modules.test.ts` pass, `test/worker-concurrency.test.ts` pass, `test/worker-entry.test.ts` pass, `test/worker-render.test.ts` pass, `test/writer-case.test.ts` pass.

  | AC | Evidence (file:line or command) | Met? |
  |---|---|---|
  | AC1 | `test/render-case.test.ts:519` real engine, f1.f1 AC1: read in order, each row is number and drug, then each label immediately followed by its own column's cell (pass, 31421d8); fails under T1, T2, T3, T4 | yes |
  | AC2 | `test/render-case.test.ts:519` (Typst `numbered-line`, T1-T4) and `test/layout-case.test.ts:361`, `:391` (layout `labels[k]`; mutant labels reversed: 3 fail) | yes |
  | AC3 | comments at `src/modules/layout/templates/case.ts` (the `table` case) and `test/render-case.test.ts` (`f1 H1` section), bc6f68c; measured by `render-case:466` (en rows 2, 1, 2 lines) | yes |
  | AC4 | `test/layout-case.test.ts:413` f1.f1 AC4 (Low 3) (pass at bc6f68c, failed at 31421d8; mutants full stop / visarga / colon kept each fail it) | yes |

  ```
  pre-review p6-f05-04-lay-out-case-book.f1-case-table-shape.f1-label-order-on-page: origin/card/p6-f05-04-lay-out-case-book.f1-case-table-shape...HEAD in /Users/prashantkumar/projects/ebook/ebook-app-wt/knowledge-repo-p4-31/p6-f05-04-lay-out-case-book.f1-case-table-shape.f1-label-order-on-page
  FAIL (a) src/modules/book-model/README.md is not under any of the card's modules (modules: src/modules/layout/templates/case.ts src/modules/render/adapters/typst/book.typ test/render-case.test.ts test/layout-case.test.ts test/helpers/case-book.ts)
  FAIL (a) src/modules/book-model/book-schema.json is not under any of the card's modules (modules: src/modules/layout/templates/case.ts src/modules/render/adapters/typst/book.typ test/render-case.test.ts test/layout-case.test.ts test/helpers/case-book.ts)
  FAIL (a) src/modules/book-model/index.ts is not under any of the card's modules (modules: src/modules/layout/templates/case.ts src/modules/render/adapters/typst/book.typ test/render-case.test.ts test/layout-case.test.ts test/helpers/case-book.ts)
  FAIL (a) src/modules/book-model/types.ts is not under any of the card's modules (modules: src/modules/layout/templates/case.ts src/modules/render/adapters/typst/book.typ test/render-case.test.ts test/layout-case.test.ts test/helpers/case-book.ts)
  FAIL (a) src/modules/writer/schemas.ts is not under any of the card's modules (modules: src/modules/layout/templates/case.ts src/modules/render/adapters/typst/book.typ test/render-case.test.ts test/layout-case.test.ts test/helpers/case-book.ts)
  FAIL (a) test/book-schema-2.test.ts is not under any of the card's modules (modules: src/modules/layout/templates/case.ts src/modules/render/adapters/typst/book.typ test/render-case.test.ts test/layout-case.test.ts test/helpers/case-book.ts)
  FAIL (a) test/fixtures/writer-schemas-1.1.json is not under any of the card's modules (modules: src/modules/layout/templates/case.ts src/modules/render/adapters/typst/book.typ test/render-case.test.ts test/layout-case.test.ts test/helpers/case-book.ts)
  FAIL (a) test/helpers/pg.ts is not under any of the card's modules (modules: src/modules/layout/templates/case.ts src/modules/render/adapters/typst/book.typ test/render-case.test.ts test/layout-case.test.ts test/helpers/case-book.ts)
  FAIL (a) test/pg-shared.test.ts is not under any of the card's modules (modules: src/modules/layout/templates/case.ts src/modules/render/adapters/typst/book.typ test/render-case.test.ts test/layout-case.test.ts test/helpers/case-book.ts)
  FAIL (a) test/schema-check.test.ts is not under any of the card's modules (modules: src/modules/layout/templates/case.ts src/modules/render/adapters/typst/book.typ test/render-case.test.ts test/layout-case.test.ts test/helpers/case-book.ts)
  PASS (b) no relative new URL with import.meta.url under src/
  PASS (c) a test-only commit (05d9710) precedes the first commit that touches src/ (8498214)
  PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
  PASS (e) the working tree is clean
  TESTS (t) 23 test file(s) are this card's: test/book-schema-2.test.ts test/generation-one-attempt.test.ts test/generation-rewrite.test.ts test/generation.test.ts test/instrumentation.test.ts test/layout-case.test.ts test/layout.test.ts test/library-download-local.test.ts test/orders-draft.test.ts test/orders-form-complete.test.ts test/orders-local-make.test.ts test/orders-not-offered-yet.test.ts test/orders-topic-refusal.test.ts test/pg-shared.test.ts test/render-case.test.ts test/render.test.ts test/schema-check.test.ts test/start-up-database.test.ts test/tsx-modules.test.ts test/worker-concurrency.test.ts test/worker-entry.test.ts test/worker-render.test.ts test/writer-case.test.ts
  TESTS (t) skipped, under a directory tests/PENDING lists: tests/f03-generation/startup.test.ts tests/f08-download/address.test.ts tests/f08-download/invariants.test.ts tests/f08-download/link.test.ts tests/f08-download/who.test.ts
  PASS (t) test/book-schema-2.test.ts
  PASS (t) test/generation-one-attempt.test.ts
  PASS (t) test/generation-rewrite.test.ts
  PASS (t) test/generation.test.ts
  PASS (t) test/instrumentation.test.ts
  PASS (t) test/layout-case.test.ts
  PASS (t) test/layout.test.ts
  PASS (t) test/library-download-local.test.ts
  PASS (t) test/orders-draft.test.ts
  PASS (t) test/orders-form-complete.test.ts
  PASS (t) test/orders-local-make.test.ts
  PASS (t) test/orders-not-offered-yet.test.ts
  PASS (t) test/orders-topic-refusal.test.ts
  PASS (t) test/pg-shared.test.ts
  PASS (t) test/render-case.test.ts
  PASS (t) test/render.test.ts
  PASS (t) test/schema-check.test.ts
  PASS (t) test/start-up-database.test.ts
  PASS (t) test/tsx-modules.test.ts
  PASS (t) test/worker-concurrency.test.ts
  PASS (t) test/worker-entry.test.ts
  PASS (t) test/worker-render.test.ts
  PASS (t) test/writer-case.test.ts
  REVIEW full (effort high): 814 changed source lines, over 200
  FAIL pre-review p6-f05-04-lay-out-case-book.f1-case-table-shape.f1-label-order-on-page: 10 problem(s)
  ```
<!-- pre-review.sh: end -->

## Review

- Reviewer agent: `reviewer-code`
- Round 1: PASS (no findings), 2026-12-31, reviewer-code:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| — | — | — | No findings. | — |

Notes:
- Reviewed the card's own diff 94b2edb..bc6f68c (3 files, 9 source lines, all in modules) at full tier. Tests first at 31421d8; the master merge 861b009 has no conflict hunks, so pre-review's tier and FAIL (a) lines come from the merge.
- Q1, real Typst 0.15.1: T1, T2, T3 each fail the new test at render-case.test.ts:519 (T2 with a real assertion). Ten more placement mutants killed; two pass the new test but fail f1 H1; no placement mutant survives all three tests. Reversing labels in case.ts fails 3 layout-case tests and :519.
- Q2, visarga strip acceptable (प्रातः prints as "प्रात:", disclosed on the card). Keep-full-stop and keep-visarga mutants fail layout-case.test.ts:413.
- Q3, layout output and PDF bytes identical between 94b2edb and bc6f68c case.ts for en, hi, en 8 rows, general en/hi, the two-dose tables and colon-ended names.
- render-case, layout-case, render, layout, writer-case with real Typst: 225/225, none skipped; tsc clean.
- Q4: chain.sh --check-base 0 at 861b009; --may-merge 0. This card merges the chain.
````

- Closure: Passed (round 1, `VERDICT: PASS`), 2026-12-31. The chain merged (split-code-cards.md rule 3, `chain.sh --may-merge` exit 0): `card/p6-f05-04-lay-out-case-book.f1-case-table-shape.f1-label-order-on-page` at `7aa24b2` (head CI Success: https://github.com/kindimelokids/ebook-app/actions/runs/52888213032) merged into app master by `merge-card.sh --ci` (`FACTORY_MERGE_INSTALL='npm ci --offline'`, `--suite` layout-case.test.ts: 28/28) at `612e258`. coordinator 2026-12-31: narrow merge suite; full suite green on GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/52889731014 (the merge commit).
- Round 2: pending — fresh

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-54179e75: created by split.sh from p6-f05-04-lay-out-case-book.f1-case-table-shape round 2 (depth 2).
- 2026-12-31 s-Prashants-MacBook-Pro-54179e75: filled in: the High verbatim, the two Lows by coordinator exception to rule 6 (2026-12-31); `modules:` narrowed to the files the fix and its tests touch.
- 2026-12-31 s-Prashants-MacBook-Pro-54179e75: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-54179e75: pre-review at `861b009`: FAIL, 10 problem(s); the card's tests 23 pass, 0 fail; review tier full (effort high).
- 2026-12-31 s-Prashants-MacBook-Pro-54179e75 (implementer): branch made at the tip origin/card/p6-f05-04-lay-out-case-book.f1-case-table-shape (94b2edb); tests first 31421d8, fix bc6f68c, origin/master e4e991c merged at 861b009 (clean). CI Success https://github.com/kindimelokids/ebook-app/actions/runs/52882216227. T1-T4 each fail the new page-order test. Released to review.
- 2026-12-31 s-Prashants-MacBook-Pro-54179e75: released to review/ (round 1). CI Success 861b009; T1-T4 killed
- 2026-12-31 s-Prashants-MacBook-Pro-54179e75: round 1 PASS. origin/master merged in twice to keep the head over main (d948faf, 7aa24b2; both clean, CI Success). merge-card.sh merged the chain at `612e258`, merge commit CI https://github.com/kindimelokids/ebook-app/actions/runs/52889731014. HANDOFF chain line removed.
- 2026-12-31 s-Prashants-MacBook-Pro-54179e75: released to done/. round 1 PASS; chain merged
