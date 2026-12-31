---
id: p6-f05-04-lay-out-case-book.f1-case-table-shape
title: "Case tables: the writer writes a Treatment table as drug / dose / note only, so no column name is lost when it prints as numbered lines"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/modules/writer/prompts/case.ts, ebook-app/src/modules/writer/checks.ts, ebook-app/src/modules/writer/index.ts, ebook-app/test/writer-case.test.ts, ebook-app/src/modules/layout, ebook-app/src/modules/render, ebook-app/test/layout-case.test.ts, ebook-app/test/render-case.test.ts, ebook-app/test/helpers/case-book.ts]
depends_on: []
repo: ebook-app
severity: High
milestone: B
parent: p6-f05-04-lay-out-case-book
depth: 1
source: review of p6-f05-04-lay-out-case-book round 2, 2026-12-31
created: 2026-12-31
claimed_by: s-Prashants-MacBook-Pro-54179e75
claimed_at: 2026-12-31T05:31:26+0530
branch: card/p6-f05-04-lay-out-case-book.f1-case-table-shape
review_round: 2
review_lines: 1
---

# p6-f05-04-lay-out-case-book.f1-case-table-shape — Case tables: the writer writes a Treatment table as drug / dose / note only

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

Paste the reviewer's row and its concrete failure from `p6-f05-04-lay-out-case-book`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

> | 1 | High | src/modules/layout/templates/case.ts:52-55 (the `table` case) with src/modules/render/adapters/typst/book.typ:581 (`numbered-line`) | The High 1 fix drops every case table's column names without saying so. The writer prompt (src/modules/writer/prompts/case.ts:55) asks for "a table of at most 4 columns". The schema requires `columns`. Nothing tells the writer that the column names are not printed, or that the table must be drug, dose, note. No check reports the loss. The style-spec does draw row 4 as "3 numbered lines: drug, dose in orange bold, short note", with no header, so the fix matches the approved design. It is only safe when the cells explain themselves. Before this fix the header was drawn. | Valid content (validate passes, `overflows: []`, 24 pages), real Typst: Treatment table with columns `Medicine / Adult dose / Child dose` and the row `Paracetamol / 500 mg every 6 hours / 120 mg every 6 hours`. It prints as "1. Paracetamol **500 mg every 6 hours** 120 mg every 6 hours". The reader can't tell which dose is the adult's and which is the child's (Prednisolone: "40 mg once a day, 5 days  1 mg/kg once a day, 3 days"). In a medical book the adult dose is the one printed in bold. The AI judge reads the JSON, not the PDF, so nothing downstream catches this. The general set's "What to do: … a table fits here" loses meaning the same way (e.g. Before/After columns). |

The round's note on it, verbatim: "On finding 1: the design is followed exactly; the defect is that stored `columns` became invisible while the writer prompt still invites header-dependent tables. Fix in layout or writer prompt; writer is outside this card's modules, so the split card may have to declare it. Without an owner ruling that drug/dose/note binds the writer, the silent dose ambiguity in a medical book is High."

**Owner ruling: owner-delegated 2026-12-31: recommended option — the approved design (style-spec §Case page row 4: drug, dose in bold, short note, no header) binds the writer.** So the fix is in the writer: the layout's numbered lines stay as the parent drew them.

