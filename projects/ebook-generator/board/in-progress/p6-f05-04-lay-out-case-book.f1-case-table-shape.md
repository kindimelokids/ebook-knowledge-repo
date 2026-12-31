---
id: p6-f05-04-lay-out-case-book.f1-case-table-shape
title: "Case tables: the writer writes a Treatment table as drug / dose / note only, so no column name is lost when it prints as numbered lines"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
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
review_round: 1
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
- [x] AC4 — The reproduction, run again: the header-dependent table never reaches `layout` (the writer check refuses it), and a
  drug / dose / note table still prints as the parent's numbered lines, dose bold, with no overflow on `caseSample('en')` under
  real Typst (the parent's render-case tests pass unchanged).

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

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (two kinds: Implementation card and Chain card) on 2026-12-31, 1 item fixed (the case prompt's table rule first stood before the parts list and moved the Treatment heading ahead of Complaints, which broke the heading-order assertion of `writer-case.test.ts` AC1; it now follows the list).
- **Ruling applied** (owner-delegated 2026-12-31: recommended option, as recorded above): drug / dose / note binds the writer; layout and render are untouched (`git diff ff25f06 HEAD -- src/modules/layout src/modules/render test/layout-case.test.ts test/render-case.test.ts test/helpers/case-book.ts` is empty).
- **AC3, per part:** Treatment (medical set) is the only part that may hold a table, with the three-column rule. Every other part of both sets takes no table: the general set's What to do now asks for a "list" of steps, one step an item, in order (its "a table fits here" is gone), since a table there would print the same headerless numbered lines with its second cell bold as a dose. The prompt's general "or a table of at most 4 columns" offer is gone from both sets. `caseTableProblem` refuses a table in any part but Treatment (both sets).
- **Two doses, as the check reads it:** two column names that say "dose" (`dose`, `doses`, `dosage`, `खुराक` with or without nukta, `मात्रा`), or a row whose third cell *starts* with an amount and a dose unit (`120 mg ...`, `1 mg/kg ...`, `1 से 2 कश`). A note that names an amount later passes: the schema sample's own "fever and pain; most 4 g in a day" (a test runs every Treatment table of the schema's sample through the check, all pass in one call). A first cell with a strength ("Paracetamol 500 mg") is not read.
- **The card's own diff** is `180cf5c..8f3001c`: 4 files, `src/modules/writer/{checks,index,prompts/case}.ts` and `test/writer-case.test.ts`, +196 −5. `writer/index.ts` was added to `modules:` before work started (handoff log).
- **pre-review's 10 FAIL (a) lines are the origin/master merge, not this card** (split-code-cards: a FAIL caused only by the chain's base is noted, not fixed): the chain was brought up to date with `git merge origin/master` (5349072, commit 180cf5c, no conflicts, no force-push), and pre-review diffs against the chain's tip `ff25f06`, so main's own files since then (orders, instrumentation, pg helpers, `writer/case-plan.ts`, their tests) read as this card's. The same merge sets the REVIEW tier line to full/xhigh (`orders/conditionals.known.ts`); the card's own four files alone would not.
- **pre-review's FAIL (t) `test/pg-shared.test.ts`** (one test, "High 1: a file whose runner was SIGKILLed ... joins no cluster", timed out at 40 s waiting for an orphaned test to answer) ran at a 1-minute load over 20; run again alone at 06:20 with load 12: 29 tests, 29 pass, 0 fail. The file is main's (pg-shared), not touched by this card.
- **Real Typst (AC4):** `test/render-case.test.ts` and `test/layout-case.test.ts` at `8f3001c` with `RENDER_TYPST_PATH` = the scratch Typst 0.15.1 (9dfd3a08) and `RENDER_FONT_DIR` = typst-verify/fonts plus links to the system Georgia, Kohinoor and Devanagari Sangam MN: 32 tests, 32 pass, 0 skipped. Both files unchanged from the parent (`ff25f06`). `pre-review --write` itself was run without the Typst settings (its real-engine tests skip there): with them, `generation.test.ts`'s real-engine fit matrix (80 whole-book renders) is a load generator on the shared machine and was stopped.
- **Full suite (CI):** https://github.com/kindimelokids/ebook-app/actions/runs/52867981118 — Success on `8f3001c` (tsc, npm test, build).
- **Chain:** `chain.sh --check-base` exit 0 (`ok: HEAD holds every closed card of chain 'p6-f05-04-lay-out-case-book'`); `chain.sh --may-merge` exit 0 (`ok: no other card of chain 'p6-f05-04-lay-out-case-book' is open`), so this card merges the chain after its PASS (rule 3). `npx tsc --noEmit` clean. Not on any `tests/PENDING` line.

