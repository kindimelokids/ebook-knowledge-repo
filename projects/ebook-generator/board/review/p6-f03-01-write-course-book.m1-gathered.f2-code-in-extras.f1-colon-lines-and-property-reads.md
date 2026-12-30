---
id: p6-f03-01-write-course-book.m1-gathered.f2-code-in-extras.f1-colon-lines-and-property-reads
title: "Python lines with their colon and JS property reads and comparisons in Hindi extras still count as English"
phase: 6
agent: implementer
reviewer: reviewer-code
milestone: D
status: review
modules: [ebook-app/src/modules/writer, ebook-app/test/writer.test.ts]
depends_on: []
repo: ebook-app
severity: High
parent: p6-f03-01-write-course-book.m1-gathered.f2-code-in-extras
depth: 2
source: review of p6-f03-01-write-course-book.m1-gathered.f2-code-in-extras round 2, 2026-12-30
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-865e0122
claimed_at: 2026-12-30T18:44:53+0530
branch: card/p6-f03-01-write-course-book.m1-gathered.f2-code-in-extras.f1-colon-lines-and-property-reads
review_round: 1
review_lines: 1
---

# p6-f03-01-write-course-book.m1-gathered.f2-code-in-extras.f1-colon-lines-and-property-reads — fix surviving finding: colon-lines-and-property-reads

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

From `p6-f03-01-write-course-book.m1-gathered.f2-code-in-extras`'s round-2 verdict, unedited:

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | src/modules/writer/program-code.ts:62-63 (only `;` is stripped before the name and statement checks), :31-34 (`STATEMENT`), :46 and :52 (the only marks left: a call, an assignment, `{ }`) | **Round 1 High 3, partly still open.** A whole text counts as code only if it is a bare name or one of a few Python statements (`import`, `from … import`, `return`, `del`, `raise`, `yield`). Three kinds of correct code still count as English: (a) a bare keyword written with the colon Python requires: `else:`, `try:`, `finally:`, `elif:`; (b) block headers: `if x > 5:`, `while True:`, `except ValueError:`, `for item in items:`; (c) JS property reads and comparisons: `arr.length`, `Math.PI`, `a === b`, `x == 5`. These are not "a few letters", as the author's recorded limit says. They are the whole extra, so the limit does not cover them. Round 1's head e6f7637 accepted the worksheet and the JS set below; this round's narrowing for High 2 dropped them again. | Three realistic extras are refused at 9cac5f9. Each one needs only a Hindi book (`script: Deva`) and a call to `languageProblem` on that group. **(1) Python MCQs:** Hindi questions such as "शर्त गलत हो तो कौन सा भाग चलता है?", with options `else:`/`elif:`/`if:`/`try:`, `while True:`/`while False:`/…, `except ValueError:`/…, `for item in items:`/…, and `if x > 5:`/…. Result: "extras.mcqs is not in Hindi" (72 Devanagari letters against 177 English). **(2) Python worksheet** in the shape of the author's own `pythonWorksheet`: title "पायथन अभ्यास", instructions "हर कोड का आउटपुट लिखें।", and multi-line items `x = 7\nif x > 5:\n    print("बड़ा")\nelse:\n    print("छोटा")`, `n = 0\nwhile n < 3:\n    n += 1\nprint(n)`, a `for`/`if`/`continue` loop, `try:\n    x = int("abc")\nexcept ValueError:\n    print("गलत संख्या")`, and a कोड/आउटपुट table. Refused, 37 to 52 (accepted at e6f7637). **(3) JS MCQs** with options `arr.length`/`arr.size`/…, `Math.PI`/…, `a === b`/…, `a && b`/…. Refused, 45 to 73 (accepted at e6f7637). In each case the re-ask asks for code in Devanagari, which cannot be written. Each refusal is a paid call, and 3 refusals end the chapter in `WriterError invalid-answer`. That is the card's own finding, and it breaks AC1: "Correct Hindi Python and JS worksheets and MCQs must pass". |

## Reproduction

Build the reviewer's three extras as tests in `test/writer.test.ts` (a Hindi chapter whose `extras.mcqs` or `extras.worksheet` is the extra) and run, from the app worktree:

```sh
node --import ./test/helpers/tsx-register.ts --test test/writer.test.ts
```

Observed 2026-12-30 at 9cac5f9 (the review): (1) the Python MCQs of `else:`, `while True:`, `except ValueError:`, `for item in items:`, `if x > 5:` options are refused, 72 Devanagari letters to 177 English; (2) the Python worksheet of multi-line `if`/`else`, `while`, `for`/`continue` and `try`/`except` items is refused, 37 to 52; (3) the JS MCQs of `arr.length`, `Math.PI`, `a === b`, `a && b` options are refused, 45 to 73. Each says "the extras.mcqs (or worksheet) is not in Hindi".

## Acceptance criteria

- [x] AC1 — Given the reviewer's three extras, when the writer judges each chapter, then each is accepted in 1 call. Direction (coordinator, owner-delegated 2026-12-30: recommended option): in `extras.worksheet` and `extras.mcqs` only, count as code a Python line ending in `:` whose first word is a keyword (`if`, `elif`, `else`, `for`, `while`, `try`, `except`, `finally`, `with`, `def`, `class`); a dotted name with no spaces (`arr.length`, `Math.PI`); a comparison or logical expression between names or literals (`a === b`, `x == 5`, `a && b`). Each piece is dropped only as the code token, never the English around it.
  Evidence: tests `AC1: Hindi Python MCQs whose options are lines with their colon…`, `AC1: a Hindi Python worksheet of if/else, while, for/continue and try/except lines…` and `AC1: Hindi JavaScript MCQs whose options are property reads and comparisons…` are the review's three extras; all three fail at 9cac5f9 (commit `0df78c4`, 3 of 103 fail, each "…is not in Hindi") and pass at `d2add99`. The worksheet goes in one line per item: the book schema refuses a text with a line break before the language check runs. The review's multi-line worksheet, given straight to `languageProblem`, is accepted too (checked by hand: the code goes line by line). Fix in `program-code.ts` (`HEADER`, `DOTTED_NAME`, `COMPARISON`, line by line), commit `d2add99`.
