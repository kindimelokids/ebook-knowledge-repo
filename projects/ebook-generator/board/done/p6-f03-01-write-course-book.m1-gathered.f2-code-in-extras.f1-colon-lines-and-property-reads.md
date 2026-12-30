---
id: p6-f03-01-write-course-book.m1-gathered.f2-code-in-extras.f1-colon-lines-and-property-reads
title: "Python lines with their colon and JS property reads and comparisons in Hindi extras still count as English"
phase: 6
agent: implementer
reviewer: reviewer-code
milestone: D
status: done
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
review_round: 2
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
- [ ] AC2 (open: round 2 High 1, `risk-006-operator-pseudocode-heads`) — The class: every English probe of the parent's round 1 and round 2 is still refused (the existing tests stay and pass), and every other group (titles, headings, running text) is judged as at 1fc032b.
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

- Round 2 pre-flight (2026-12-30): round 1 High 1 fixed and Low 2 folded (coordinator exception to rule 6), on the coordinator's direction (owner-delegated 2026-12-30: recommended option). Branch head `9c37d57`, pushed. Commits: tests `f07a052` (4 of 113 fail at d2add99: the review's worksheet, its MCQs, the dropped heads, the joined sentences), `e780beb`, `bc5650d`; code `9c37d57`. `npx tsc --noEmit` exit 0; `test/writer.test.ts` 113/113. Full suite locally (no CI on the chain branch), `--test-concurrency=1`, AI keys empty: `npm test` 465 tests, 465 pass, 0 fail, 0 skipped. `chain.sh --check-base` exit 0 (`ok: HEAD holds every closed card of chain 'p6-f03-01-write-course-book.m1-gathered'`). `pre-review.sh`: PASS (a) to (e), `OK pre-review p6-f03-01-write-course-book.m1-gathered.f2-code-in-extras.f1-colon-lines-and-property-reads: all checks passed`.
  - High 1: keywords and type names are no longer stripped from a head's body. A head (`if`, `elif`, `else`, `for`, `while`, `try`, `except`, `finally`, `with`, `def`, `class` up to its colon) is code only when (i) its body is empty (`else`, `try`, `finally` take none, so with a body they are English), or (ii)/(iii) it holds no English function word (`the an each every all any some this that these those you your it its we our they`, and `a` before a word that is not `and/or/in/is/not`) and has a strong mark (`< > = ! %`, an arithmetic operator spaced or beside a digit, `name(`, `name[`, `_`, a dotted name, CamelCase, `True/False/None`) or is a Python shape (`for x in xs`, `for k, v in xs`, `if/elif/while x [not] in xs`, `except <Python exception> [as e]`, `class Name`), its names not Python keywords. Otherwise the whole head is counted.
  - Deviations from the direction, both stricter, for the reviewer: a digit alone is not a strong mark (`if marks are more than 33:` is English); `with <expr> as <ident>` is code only by a strong mark (`with open("f") as f`), since `with friends as partners:` cannot be told from `with lock as held:`; and `except` takes only Python's exception names (`…Error`, `…Exception`, `…Warning`, `KeyboardInterrupt`, …), not any capitalised word (`except Sunday:` is English).
  - Tests: the review's worksheet and its MCQs are refused; 33 English heads (the review's 15 dropped texts and its worksheet and MCQ options, the reviewer's `else if nothing matches:` etc., and 15 more: a digit, `else` with a body, a keyword as a name, `with … as …`, `except Sunday:`, `if a number > 5:`, `try x = 5 first:`) are each refused alone; 27 Python heads are each accepted alone. Every earlier accept test passes unchanged except one label of this card's own round, `with lock as held:`, now `with self.lock as held:` (the stricter `with`).
  - Low 2: a dotted name whose parts are all capitalised words or single letters is English (`Hello.World`, `Done.Next.Finish`, `I.e.Explain.Why`) unless its first part is a known global (`Math JSON Object Array Number String Promise Date console os sys math`). Test: those three and `Step one.Step two` refused; `Math.PI`, `Math.E`, `JSON.Parse`, `Object.Keys`, `console.log`, `os.path`, `sys.argv`, `Number.MAX_VALUE` accepted.
  - Mutants, each applied and reverted, each fails at least one test: every head code (4); no head code (4); no function-word check (1); `a` never a function word (1); `a` before a keyword counted (1); digit as a mark (1); `else/try` with a body as code (1); keywords allowed as names (1); any capitalised `except` (1); no joined-sentence rule (1); no globals (1); no class shape (1); no CamelCase (1); no True/False/None (1); no `_` (1); no dotted mark in a head (1); no spaced operator (1); no if shape (2); no for shape (2); literals not blanked before the head check (1); no dotted names (2); no comparisons (2).
  - Known limit: an English clause of exactly a Python shape is code (`for practice in groups:` drops 19 letters): it cannot be told from `for item in items:`. Short code heads with no mark and no shape are counted (`if done:` 6 letters, `while running:` 12, `if a and b:` 7, `with lock as held:` 14): the cautious side, a re-ask at worst.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`.
- Round 1: FAIL (reviewer-code, 2026-12-30), verdict verbatim:

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | src/modules/writer/program-code.ts:64 (`HEADER`), :78 (`withoutNames`), :85 (prose guard) | **English pseudocode that looks like a Python header is dropped whole.** This breaks the two-way rule and the direction's "never the English around it". Before the 3-words-in-a-row prose test runs on a header's body, `withoutNames` removes every word in `PROGRAM_NAMES`. That list includes common English words: `list`, `set`, `number`, `string`, `object`, `array`, `range`, `in`, `is`, `not`, `and`, `or`, `new`, `this`, `function`. One-letter words such as `a` and commas also break the run. As a result, a lowercase English clause that starts with a keyword and ends in `:` is judged code and all its letters are dropped. This is new in d2add99: 9cac5f9, the chain's tip, refused the same inputs. It goes beyond the author's recorded limit ("dropped … when they are short (`for example:` drops two words)"). The dropped clauses below are 4 to 7 words long. The AC2 test only covers header bodies that keep three or more non-keyword words (`if you are not sure, …`, `for each answer you give, …`). | Tested through the writer in a Hindi book (`script: Deva`). **(1) Worksheet:** title "छद्म कोड अभ्यास", instructions "हर पंक्ति को पायथन में लिखें।", English pseudocode items `for each number in the list:`, `if the number is not in the set:`, `if the value is not a number:`, `else:`, `while the list is not empty:`, `for each object in this array:`. Accepted in 1 call at d2add99; refused at 9cac5f9 ("extras.worksheet is not in Hindi"). **(2) MCQs:** 5 Hindi questions with English options such as `if the list is empty:`, `if the number is not in the list:`, `while the string is not a number:`, `with the new string:`, `for each new object:`. Accepted in 1 call at d2add99; refused at 9cac5f9. Single texts dropped from N letters to 0: `if the number is not in the list:` (25→0), `for each new object in this array:` (27→0), `if the string is not a number:` (23→0), `while the range is not set:` (21→0), `with a friend, discuss this:` (22→0), `if you can, try it yourself:` (21→0), `else if nothing matches:` (20→0), `if a and b are equal:` (15→0), `try again later:` (13→0). A Hindi book ships with an English worksheet or English MCQ options. That is the defect this chain exists to refuse. |
| 2 | Low | src/modules/writer/program-code.ts:67 (`DOTTED_NAME`) | Sentences with no space after the full stop are dropped as property reads. | `Hello.World` (10→0), `Done.Next.Finish` (14→0), `I.e.Explain.Why` (12→0), `Step one.Step two` drops `one.Step`. Unlikely model output, and the English around such a token is still counted. |

Notes:
- Diff 9cac5f9..d2add99 touches only program-code.ts and writer.test.ts; tests (0df78c4, 146c320) before code (d2add99).
- `tsc` exit 0 at 146c320 and head. `test/writer.test.ts`: 101/108 at 146c320 (7 new AC1 tests fail), 108/108 at head.
- AC3: all five mutants killed.
- AC1 and (a): every realistic Hindi Python/JS accept probe passes at head and was refused at 9cac5f9.
- (b): 66 English refusal probes; all but findings 1 and 2 keep their English counted. Capitalised headers are not matched (`HEADER` is case-sensitive).
- (c): checks.ts unchanged since 1fc032b except `CODE_GROUPS`.
- Residual risks: "short header words are dropped" is understated (finding 1); `x = a == b` is in fact fully dropped; `if x[1:2]:` harmless.
- `chain.sh --check-base` exit 0; `chain.sh --may-merge` exit 0; the chain does not merge this round.
````

- Round 2: FAIL (fresh reviewer-code, 2026-12-30), verdict verbatim:

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | src/modules/writer/program-code.ts:118-123 (`isCodeHeader`: no function word plus `STRONG_MARK` makes the whole head code), :89-90 (`STRONG_MARK`), :153 (the whole head is replaced by `literalsIn(body)`) | **Round 1 High 1 is still open in another form: English pseudocode with an operator in it is dropped whole.** If a head has no word from the 20-word function-word list and contains any strong mark (`< > = !`, `name(`, `_`, CamelCase, `x-1`), every word in it is dropped. That includes the English words around the code token. The direction says "Each piece is dropped only as the code token, never the English around it", and these lines are not Python. Some of this is a regression from the head round 1 graded: the 3-words-in-a-row guard at d2add99 was replaced by the function-word test. | I tested a Hindi book (`script: Deva`) through the writer, using `chapterCalls`/`withExtras`. **(1) Worksheet:** title "छद्म कोड अभ्यास", instructions "हर पंक्ति को पायथन में लिखें।", items `if marks >= 33, print pass:`, `if marks < 33, print fail:`, `while count < 10, keep adding numbers:`, `if age >= 18, allow vote:`, `if temperature > 40, show warning:`, `else:`. At 9c37d57 it is accepted in 1 call; at 9cac5f9 (the chain tip) it is refused ("extras.worksheet is not in Hindi"). **(2) MCQs:** 5 Hindi questions (e.g. "पास होने की शर्त कौन सी है?") whose options are those lines, plus `if password != saved password, show error:`. Accepted in 1 call at head, refused at 9cac5f9. Single texts that lose every letter at head: `while count < 10, keep adding numbers:` 27→0 (d2add99 kept 22), `while balance > 0, keep spending money:` 29→0 (d2add99 kept 22), `if score is less than 0, print error():` 27→0 (d2add99 kept 22), `if age > 18 then print adult:` 19→0, `if possible, use print():` 18→0, `with YouTube videos:` 17→0, `if PowerPoint is open:` 18→0, `for class-10 students:` 16→0. The result is a Hindi book that ships an English pseudocode worksheet or English MCQ options, which is the defect this chain exists to refuse. |

Notes:
- `tsc` exit 0 at bc5650d and 9c37d57. `test/writer.test.ts` 109/113 at bc5650d (4 new tests fail), 113/113 at head. Diff 9cac5f9..head touches only program-code.ts and writer.test.ts; tests (f07a052, e780beb, bc5650d) before code (9c37d57).
- High 1 as written is fixed: 62 new lowercase English heads with no operator are counted whole, except the recorded "exactly a Python shape" class. Realistic extras still accepted (`else:`, `for i in range(3):`, `except ValueError:`, `if x > 5:`, `arr.length`, `Math.PI`, `a === b`, `a || b`, `x == 5`). Low 2 holds. Titles, headings, running text unchanged; checks.ts unchanged apart from the `CODE_GROUPS` hook.
- Residual risks (not findings): the shape limit is wider (`if time in hand:`, `while mother in kitchen:`, `for fun in summer:`, `class Monitor:` lose 10-20 letters each); 5 MCQs of only short markless heads (`while items:`, `if done:`) are refused, as at 9cac5f9, and repeated refusal ends in `WriterError invalid-answer` (Medium at most).
- `chain.sh --check-base` exit 0; `chain.sh --may-merge` exit 0.
- Depth 2: this FAIL goes to `split.sh --accept`.
````

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-865e0122: created by split.sh from p6-f03-01-write-course-book.m1-gathered.f2-code-in-extras round 2 (depth 2).
- 2026-12-30 s-Prashants-MacBook-Pro-865e0122: filled in. Finding verbatim; AC from the coordinator's direction (owner-delegated 2026-12-30: recommended option). Depth 2: a round-2 failure here is accepted and recorded (`split.sh --accept`), not split. Start from `factory/scripts/chain.sh --tip` (`split-code-cards.md` §Starting a chain card); never merge it by hand. split.sh copied the reviewer as `high`; corrected to `reviewer-code`.
- 2026-12-30 s-Prashants-MacBook-Pro-865e0122: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-865e0122: claimed; branch at the chain tip (9cac5f9). Finding confirmed: the review's three extras are refused there. Fixed on the coordinator's direction (owner-delegated 2026-12-30: recommended option), in `extras.worksheet` and `extras.mcqs` only. Known limits for the reviewer: a header's own words are dropped with it when they are short (`for example:` drops two words); `x = a == b` and slices in a header (`if x[1:2]:`) are not handled; English inside string literals and comments is still counted (round 1 Medium 4, card `.f2-code-in-extras.m1-gathered`). node_modules cloned from p4-21's worktree (its lock adds `sharp`). Released to review/; not merged: the chain merges when this card, its last open card, passes (`chain.sh --may-merge` at closure).
- 2026-12-30 s-Prashants-MacBook-Pro-865e0122: released to review/ (round 1). review's three extras accepted; 460 tests green locally; check-base ok
- 2026-12-30 s-Prashants-MacBook-Pro-865e0122: released to in-progress/. round 1 FAIL: High 1 to fix; Low 2 folded (coordinator exception to rule 6)
- 2026-12-30 s-Prashants-MacBook-Pro-865e0122: round 1 FAIL (High 1, Low 2) fixed as in the round 2 pre-flight; Low 2 folded on the coordinator's word (exception to rule 6). Depth 2: a round 2 FAIL ends in `split.sh --accept`. Released to review/ for round 2; not merged (the chain merges at this card's closure, `chain.sh --may-merge`).
- 2026-12-30 s-Prashants-MacBook-Pro-865e0122: released to review/ (round 2). round 1 High 1 fixed, Low 2 folded; 465 tests green locally; check-base ok

## Review — round 2 outcome: ACCEPTED LIMITATION

VERDICT: FAIL (round 2) at decomposition depth 2. Further splitting was
judged not to help, so the surviving finding was **accepted and recorded**
rather than parked. This card is closed; the work proceeds.

| Surviving finding | Recorded as |
|---|---|
| operator-pseudocode-heads | `risk-*-operator-pseudocode-heads` in `todo/` |

See standards/review-loop.md#depth-guard. On a code card the chain's passed scope stays off main until the `risk-` card passes.
- 2026-12-30 s-Prashants-MacBook-Pro-865e0122: round 2 FAIL at depth 2; finding(s) accepted and recorded as risk cards. Closed, not parked.
- 2026-12-30 s-Prashants-MacBook-Pro-865e0122: round 2 FAIL (High 1), accepted at depth 2: `split.sh --accept` filed `risk-006-operator-pseudocode-heads`, filled in and listed under HANDOFF Known gaps. No new Medium or Low. AC2 unticked. Closed unmerged: branch head 9c37d57 kept, the chain tip. This session claims the risk card next.
- 2026-12-30 s-Prashants-MacBook-Pro-865e0122: released to done/. round 2 accepted at depth 2