<!-- pre-review.sh: begin. Written by pre-review.sh --write; fill every ? by hand -->
- pre-review p6-f05-04-lay-out-case-book.f1-case-table-shape at `8f3001c` (base `ff25f06`), 2026-12-31: FAIL, 11 problem(s). Review tier: full (effort xhigh): a module that holds money or deletion, always reviewed in full: src/modules/orders/conditionals.known.ts.
  The card's tests (`pre-review.sh --tests`): 24 file(s), 23 pass, 1 fail: `test/conditionals.test.ts` pass, `test/generation-one-attempt.test.ts` pass, `test/generation-rewrite.test.ts` pass, `test/generation.test.ts` pass, `test/instrumentation.test.ts` pass, `test/layout-case.test.ts` pass, `test/layout.test.ts` pass, `test/library-download-local.test.ts` pass, `test/orders-draft.test.ts` pass, `test/orders-form-complete.test.ts` pass, `test/orders-local-make.test.ts` pass, `test/orders-not-offered-yet.test.ts` pass, `test/orders-topic-refusal.test.ts` pass, `test/pg-shared.test.ts` fail, `test/render-case.test.ts` pass, `test/render.test.ts` pass, `test/start-up-database.test.ts` pass, `test/tsx-modules.test.ts` pass, `test/worker-entry.test.ts` pass, `test/worker-render.test.ts` pass, `test/writer-case.test.ts` pass, `test/writer-how-to.test.ts` pass, `test/writer-picture.test.ts` pass, `test/writer.test.ts` pass.

  | AC | Evidence (file:line or command) | Met? |
  |---|---|---|
  | AC1 | `test/writer-case.test.ts:904` f1 AC1: the medical case prompt asks for a Treatment table of exactly drug or measure, dose, short note, says no column name is printed, and offers no 4-column table (pass, a481777; failed first at a481777) | yes |
  | AC2 | `test/writer-case.test.ts:930` reproduction's table refused naming the case and part, asked again; `:938` Prednisolone second dose under non-dose column names refused; `:944` 4-column (and 2-column) table refused naming its count; `:968` (medical and general) a table in any other part refused; `:986` never-right answer not kept after 3 tries; `:953` drug / dose / note passes in one call, English, Hindi and every sample table (pass, a481777; all but `:953` failed first at a481777) | yes |
  | AC3 | `test/writer-case.test.ts:920` the general prompt offers no table and asks What to do as a list (en, hi); `:968` a table in any part but Treatment is refused, both sets; `:979` What to do as a Before / After table refused, as a list kept (pass, a481777; each failed first at a481777) | yes |
  | AC4 | `test/writer-case.test.ts:992` the reproduction never reaches layout; the table asked for again lays out as numbered lines, dose `caseDose`, no header (pass, a481777); `test/render-case.test.ts` unchanged, real Typst 0.15.1: 32/32 with layout-case, 0 skipped, at 8f3001c | yes |

  ```
  pre-review p6-f05-04-lay-out-case-book.f1-case-table-shape: origin/card/p6-f05-04-lay-out-case-book...HEAD in /Users/prashantkumar/projects/ebook/ebook-app-wt/knowledge-repo-p4-31/p6-f05-04-lay-out-case-book.f1-case-table-shape
  FAIL (a) src/instrumentation.ts is not under any of the card's modules (modules: src/modules/writer/prompts/case.ts src/modules/writer/checks.ts src/modules/writer/index.ts test/writer-case.test.ts src/modules/layout src/modules/render test/layout-case.test.ts test/render-case.test.ts test/helpers/case-book.ts)
  FAIL (a) src/modules/orders/conditionals.known.ts is not under any of the card's modules (modules: src/modules/writer/prompts/case.ts src/modules/writer/checks.ts src/modules/writer/index.ts test/writer-case.test.ts src/modules/layout src/modules/render test/layout-case.test.ts test/render-case.test.ts test/helpers/case-book.ts)
  FAIL (a) src/modules/orders/index.ts is not under any of the card's modules (modules: src/modules/writer/prompts/case.ts src/modules/writer/checks.ts src/modules/writer/index.ts test/writer-case.test.ts src/modules/layout src/modules/render test/layout-case.test.ts test/render-case.test.ts test/helpers/case-book.ts)
  FAIL (a) src/modules/orders/server.ts is not under any of the card's modules (modules: src/modules/writer/prompts/case.ts src/modules/writer/checks.ts src/modules/writer/index.ts test/writer-case.test.ts src/modules/layout src/modules/render test/layout-case.test.ts test/render-case.test.ts test/helpers/case-book.ts)
  FAIL (a) src/modules/writer/case-plan.ts is not under any of the card's modules (modules: src/modules/writer/prompts/case.ts src/modules/writer/checks.ts src/modules/writer/index.ts test/writer-case.test.ts src/modules/layout src/modules/render test/layout-case.test.ts test/render-case.test.ts test/helpers/case-book.ts)
  FAIL (a) test/conditionals.test.ts is not under any of the card's modules (modules: src/modules/writer/prompts/case.ts src/modules/writer/checks.ts src/modules/writer/index.ts test/writer-case.test.ts src/modules/layout src/modules/render test/layout-case.test.ts test/render-case.test.ts test/helpers/case-book.ts)
  FAIL (a) test/helpers/conditionals.ts is not under any of the card's modules (modules: src/modules/writer/prompts/case.ts src/modules/writer/checks.ts src/modules/writer/index.ts test/writer-case.test.ts src/modules/layout src/modules/render test/layout-case.test.ts test/render-case.test.ts test/helpers/case-book.ts)
  FAIL (a) test/helpers/pg.ts is not under any of the card's modules (modules: src/modules/writer/prompts/case.ts src/modules/writer/checks.ts src/modules/writer/index.ts test/writer-case.test.ts src/modules/layout src/modules/render test/layout-case.test.ts test/render-case.test.ts test/helpers/case-book.ts)
  FAIL (a) test/pg-shared.test.ts is not under any of the card's modules (modules: src/modules/writer/prompts/case.ts src/modules/writer/checks.ts src/modules/writer/index.ts test/writer-case.test.ts src/modules/layout src/modules/render test/layout-case.test.ts test/render-case.test.ts test/helpers/case-book.ts)
  FAIL (a) test/worker-entry.test.ts is not under any of the card's modules (modules: src/modules/writer/prompts/case.ts src/modules/writer/checks.ts src/modules/writer/index.ts test/writer-case.test.ts src/modules/layout src/modules/render test/layout-case.test.ts test/render-case.test.ts test/helpers/case-book.ts)
  PASS (b) no relative new URL with import.meta.url under src/
  PASS (c) a test-only commit (a75aec5) precedes the first commit that touches src/ (87a0d16)
  PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
  PASS (e) the working tree is clean
  TESTS (t) 24 test file(s) are this card's: test/conditionals.test.ts test/generation-one-attempt.test.ts test/generation-rewrite.test.ts test/generation.test.ts test/instrumentation.test.ts test/layout-case.test.ts test/layout.test.ts test/library-download-local.test.ts test/orders-draft.test.ts test/orders-form-complete.test.ts test/orders-local-make.test.ts test/orders-not-offered-yet.test.ts test/orders-topic-refusal.test.ts test/pg-shared.test.ts test/render-case.test.ts test/render.test.ts test/start-up-database.test.ts test/tsx-modules.test.ts test/worker-entry.test.ts test/worker-render.test.ts test/writer-case.test.ts test/writer-how-to.test.ts test/writer-picture.test.ts test/writer.test.ts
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
  PASS (t) test/worker-entry.test.ts
  PASS (t) test/worker-render.test.ts
  PASS (t) test/writer-case.test.ts
  PASS (t) test/writer-how-to.test.ts
  PASS (t) test/writer-picture.test.ts
  PASS (t) test/writer.test.ts
  REVIEW full (effort xhigh): a module that holds money or deletion, always reviewed in full: src/modules/orders/conditionals.known.ts
  FAIL pre-review p6-f05-04-lay-out-case-book.f1-case-table-shape: 11 problem(s)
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

- Round 2: pending — fresh

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-54179e75: created by split.sh from p6-f05-04-lay-out-case-book round 2 (depth 1).
- 2026-12-31 s-Prashants-MacBook-Pro-54179e75: filled in. owner-delegated 2026-12-31: recommended option — the approved design (style-spec §Case page row 4: drug, dose in bold, short note, no header) binds the writer. `modules:` adds the writer's `prompts/case.ts`, `checks.ts` and `test/writer-case.test.ts` (coordinator's instruction); `languages/catalogue/f05` dropped (no wording changes).
- 2026-12-31 s-Prashants-MacBook-Pro-54179e75: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-54179e75 (implementer): before any code, `modules:` widened by `ebook-app/src/modules/writer/index.ts` (claim-protocol §Exit codes, row 0: widen before work starts). The case checks run in `writeCase`'s verdict there (index.ts:272-279, the photo, title and language checks); AC2's "asked again as its other case checks are" needs one call added to it. No card in `in-progress/` or `review/` declares it (checked); the todo cards that do are held until this one closes.
- 2026-12-31 s-Prashants-MacBook-Pro-54179e75: pre-review at `8f3001c`: FAIL, 11 problem(s); the card's tests 23 pass, 1 fail; review tier full (effort xhigh).
- 2026-12-31 s-Prashants-MacBook-Pro-54179e75 (implementer): branch `card/p6-f05-04-lay-out-case-book.f1-case-table-shape` made at the tip `origin/card/p6-f05-04-lay-out-case-book` (ff25f06), origin/master 5349072 merged in (180cf5c, no conflicts), tests first (a481777: 10 of the 11 new tests fail), fix 8f3001c. CI Success on 8f3001c: https://github.com/kindimelokids/ebook-app/actions/runs/52867981118. Pre-flight filled: the pre-review FAILs are the master merge's files and a load-timed pg-shared test (passes alone). Chain: check-base 0, may-merge 0, so this card merges the chain on PASS. Released to review.
- 2026-12-31 s-Prashants-MacBook-Pro-54179e75: released to review/ (round 1). CI Success 8f3001c; chain merges on PASS
- 2026-12-31 s-Prashants-MacBook-Pro-54179e75: released to in-progress/. round 1 FAIL: fixing H1, H2; M3, L4 folded