- [x] AC2 — The class: every English probe of the parent's round 1 and round 2 is still refused (the existing tests stay and pass), and every other group (titles, headings, running text) is judged as at 1fc032b.
  Evidence: every test of the parent's rounds 1 and 2 still passes, untouched (the 17 round 1 English texts, English in literals, English laid out as code); a new test refuses English around each new token (`if you are not sure, write it in the box:`, `The arr.length value is…`, `When a === b is true…`, and three more). `checks.ts` is not changed by this card: every group but `extras.worksheet` and `extras.mcqs` is judged as at 1fc032b. I do not have the review's 35 round 2 English probes word for word; they are listed only by kind (`()`, `=`, `;`, `{}`, dots, `%`, `/`, `**`, `+=`, `==`, keywords, `console.log()`). Of these kinds, only dots and `==` became new tokens, and a token is dropped alone, so the English words of such a text are still counted.
- [x] AC3 — Each new test fails without the fix (checked by reverting the code).
  Evidence: the three review tests fail at `0df78c4`. Mutants applied and reverted one at a time: no header rule (2 fail); a header never prose (1, the English-around-tokens test); header keywords counted toward prose (1, the for/while header MCQs); no dotted names (1); no comparisons (1); a comparison dropping its literals (1, Hindi in a comparison literal); dotted names matched inside literals (1, the file-name test). One mutant survives: judging a text whole instead of line by line. It cannot be seen through the writer, because the schema refuses a line break first; it is kept for a text given straight to `languageProblem`, the review's own call. A `!a` rule was written and then removed: one letter, not in the direction, and no test could see it.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `ebook-app/src/modules/writer/program-code.ts` | the defect |
| `ebook-app/test/writer.test.ts` | the tests to extend |
| `projects/ebook-generator/board/done/p6-f03-01-write-course-book.m1-gathered.f2-code-in-extras.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.
- `p6-f03-01-write-course-book.m1-gathered.f2-code-in-extras.m1-gathered` (round 1 Medium 4, Low 5: English in string literals and comments, a lone True/False).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (code and tests) on 2026-12-30, 2 items fixed (a dotted name inside a string literal was dropped: guarded; an untested `!a` rule removed).
- Branch `card/p6-f03-01-write-course-book.m1-gathered.f2-code-in-extras.f1-colon-lines-and-property-reads`, head `d2add99`, cut from `chain.sh --tip` = `origin/card/p6-f03-01-write-course-book.m1-gathered.f2-code-in-extras` (`9cac5f9`, `--no-track`); pushed. Commits: tests `0df78c4` (failing), `146c320`; code `d2add99`.
- `npx tsc --noEmit` exit 0; `test/writer.test.ts` 108/108. Full suite locally (the chain branch has no CI), `--test-concurrency=1`, AI keys empty: `npm test` 460 tests, 460 pass, 0 fail, 0 skipped. `chain.sh --check-base` exit 0 (`ok: HEAD holds every closed card of chain 'p6-f03-01-write-course-book.m1-gathered'`).
- `pre-review.sh` final output:
  ```
  PASS (a) every changed file is under a declared module
  PASS (b) no relative new URL with import.meta.url under src/
  PASS (c) a test-only commit precedes the first commit that touches src/
  PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
  PASS (e) the working tree is clean
  OK pre-review p6-f03-01-write-course-book.m1-gathered.f2-code-in-extras.f1-colon-lines-and-property-reads: all checks passed
  ```

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`.
- Round 1: pending — **not** a reviewer who graded either round of `p6-f03-01-write-course-book.m1-gathered.f2-code-in-extras`
- Round 2: pending — fresh

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-865e0122: created by split.sh from p6-f03-01-write-course-book.m1-gathered.f2-code-in-extras round 2 (depth 2).
- 2026-12-30 s-Prashants-MacBook-Pro-865e0122: filled in. Finding verbatim; AC from the coordinator's direction (owner-delegated 2026-12-30: recommended option). Depth 2: a round-2 failure here is accepted and recorded (`split.sh --accept`), not split. Start from `factory/scripts/chain.sh --tip` (`split-code-cards.md` §Starting a chain card); never merge it by hand. split.sh copied the reviewer as `high`; corrected to `reviewer-code`.
- 2026-12-30 s-Prashants-MacBook-Pro-865e0122: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-865e0122: claimed; branch at the chain tip (9cac5f9). Finding confirmed: the review's three extras are refused there. Fixed on the coordinator's direction (owner-delegated 2026-12-30: recommended option), in `extras.worksheet` and `extras.mcqs` only. Known limits for the reviewer: a header's own words are dropped with it when they are short (`for example:` drops two words); `x = a == b` and slices in a header (`if x[1:2]:`) are not handled; English inside string literals and comments is still counted (round 1 Medium 4, card `.f2-code-in-extras.m1-gathered`). node_modules cloned from p4-21's worktree (its lock adds `sharp`). Released to review/; not merged: the chain merges when this card, its last open card, passes (`chain.sh --may-merge` at closure).
- 2026-12-30 s-Prashants-MacBook-Pro-865e0122: released to review/ (round 1). review's three extras accepted; 460 tests green locally; check-base ok