**Round 1 ruling: owner-delegated 2026-12-31: recommended option** (coordinator, after round 1's High 1: a content heuristic always misses a phrasing) — **layout prints labels.** Each Treatment row stays one numbered line, drug, the dose cell in bold, a note, as the approved design. A cell after the first is preceded by its column's name as a small label, unless that name is a usual one for its place: the dose (2nd column) `dose`, `dosage`, `खुराक`, `मात्रा`, `डोज़`; the note (3rd) `note`, `notes`, `टिप्पणी`, `नोट`. So `Medicine / Adult / Child` prints "1. Paracetamol ADULT: **1 tablet…** CHILD: half a tablet…", and a usual drug / dose / note table prints exactly as before. The writer check keeps only the structural rules (a table only in Treatment, exactly three columns); its cell-reading rules are dropped. `layout` and `render` are in this card's modules.

## Reproduction

```sh
# in the app worktree, at the chain's tip (`chain.sh --tip p6-f05-04-lay-out-case-book.f1-case-table-shape`)
# 1. the prompt still invites any table:
grep -n 'table' src/modules/writer/prompts/case.ts
#    13: treatment ... 'a table of doses fits here'; 20: whatToDo ... 'a table fits here';
#    55: '... or a "table" of at most 4 columns.'
# 2. a case whose Treatment table is header-dependent validates and passes the writer's checks, then prints ambiguously:
#    caseSample('en') with chapter 0 case 0 parts[3] = [{ kind: 'table', columns: ['Medicine', 'Adult dose', 'Child dose'],
#      rows: [['Paracetamol', '500 mg every 6 hours', '120 mg every 6 hours']] }]
#    book-model validate -> { valid: true }; the writer's case checks (checks.ts) report nothing;
#    render (real Typst 0.15.1) -> overflows [], 24 pages, and the line "1. Paracetamol 500 mg every 6 hours 120 mg every 6 hours"
```

Observed 2026-12-31 (reviewer, round 2): the line prints with no column names, the adult dose in bold and the child dose beside
it, so the reader cannot tell which is which; the AI judge reads the JSON, so nothing downstream catches it.

## Acceptance criteria

- [x] AC1 — The case writer prompt (`prompts/case.ts`) asks for a Treatment table of exactly three columns, drug (or measure),
  dose, short note, in that order, one row a medicine or measure, and says the column names are not printed, so no cell may depend
  on its column's name (no "adult dose" / "child dose" or "before" / "after" columns). Its "a table of at most 4 columns" offer is
  gone. A test on the prompt text fails on the prompt as it is.
- [x] AC2 — A writer check (`checks.ts`) refuses a case whose table is any other shape: not three columns (e.g. the
  reproduction's, or 4 columns), or two columns that both hold doses, or a table outside the parts this card allows it in. The
  refusal names the case and the part, and the writer is asked again with it as feedback, as its other case checks are. Tests:
  the reproduction's table and a 4-column table are each refused and re-asked; a drug / dose / note table passes; each fails on
  the code as it is.
- [x] AC3 — The class: every other case part that asked for "a table" (the general set's What to do, "a table fits here", and any
  other the prompt names) either takes the same three-column rule with its own column meanings that print without a header, or
  asks for numbered lines or a list instead; the card states which, for each part, and a test pins it.
- [x] AC4 (carried by `p6-f05-04-lay-out-case-book.f1-case-table-shape.f1-label-order-on-page`: no page test pins a label before its own cell; ticked 2026-12-31: that card passed round 1 and merged the chain at `612e258`) — The reproduction, run again: the header-dependent table never reaches `layout` (the writer check refuses it), and a
  drug / dose / note table still prints as the parent's numbered lines, dose bold, with no overflow on `caseSample('en')` under
  real Typst (the parent's render-case tests pass unchanged).

**AC2 and AC4 as the round 1 ruling reads them** (owner-delegated 2026-12-31: recommended option; the criteria above are kept as
written): AC2's "two columns that both hold doses" is no longer refused by the writer check, and AC4's "the header-dependent table
never reaches `layout`" no longer holds. Such a table is the right shape, three columns, so it reaches layout, and layout prints its
non-usual column names before their cells, so the reader always sees which dose is which. The writer check refuses only a table
outside Treatment and a table of any other column count, naming the case and the part, and asks again. AC4's other half stands: a
usual drug / dose / note table prints as the parent's numbered lines, dose bold, no label, no overflow, under real Typst.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md`, `factory/standards/split-code-cards.md` §Starting a chain card | role; the chain's tip |
| `projects/ebook-generator/board/done/p6-f05-04-lay-out-case-book.md` | the parent's round-2 verdict and its round 1 fix record |
| `ebook-app/src/modules/writer/prompts/case.ts`, `ebook-app/src/modules/writer/checks.ts`, `ebook-app/test/writer-case.test.ts` | the prompt, the checks, their tests |
| `ebook-app/src/modules/layout/templates/case.ts` (the `table` case), `ebook-app/src/modules/render/adapters/typst/book.typ` (`numbered-line`) | how a case table prints |
| `projects/ebook-generator/design/book-themes/reference-case-book/style-spec.md` §Case page | row 4, the approved Treatment row |
| `projects/ebook-generator/architecture/book-schema.md` (case `table` block) | what the schema allows |

## Out of scope

- The parent card's other scope — it passed and is closed.
- The running head's width and the band's overflow attribution: their own follow-up cards (round 2 findings 2, 3).
- A schema change for case tables: the check is in the writer; a schema rule would be `p6-f05-12`'s.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (two kinds: Implementation card and Chain card) on 2026-12-31 (round 2), 0 items fixed. Round 1: 1 fixed (the prompt's table rule moved after the parts list, so the headings stay in order).
- **Round 1 fixes** (tests first at b8e09bc, fixes at 41d1cff; the card's own diff since 180cf5c: 10 files, all under `modules:`):
  - **High 1, structurally:** `src/modules/layout/templates/case.ts` `USUAL_NAMES`, `nameKey`, `shownName`: a Treatment line carries `labels` (`types.ts` `CaseBlock`) only when a cell's column is not the usual name for its place; `book.typ` `numbered-line` draws a label (style `casePartHeading`, 8.5 pt bold small caps, ink) a step before its cell. Names compare after trim, a trailing colon dropped, NFC (so `ख़`, U+0959, and `ख़` are one), white space runs as one, lower case. An empty name gets no label. The first column never does. Evidence: `test/layout-case.test.ts:361` (the reviewer's three tables, labels in the book's language, dose still `caseDose`), `:374` (no label on usual names, every spelling, and on every sample Treatment line, en and hi), `:391` (a usual name only in its own place; a 4th column labelled; colon; empty name).
  - **Real Typst, measured** (`test/render-case.test.ts:465`, Typst 0.15.1 9dfd3a08, fonts typst-verify plus Georgia, Kohinoor, Devanagari Sangam MN): `en Adult: Child:` rows of 2, 1, 2 lines, 5 in all, the Treatment row's room exactly, overflows 0; `hi बड़ों के लिए: बच्चों के लिए:` rows of 1, 1, 1 lines, overflows 0; `hi बड़ों की डोज़: बच्चों की डोज़:` rows of 1, 1, 1 lines, overflows 0. Labels found in each row's own lines, Hindi labels drawn in the Hindi face's text. A fourth English labelled row that wraps is reported as the case's overflow mark (same test), so `generation` rewrites it; a labelled row costs up to two lines in English. `:505`: a usual table draws no 8.5 pt text on its lines.
  - **The writer check** (`src/modules/writer/checks.ts` `caseTableProblem`) keeps only: a table outside Treatment is refused (message per heading set), a table of other than three columns is refused, every block of every part read. `DOSE_NAME` and `STARTS_WITH_DOSE` are gone. The prompt (`prompts/case.ts` `TABLE_RULE`) asks for the names "Dose" and "Note" in the book's language and says any other column's name is printed before its cells. The reproduction and Prednisolone are now kept in one call (`test/writer-case.test.ts:983`) and lay out labelled (`:1026`).
  - **High 2, mutants:** every remaining rule has a test that fails without it. 26 mutants against `writer-case` + `layout-case`, each killed (failures in brackets): shape call removed from `writeCase` (6); tables in any part (3); 2 columns allowed (1); 4 allowed (3); first block only (1, `:944`, the survivor of round 1); one message for both sets (1); case not named (5); prompt table rule dropped (1); What to do offered a table again (1); no labels (3); usual name in any place (1); no NFC (1); case-sensitive (3); no trim (2); colon kept (1); empty name labelled (1); Hindi dose names dropped (1); `मात्रा` (1); `डोज` (1); `dosage` (1); `notes` (1); `नोट` (1); Hindi note names (1); label not small (1); label without colon (3); first column labelled (4). And `book.typ` with the label not drawn: the real-Typst `:465` fails.
  - **Medium 3, folded** (coordinator exception to rule 6, 2026-12-31): moot with the note rule gone; `test/writer-case.test.ts:968`: `1200 mg max per day`, `4 g max per day` and `200 ml after each loose stool` notes accepted in one call.
  - **Low 4, folded: What to do stays a list, drawn as bullets** (not numbered steps). `test/helpers/case-book.ts` `asGeneral` now turns the sample's row-4 tables into lists, a row an item, as the writer writes a general book, so render-case's and layout-case's general books check What to do as a list; `test/layout-case.test.ts:401` pins it (no table, no numbered line in a general book). Numbered steps would need layout to number a list in one part of one set only; left as is, since the reader loses nothing (the finding's own grading).
- **The origin/master merges, not this card:** 180cf5c (5349072) and 94b2edb (05f550d), both clean, no force-push. pre-review diffs against the chain's tip `ff25f06`, so main's files read as this card's: its 12 FAIL (a) lines (orders, instrumentation, worker, pg helpers, `writer/case-plan.ts`, their tests) and the REVIEW tier line, full / xhigh, set by `orders/conditionals.known.ts`. This card's own files hold no money or deletion module; their own tier was not computed apart.
- **pre-review's FAIL (t) `test/pg-shared.test.ts`** (main's file, not touched): "High 1: a file whose runner was SIGKILLed ..." failed at a 1-minute load near 30 (a run directory of a reused pid); run alone at 06:58, load 17: 29 tests, 29 pass.
- **Real Typst, the case files whole:** `render-case`, `layout-case`, `render`, `layout` at 41d1cff, 157 tests, 157 pass, 0 skipped. pre-review itself ran without the Typst settings: with them, `generation.test.ts`'s real-engine fit matrix runs (80 whole books), which is not to be run on this machine.
- **Full suite (CI):** https://github.com/kindimelokids/ebook-app/actions/runs/52877212152 — Success on `94b2edb` (tsc, npm test, build).
- **Chain:** `chain.sh --check-base` exit 0 at 94b2edb; `chain.sh --may-merge` exit 0, so this card merges the chain after its PASS (rule 3). `npx tsc --noEmit` clean. Not on any `tests/PENDING` line.

<!-- pre-review.sh: begin. Written by pre-review.sh --write; fill every ? by hand -->
- pre-review p6-f05-04-lay-out-case-book.f1-case-table-shape at `94b2edb` (base `ff25f06`), 2026-12-31: FAIL, 13 problem(s). Review tier: full (effort xhigh): a module that holds money or deletion, always reviewed in full: src/modules/orders/conditionals.known.ts.
  The card's tests (`pre-review.sh --tests`): 25 file(s), 24 pass, 1 fail: `test/conditionals.test.ts` pass, `test/generation-one-attempt.test.ts` pass, `test/generation-rewrite.test.ts` pass, `test/generation.test.ts` pass, `test/instrumentation.test.ts` pass, `test/layout-case.test.ts` pass, `test/layout.test.ts` pass, `test/library-download-local.test.ts` pass, `test/orders-draft.test.ts` pass, `test/orders-form-complete.test.ts` pass, `test/orders-local-make.test.ts` pass, `test/orders-not-offered-yet.test.ts` pass, `test/orders-topic-refusal.test.ts` pass, `test/pg-shared.test.ts` fail, `test/render-case.test.ts` pass, `test/render.test.ts` pass, `test/start-up-database.test.ts` pass, `test/tsx-modules.test.ts` pass, `test/worker-concurrency.test.ts` pass, `test/worker-entry.test.ts` pass, `test/worker-render.test.ts` pass, `test/writer-case.test.ts` pass, `test/writer-how-to.test.ts` pass, `test/writer-picture.test.ts` pass, `test/writer.test.ts` pass.

  | AC | Evidence (file:line or command) | Met? |
  |---|---|---|
  | AC1 | `test/writer-case.test.ts:908` f1 AC1: the prompt asks for drug or measure, dose, short note, the names Dose and Note, says those two are not printed and any other name is, no 4-column offer (pass, b8e09bc) | yes |
  | AC2 | `test/writer-case.test.ts:934` 4- and 2-column tables refused naming the case and part, asked again; `:944` a table after other blocks checked; `:992` a table in any other part refused, both sets; `:1010` never three columns: not kept after 3 tries; `:954` drug / dose / note kept in one call, en, hi and every sample table; `:983` two doses under telling names kept for layout to label (round 1 ruling); `:968` M3 maxima kept (pass, b8e09bc) | yes |
  | AC3 | `test/writer-case.test.ts:924` general prompt: no table, What to do as a list (en, hi); `:992`; `:1003` Before / After refused, list kept; `test/layout-case.test.ts:401` a general book's What to do is bullets, no table (pass, b8e09bc) | yes |
  | AC4 | `test/writer-case.test.ts:1026` the reproduction lays out with `Adult dose:` / `Child dose:` labels, a usual table with none; `test/layout-case.test.ts:361`, `:374`, `:391`; real Typst `test/render-case.test.ts:465`, `:505` and the parent's render-case tests: 157/157 with layout, render, layout-case, 0 skipped, at 41d1cff (pass, b8e09bc) | yes |

  ```
  pre-review p6-f05-04-lay-out-case-book.f1-case-table-shape: origin/card/p6-f05-04-lay-out-case-book...HEAD in /Users/prashantkumar/projects/ebook/ebook-app-wt/knowledge-repo-p4-31/p6-f05-04-lay-out-case-book.f1-case-table-shape
  FAIL (a) src/instrumentation.ts is not under any of the card's modules (modules: src/modules/writer/prompts/case.ts src/modules/writer/checks.ts src/modules/writer/index.ts test/writer-case.test.ts src/modules/layout src/modules/render test/layout-case.test.ts test/render-case.test.ts test/helpers/case-book.ts)
  FAIL (a) src/modules/orders/conditionals.known.ts is not under any of the card's modules (modules: src/modules/writer/prompts/case.ts src/modules/writer/checks.ts src/modules/writer/index.ts test/writer-case.test.ts src/modules/layout src/modules/render test/layout-case.test.ts test/render-case.test.ts test/helpers/case-book.ts)
  FAIL (a) src/modules/orders/index.ts is not under any of the card's modules (modules: src/modules/writer/prompts/case.ts src/modules/writer/checks.ts src/modules/writer/index.ts test/writer-case.test.ts src/modules/layout src/modules/render test/layout-case.test.ts test/render-case.test.ts test/helpers/case-book.ts)
  FAIL (a) src/modules/orders/server.ts is not under any of the card's modules (modules: src/modules/writer/prompts/case.ts src/modules/writer/checks.ts src/modules/writer/index.ts test/writer-case.test.ts src/modules/layout src/modules/render test/layout-case.test.ts test/render-case.test.ts test/helpers/case-book.ts)
  FAIL (a) src/modules/writer/case-plan.ts is not under any of the card's modules (modules: src/modules/writer/prompts/case.ts src/modules/writer/checks.ts src/modules/writer/index.ts test/writer-case.test.ts src/modules/layout src/modules/render test/layout-case.test.ts test/render-case.test.ts test/helpers/case-book.ts)
  FAIL (a) src/worker/index.ts is not under any of the card's modules (modules: src/modules/writer/prompts/case.ts src/modules/writer/checks.ts src/modules/writer/index.ts test/writer-case.test.ts src/modules/layout src/modules/render test/layout-case.test.ts test/render-case.test.ts test/helpers/case-book.ts)
  FAIL (a) test/conditionals.test.ts is not under any of the card's modules (modules: src/modules/writer/prompts/case.ts src/modules/writer/checks.ts src/modules/writer/index.ts test/writer-case.test.ts src/modules/layout src/modules/render test/layout-case.test.ts test/render-case.test.ts test/helpers/case-book.ts)
  FAIL (a) test/helpers/conditionals.ts is not under any of the card's modules (modules: src/modules/writer/prompts/case.ts src/modules/writer/checks.ts src/modules/writer/index.ts test/writer-case.test.ts src/modules/layout src/modules/render test/layout-case.test.ts test/render-case.test.ts test/helpers/case-book.ts)
  FAIL (a) test/helpers/pg.ts is not under any of the card's modules (modules: src/modules/writer/prompts/case.ts src/modules/writer/checks.ts src/modules/writer/index.ts test/writer-case.test.ts src/modules/layout src/modules/render test/layout-case.test.ts test/render-case.test.ts test/helpers/case-book.ts)
  FAIL (a) test/pg-shared.test.ts is not under any of the card's modules (modules: src/modules/writer/prompts/case.ts src/modules/writer/checks.ts src/modules/writer/index.ts test/writer-case.test.ts src/modules/layout src/modules/render test/layout-case.test.ts test/render-case.test.ts test/helpers/case-book.ts)
  FAIL (a) test/worker-concurrency.test.ts is not under any of the card's modules (modules: src/modules/writer/prompts/case.ts src/modules/writer/checks.ts src/modules/writer/index.ts test/writer-case.test.ts src/modules/layout src/modules/render test/layout-case.test.ts test/render-case.test.ts test/helpers/case-book.ts)
  FAIL (a) test/worker-entry.test.ts is not under any of the card's modules (modules: src/modules/writer/prompts/case.ts src/modules/writer/checks.ts src/modules/writer/index.ts test/writer-case.test.ts src/modules/layout src/modules/render test/layout-case.test.ts test/render-case.test.ts test/helpers/case-book.ts)
  PASS (b) no relative new URL with import.meta.url under src/
  PASS (c) a test-only commit (a75aec5) precedes the first commit that touches src/ (87a0d16)
  PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
  PASS (e) the working tree is clean
  TESTS (t) 25 test file(s) are this card's: test/conditionals.test.ts test/generation-one-attempt.test.ts test/generation-rewrite.test.ts test/generation.test.ts test/instrumentation.test.ts test/layout-case.test.ts test/layout.test.ts test/library-download-local.test.ts test/orders-draft.test.ts test/orders-form-complete.test.ts test/orders-local-make.test.ts test/orders-not-offered-yet.test.ts test/orders-topic-refusal.test.ts test/pg-shared.test.ts test/render-case.test.ts test/render.test.ts test/start-up-database.test.ts test/tsx-modules.test.ts test/worker-concurrency.test.ts test/worker-entry.test.ts test/worker-render.test.ts test/writer-case.test.ts test/writer-how-to.test.ts test/writer-picture.test.ts test/writer.test.ts
  TESTS (t) skipped, under a directory tests/PENDING lists: tests/f03-generation/attempts.test.ts tests/f03-generation/deadlines.test.ts tests/f03-generation/events.test.ts tests/f03-generation/save.test.ts tests/f03-generation/startup.test.ts tests/f08-download/address.test.ts tests/f08-download/invariants.test.ts tests/f08-download/link.test.ts tests/f08-download/who.test.ts
  PASS (t) test/conditionals.test.ts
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
  FAIL (t) test/pg-shared.test.ts failed: run it alone with: node --import ./test/helpers/tsx-register.ts --test --test-concurrency=1 test/pg-shared.test.ts
  PASS (t) test/render-case.test.ts
  PASS (t) test/render.test.ts
  PASS (t) test/start-up-database.test.ts
  PASS (t) test/tsx-modules.test.ts
  PASS (t) test/worker-concurrency.test.ts
  PASS (t) test/worker-entry.test.ts
  PASS (t) test/worker-render.test.ts
  PASS (t) test/writer-case.test.ts
  PASS (t) test/writer-how-to.test.ts
  PASS (t) test/writer-picture.test.ts
  PASS (t) test/writer.test.ts
  REVIEW full (effort xhigh): a module that holds money or deletion, always reviewed in full: src/modules/orders/conditionals.known.ts
  FAIL pre-review p6-f05-04-lay-out-case-book.f1-case-table-shape: 13 problem(s)
  ```
<!-- pre-review.sh: end -->

## Review

- Reviewer agent: `reviewer-code`
- Round 1: FAIL (2 High, 1 Medium, 1 Low), 2026-12-31, reviewer-code:

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | src/modules/writer/checks.ts:222, :228-229 (used at :248) | AC2 says the check refuses a table with "two columns that both hold doses". It only does so in two cases: two column names say dose/dosage/खुराक/मात्रा, or the note starts with a digit and a listed unit. It misses realistic doses: number words ("half a tablet", "एक / आधी गोली"), "tab", "tsp", "sachet", "चम्मच", "syrup 5 ml", the Hindi spelling "एमजी", and dose columns named "डोज़". | I put each table into chapter 0 case 0 of `caseSample` and ran it through the writer's checks and real Typst 0.15.1. The writer's checks were `caseTableProblem` null and `languageProblem` null; `validate` passed; layout and Typst reported `overflows: []`. (1) Hindi, columns `दवा / बड़ों के लिए / बच्चों के लिए`, row `पैरासिटामोल / 500 एमजी हर 6 घंटे / 120 एमजी हर 6 घंटे`, prints "1. पैरासिटामोल **500 एमजी हर 6 घंटे** 120 एमजी हर 6 घंटे". (2) Hindi, columns `दवा / बड़ों की डोज़ / बच्चों की डोज़`, row `एक गोली… / आधी गोली…`, also gets through. (3) English, columns `Medicine / Adult / Child`, row `Paracetamol / 1 tablet every 6 hours / half a tablet every 6 hours`, prints "1. Paracetamol **1 tablet every 6 hours** half a tablet every 6 hours". In all three the reader cannot tell the adult dose from the child's, which is the round-2 finding in new words. |
| 2 | High | test/writer-case.test.ts:930-992 (the f1 tests) | Parts of the two-dose check that the card added have no test that fails without them. That covers the column-name rule and every Hindi form the Pre-flight lists: खुराक, मात्रा, Hindi units, "से" ranges. | Mutants, each run against writer-case.test.ts, 65 tests: deleting the whole `DOSE_NAME` clause leaves 0 failures. Raising the threshold from `> 1` to `> 2`: 0 failures. Removing every Hindi unit from `STARTS_WITH_DOSE`: 0. Removing the Hindi dose names: 0. Removing the `से` range: 0. The reproduction test still passes without the name rule, because its "120 mg…" note trips the unit rule. Columns `Medicine / Adult dose / Child dose` with a note "half a tablet…" are refused only by the name rule, and nothing pins that rule. |
| 3 | Medium | src/modules/writer/checks.ts:228-229 | Any note that starts with an amount is read as a second dose. This includes a daily maximum or an amount of fluid, which are legitimate notes. The refusal then tells the writer it put "doses in two columns". | `Ibuprofen / 200 mg every 8 hours / 1200 mg max per day`, `Paracetamol / 500 mg every 6 hours / 4 g max per day`, `ORS / 1 sachet in 1 litre of water / 200 ml after each loose stool`: each is refused. Each refusal spends one of the 3 calls. The misleading feedback invites the writer to drop the maximum-dose caution, or to fail all 3 calls. (The sample's "most 4 g in a day" passes, as the card says.) Follow-up card. |
| 4 | Low | src/modules/writer/prompts/case.ts:21 | The general set's What to do is now a list, so it prints as bullets. Layout handles that correctly, and AC3 allows it. But style-spec §Case page says the general set uses "the same seven rows; only the words change", and row 4 there is numbered lines. render-case's `asGeneral` tests still check What-to-do tables as numbered lines, and the writer can no longer produce them. | Ordered steps print as unnumbered bullets. The reader loses nothing in the content, so this is Low. |

Notes:
- Round 2's finding 1 is fixed for the reproduction itself (Adult dose / Child dose and Adults / Children with "1 mg/kg…" refused); the prompt states the drug / dose / note rule. The two Highs are about how complete the backstop check is.
- writer-case 65/65; writer + generation-rewrite + generation-one-attempt 299/299; tsc clean; tests first (10 of 11 fail at a481777).
- AC4 under real Typst: render-case + layout-case 32/32; layout, render and case helpers unchanged since ff25f06.
- Scope: own diff 180cf5c..8f3001c, 4 declared files; 180cf5c a clean merge.
- Mutants killed: shape call removed; 2 columns allowed; unit rule removed; tables in any part; dose regex unanchored; note read from cell 1; prompt table rule dropped. Survived: finding 2, plus first-block-only check (untested).
- chain.sh --check-base exit 0; --may-merge exit 0.
````

- Round 2: FAIL (1 High, 2 Low), 2026-12-31, reviewer-code:

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | test/render-case.test.ts:465-503 (the test for src/modules/render/adapters/typst/book.typ:582-595 `numbered-line`) | The only test of how Typst draws a label is named "draw each dose's column name **before** it". It only checks that each row's 8.5 pt text contains every label somewhere on the row's lines. It never checks that a label comes before its own cell, or which cell it belongs to. In the code that matters (book.typ is where a label is placed against a cell), the label could be on the wrong side or on the wrong cell and every test would still pass. This falls under "missing test for the behaviour the card added". It is also a test that does not assert what its name says, which reviewer-code.md lists as Critical by default. I graded it High because the current output is correct. Round 1's H2 was the same class of finding and was also High. | I ran mutants against real Typst 0.15.1 with the `f1 H1` tests. **T1** draws the label after its cell (`span(theme, c)` first, then the label). Result: 2 pass, 0 fail. The PDF of the reviewer's English table then reads "1. Paracetamol **1 tablet every 6 hours** ADULT: half a tablet every 6 hours CHILD:" (from the run positions: y 111.3, x 83.7 dose, 124.0 "ADULT:", 138.5 child dose). A reader takes the child's dose to be the adult's. **T2** changes `labels.at(k)` to `labels.at(2 - k)`, giving "CHILD: Paracetamol ADULT: **1 tablet…** half a tablet…", where the child dose has no label again. Result: 2 pass, 0 fail. This is round 2's original ambiguity coming back with every test green. The layout tests pin `labels[k]` only in the data handed to render, not on the page. |
| 2 | Low | test/render-case.test.ts:462-463; src/modules/layout/templates/case.ts:65-66 | Two comments still say a labelled line costs one line of the row ("the line still costs one line of the row"; "a table costs a line a row"). The card measured that a labelled English row can take 2 lines. | The next session plans Treatment's space from the comment. In fact the reviewer's English table takes 5 lines, not 3, and a 3-row table with "Adult dose / Child dose" labels needs 88.2 pt against a 75 pt box (see Notes). |
| 3 | Low | src/modules/layout/templates/case.ts:21 (`shownName`) | A name ending in other punctuation is labelled with doubled punctuation. Only a colon is stripped, and the Hindi visarga used as a colon is not. | `Dose.` prints "DOSE.:". `टिप्पणीः` (with the visarga) is labelled "टिप्पणीः:" when it should print bare, and the label also costs space. |

Notes:
- Q1, H1 class: gone for any header that carries meaning. Bare names are only the usual dose/note names in their own columns, empty names, and column 1 (owner ruling). A Dose/Note table holding an adult dose and an unmarked child dose is as ambiguous in the JSON as in print, and the prompt forbids it: a writer content error, not raised.
- Q2, normalisation: all correct and erring towards a label (case, white space, nukta spellings, Hindi colons, usual name in the wrong column labelled, non-usual names labelled). The white-space-run collapse is an equivalent mutant.
- Q3, fit (real Typst 0.15.1, Georgia/Kohinoor/Devanagari Sangam MN): realistic labelled tables fit; the 3-row "Adult dose / Child dose" en and hi tables need 88.2 pt in a 75.0 pt box and are reported as overflow, so rewritten. Nothing clipped without a report.
- Q4, design unchanged: compose output and PDF byte-identical between 180cf5c and 94b2edb for en, hi, en 8 rows and the general set.
- writer-case, layout-case, render-case, layout, render with real Typst: 223/223, 0 skipped; tsc clean.
- Scope: the card's own diff touches 10 files, all in modules; tests first at b8e09bc; the real-Typst test relaxation in 41d1cff is disclosed.
- Other mutants killed: label not drawn; labels on first line only; Hindi note name dropped; label without its colon; table allowed in What to do.
- chain.sh --check-base 0; --may-merge 0.
````

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-54179e75: created by split.sh from p6-f05-04-lay-out-case-book round 2 (depth 1).
- 2026-12-31 s-Prashants-MacBook-Pro-54179e75: filled in. owner-delegated 2026-12-31: recommended option — the approved design (style-spec §Case page row 4: drug, dose in bold, short note, no header) binds the writer. `modules:` adds the writer's `prompts/case.ts`, `checks.ts` and `test/writer-case.test.ts` (coordinator's instruction); `languages/catalogue/f05` dropped (no wording changes).
- 2026-12-31 s-Prashants-MacBook-Pro-54179e75: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-54179e75 (implementer): before any code, `modules:` widened by `ebook-app/src/modules/writer/index.ts` (claim-protocol §Exit codes, row 0: widen before work starts). The case checks run in `writeCase`'s verdict there (index.ts:272-279, the photo, title and language checks); AC2's "asked again as its other case checks are" needs one call added to it. No card in `in-progress/` or `review/` declares it (checked); the todo cards that do are held until this one closes.
- 2026-12-31 s-Prashants-MacBook-Pro-54179e75: pre-review at `8f3001c`: FAIL, 11 problem(s); the card's tests 23 pass, 1 fail; review tier full (effort xhigh).
- 2026-12-31 s-Prashants-MacBook-Pro-54179e75 (implementer): branch `card/p6-f05-04-lay-out-case-book.f1-case-table-shape` made at the tip `origin/card/p6-f05-04-lay-out-case-book` (ff25f06), origin/master 5349072 merged in (180cf5c, no conflicts), tests first (a481777: 10 of the 11 new tests fail), fix 8f3001c. CI Success on 8f3001c: https://github.com/kindimelokids/ebook-app/actions/runs/52867981118. Pre-flight filled: the pre-review FAILs are the master merge's files and a load-timed pg-shared test (passes alone). Chain: check-base 0, may-merge 0, so this card merges the chain on PASS. Released to review.
- 2026-12-31 s-Prashants-MacBook-Pro-54179e75: released to review/ (round 1). CI Success 8f3001c; chain merges on PASS
- 2026-12-31 s-Prashants-MacBook-Pro-54179e75: released to in-progress/. round 1 FAIL: fixing H1, H2; M3, L4 folded
- 2026-12-31 s-Prashants-MacBook-Pro-54179e75: pre-review at `94b2edb`: FAIL, 13 problem(s); the card's tests 24 pass, 1 fail; review tier full (effort xhigh).
- 2026-12-31 s-Prashants-MacBook-Pro-54179e75 (implementer): round 1 fixes. Verdict pasted under Round 1. Round 1 ruling recorded (layout labels; owner-delegated 2026-12-31: recommended option). Tests first b8e09bc, fixes 41d1cff, origin/master 05f550d merged at 94b2edb; CI Success https://github.com/kindimelokids/ebook-app/actions/runs/52877212152. 26 + 1 mutants killed. M3 and L4 folded (coordinator exception, 2026-12-31). Released to review for round 2.
- 2026-12-31 s-Prashants-MacBook-Pro-54179e75: released to review/ (round 2). round 1 fixes

## Review — round 2 outcome: SPLIT

VERDICT: FAIL (round 2). The surviving finding(s) were moved to their own
cards with fresh review loops. This card's remaining scope passed and is
closed — it is **not** parked.

| Surviving finding | Fix card |
|---|---|
| label-order-on-page | `p6-f05-04-lay-out-case-book.f1-case-table-shape.f1-label-order-on-page` |

See standards/review-loop.md#the-split.
- 2026-12-31 s-Prashants-MacBook-Pro-54179e75: round 2 FAIL; split into 1 fix card(s). Remaining scope closed, not parked.
- 2026-12-31 s-Prashants-MacBook-Pro-54179e75: round 2 FAIL on 1 High (the page test does not pin a label before its own cell), split into `p6-f05-04-lay-out-case-book.f1-case-table-shape.f1-label-order-on-page` (depth 2) with Lows 2 and 3 (coordinator exception to rule 6, 2026-12-31). AC4 unticked, carried by it. Closes unmerged: `chain.sh --may-merge` exits 2 with the fix card open (rule 1); branch `card/p6-f05-04-lay-out-case-book.f1-case-table-shape` at 94b2edb is on origin. Held scope: HANDOFF Known gaps chain line added; the dependents re-pointed to the fix card (p6-f03-15, p6-f05-01.m2, p6-f05-04.m1-m4, p6-f05-06); this session claims the fix card next.
- 2026-12-31 s-Prashants-MacBook-Pro-54179e75: released to done/. round 2 split into 1 fix card(s)
- 2026-12-31 s-Prashants-MacBook-Pro-54179e75: chain merged to app master at `612e258` (rule 3, by the fix card); AC4 ticked.
