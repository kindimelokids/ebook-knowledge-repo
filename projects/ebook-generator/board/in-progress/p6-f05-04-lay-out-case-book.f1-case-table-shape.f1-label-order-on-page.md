---
id: p6-f05-04-lay-out-case-book.f1-case-table-shape.f1-label-order-on-page
title: "Case tables: a real-Typst test pins each label immediately before its own column's cell, so a label drawn after its cell or on another cell fails"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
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

- [ ] AC1 — A real-Typst test reads each labelled row's text runs in page order (by baseline, then x) and asserts that every label
  comes immediately before its own cell's text, and that the label is its own column's name: for the reviewer's three two-dose
  tables (English and both Hindi), every row. It fails under the reproduction's T1 and T2 and passes on the code as it is.
- [ ] AC2 — The class: every place a label is set against a cell (the layout data `labels[k]` for cell `k`, and Typst's
  `numbered-line`) is pinned by a test on the page, not only in the data; the card states which tests and what each mutant gave.
- [ ] AC3 — Low 2: the two comments that say a labelled line costs one line of the row say what was measured (a labelled English
  row can take two lines; a part over its room is reported).
- [ ] AC4 — Low 3: `shownName` strips a trailing `.` and the visarga `ः` as well as the colon, so `Dose.` is labelled `Dose:` and
  `टिप्पणीः` in the note column prints bare as a usual name. A test fails on the code as it is.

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

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist (two kinds: name both) on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending — **not** a reviewer who graded either round of `p6-f05-04-lay-out-case-book.f1-case-table-shape`
- Round 2: pending — fresh

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-54179e75: created by split.sh from p6-f05-04-lay-out-case-book.f1-case-table-shape round 2 (depth 2).
- 2026-12-31 s-Prashants-MacBook-Pro-54179e75: filled in: the High verbatim, the two Lows by coordinator exception to rule 6 (2026-12-31); `modules:` narrowed to the files the fix and its tests touch.
- 2026-12-31 s-Prashants-MacBook-Pro-54179e75: claimed.
