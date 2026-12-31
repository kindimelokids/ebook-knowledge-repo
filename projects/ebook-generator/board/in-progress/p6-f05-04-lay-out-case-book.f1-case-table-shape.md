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

- [ ] AC1 — The case writer prompt (`prompts/case.ts`) asks for a Treatment table of exactly three columns, drug (or measure),
  dose, short note, in that order, one row a medicine or measure, and says the column names are not printed, so no cell may depend
  on its column's name (no "adult dose" / "child dose" or "before" / "after" columns). Its "a table of at most 4 columns" offer is
  gone. A test on the prompt text fails on the prompt as it is.
- [ ] AC2 — A writer check (`checks.ts`) refuses a case whose table is any other shape: not three columns (e.g. the
  reproduction's, or 4 columns), or two columns that both hold doses, or a table outside the parts this card allows it in. The
  refusal names the case and the part, and the writer is asked again with it as feedback, as its other case checks are. Tests:
  the reproduction's table and a 4-column table are each refused and re-asked; a drug / dose / note table passes; each fails on
  the code as it is.
- [ ] AC3 — The class: every other case part that asked for "a table" (the general set's What to do, "a table fits here", and any
  other the prompt names) either takes the same three-column rule with its own column meanings that print without a header, or
  asks for numbered lines or a list instead; the card states which, for each part, and a test pins it.
- [ ] AC4 — The reproduction, run again: the header-dependent table never reaches `layout` (the writer check refuses it), and a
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

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist (two kinds: name both) on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending — **not** a reviewer who graded either round of `p6-f05-04-lay-out-case-book`
- Round 2: pending — fresh

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-54179e75: created by split.sh from p6-f05-04-lay-out-case-book round 2 (depth 1).
- 2026-12-31 s-Prashants-MacBook-Pro-54179e75: filled in. owner-delegated 2026-12-31: recommended option — the approved design (style-spec §Case page row 4: drug, dose in bold, short note, no header) binds the writer. `modules:` adds the writer's `prompts/case.ts`, `checks.ts` and `test/writer-case.test.ts` (coordinator's instruction); `languages/catalogue/f05` dropped (no wording changes).
- 2026-12-31 s-Prashants-MacBook-Pro-54179e75: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-54179e75 (implementer): before any code, `modules:` widened by `ebook-app/src/modules/writer/index.ts` (claim-protocol §Exit codes, row 0: widen before work starts). The case checks run in `writeCase`'s verdict there (index.ts:272-279, the photo, title and language checks); AC2's "asked again as its other case checks are" needs one call added to it. No card in `in-progress/` or `review/` declares it (checked); the todo cards that do are held until this one closes.
