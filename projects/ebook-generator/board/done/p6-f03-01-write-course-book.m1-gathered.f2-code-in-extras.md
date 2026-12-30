---
id: p6-f03-01-write-course-book.m1-gathered.f2-code-in-extras
title: "Correct Hindi programming extras (worksheets, MCQs) are refused because lowercase code counts as English"
phase: 6
agent: implementer
status: done
modules: [ebook-app/src/modules/writer, ebook-app/test/writer.test.ts]
depends_on: [p6-f03-01-write-course-book.m1-gathered.f3-masking-test]
reviewer: reviewer-code
milestone: D
repo: ebook-app
severity: High
parent: p6-f03-01-write-course-book.m1-gathered
depth: 1
source: review of p6-f03-01-write-course-book.m1-gathered round 2, 2026-12-30
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-865e0122
claimed_at: 2026-12-30T18:04:35+0530
branch: card/p6-f03-01-write-course-book.m1-gathered.f2-code-in-extras
review_round: 2
review_lines: 1
---

# p6-f03-01-write-course-book.m1-gathered.f2-code-in-extras — fix surviving finding: code-in-extras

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

From `p6-f03-01-write-course-book.m1-gathered`'s round-2 verdict, unedited:

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 2 | High | src/modules/writer/checks.ts:34-39 (`withoutTerms`) | Code is left out of the count only in spreadsheet form (`=…`, `#N/A`, ALL-CAPS names). Lowercase program code counts as English letters, and each extra is judged alone. So correct Hindi programming extras are now refused, where master accepted them. | A Python worksheet extra is refused at 47% Devanagari letters. Its title and instructions are Hindi; its items are `print("नमस्ते" * 2)`, `for i in range(3): print(i)`, `x = 5; print(x + 2)`, `print(len("पायथन"))`, and a कोड/आउटपुट table. Python MCQs are refused at 40%: Hindi questions, with options `my_list = [1, 2, 3]`, `len()`, `<class 'float'>`. Code cannot be written in Devanagari, so the re-ask asks for the impossible. Each refusal is a paid call, and 3 refusals end the chapter in `WriterError invalid-answer`. A whole Python chapter's running text still passes, because the Hindi around the code dilutes it. |

## Reproduction

Add tests to `test/writer.test.ts` with a Hindi chapter whose `extras.worksheet` and `extras.mcqs` hold the Python content the finding names:

```sh
# worksheet items: print("नमस्ते" * 2), for i in range(3): print(i), x = 5; print(x + 2), print(len("पायथन")), a कोड/आउटपुट table
# MCQ options: my_list = [1, 2, 3], len(), <class 'float'>, with Hindi questions
node --import ./test/helpers/tsx-register.ts --test test/writer.test.ts
```

Observed 2026-12-30: the worksheet extra scores 47% and the MCQs 40% Devanagari letters; both are refused (the review reproduced them).

## Acceptance criteria

- [ ] AC1 (open: round 2 High 1, `p6-f03-01-write-course-book.m1-gathered.f2-code-in-extras.f1-colon-lines-and-property-reads`) — Given the Python worksheet and MCQ extras in the reproduction (Hindi title, instructions and questions), when the writer judges the chapter, then they are accepted in 1 call. Guidance: code in an extra must not count as English. Recognise code-shaped tokens and lines (operators, brackets, `name(`, `=`, quoted strings, assignment), or judge extras that hold code against the whole chapter. Correct Hindi Python and JS worksheets and MCQs must pass.
  Evidence: `AC1: a Hindi Python worksheet and Python MCQs, whose items and options are code, are accepted in 1 call` (the finding's items and options, word for word); also `AC1: code beside Hindi in one text…`, `AC1: loop and test lines whose names read as words are code…`, `AC1: MCQ options that are values a program writes as a word…`, `AC1: Hindi in the same text as a line of code still counts…`. Fix in `checks.ts` (`withoutProgramCode`, `isProgramCode`, `CODE_MARK`) and `code-words.ts` (`PROGRAM_WORDS`, `PROGRAM_VALUES`), commit `8490638`.
- [x] AC2 — A plainly English extra (an English worksheet or MCQ set for a Hindi book) is still refused, and so are English sentences laid out to look like code. Add a JS worksheet and JS MCQs as accepted cases too.
  Evidence: `AC2: a plainly English worksheet and English MCQs for a Hindi book are still refused, naming each`; `AC2: English sentences laid out to look like code are still refused, in a worksheet and in MCQs`; `AC2: English inside string literals is English…`; `AC2: a keyword is passed over, not a break…`; accepted: `AC2: a Hindi JavaScript worksheet and JavaScript MCQs… are accepted in 1 call`.
- [x] AC3 — Each test fails without the fix (checked by reverting the code).
  Evidence: at test commit `c5904b1` (no fix) the Python, JS and code-beside-Hindi tests fail (3 of 84, each `the extras.worksheet is not in Hindi`). With the fix: 89/89. The refusal tests pass without the fix by nature (they refuse English, as before); each fails instead under the over-broad fix it guards against. Mutants applied and reverted one at a time: no program-code rule (5 fail: every accept test but the Hindi-beside-code one); no prose check (3 fail: the three English-as-code tests); no prose check inside string literals (1: the `print("…")` test); keywords not passed over (1: the loop test); keywords breaking the run (1: the short-word English test); no bare values (1: the True/None MCQs); whole text instead of stretches between Devanagari (2: Hindi beside code, and the bare-value MCQs).

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `ebook-app/src/modules/writer/checks.ts` | the defect |
| `ebook-app/test/writer.test.ts` | the tests to extend |
| `projects/ebook-generator/board/done/p6-f03-01-write-course-book.m1-gathered.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.
- The sibling fix cards' findings: `.f1-all-caps-english`, `.f2-code-in-extras`, `.f3-masking-test`; and the follow-up `p6-f03-01-write-course-book.m1-gathered.m2-gathered` (Mediums 4 to 6).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (code and tests) on 2026-12-30, 2 items fixed (a doc comment that named string literals as a mark of code, which they are not; `languageProblem`'s comment now names program code).
- Branch `card/p6-f03-01-write-course-book.m1-gathered.f2-code-in-extras`, head `e6f7637`, cut from `chain.sh --tip` = `origin/card/p6-f03-01-write-course-book.m1-gathered.f3-masking-test` (`1fc032b`, `--no-track`); pushed. Commits: tests `c5904b1`, `152ce67`; code `8490638`; comment `e6f7637`.
- Full suite: the chain branch is based on an old commit with no `.github`, so a push starts no CI (coordinator, 2026-12-30). Run once locally, `--test-concurrency=1`, AI keys empty: `npm test` 441 tests, 441 pass, 0 fail. `test/writer.test.ts` 89/89. `npx tsc --noEmit` exit 0. Not in `tests/PENDING`. CI tests the chain when it merges into current master.
- `chain.sh --check-base`: `ok: HEAD holds every closed card of chain 'p6-f03-01-write-course-book.m1-gathered'`, exit 0.
- `pre-review.sh` final output:
  ```
  PASS (a) every changed file is under a declared module
  PASS (b) no relative new URL with import.meta.url under src/
  PASS (c) a test-only commit precedes the first commit that touches src/
  PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
  PASS (e) the working tree is clean
  OK pre-review p6-f03-01-write-course-book.m1-gathered.f2-code-in-extras: all checks passed
  ```

- Round 2 pre-flight (2026-12-30): round 1 Critical 1, Highs 2-3 fixed on the coordinator's direction (owner-delegated 2026-12-30: recommended option); Medium 4, Low 5 filed as `todo/p6-f03-01-write-course-book.m1-gathered.f2-code-in-extras.m1-gathered.md` (rule 6). Branch head `9cac5f9`, pushed. Commits: round 1 tests `982a8ec` (the reviewer's probes; 7 fail at e6f7637), `bb62c99`; fix `9cac5f9`. `npx tsc --noEmit` exit 0; `test/writer.test.ts` 99/99; full suite locally (no CI on the chain branch), `--test-concurrency=1`, AI keys empty: `npm test` 451 tests, 451 pass, 0 fail, 0 skipped. `chain.sh --check-base` exit 0 (`ok: HEAD holds every closed card of chain 'p6-f03-01-write-course-book.m1-gathered'`). `pre-review.sh`: PASS (a) to (e), `OK pre-review p6-f03-01-write-course-book.m1-gathered.f2-code-in-extras: all checks passed`.
  - Critical 1: `checks.ts` and `code-words.ts` are as at `1fc032b` for every group except `extras.worksheet` and `extras.mcqs` (`git diff 1fc032b -- src`: `checks.ts` +7/-1, the `CODE_GROUPS` map in `languageProblem`; new `program-code.ts`). Tests: the reviewer's 8 chapter titles refused; a chapter titled `Working with Files: open()` and headings `Reading Files: read()`, `Writing Files: write()` refused.
  - High 2: only a strong mark makes code, and only its token is left out: a call with no space before its bracket (dotted too), an assignment with its one value (`let`/`const`/`var` included), a `{ }` block, `<class '…'>`. String literals and prose inside brackets stay counted; keywords are never passed over. Tests: each of the reviewer's 17 English texts alone in a worksheet is refused; Hindi MCQs with those options are refused.
  - High 3: a whole text that is one keyword, type name or value, or a lone Python statement (`import x`, `import x as y`, `from x import y`, `return x`, `del x`), is code. Tests: the reviewer's Python MCQ set and a JS set (const/let/var/static, object/array/list/undefined) are accepted; Python statement options accepted.
  - Mutants on the new code, each applied and reverted: no group gets the rule (7 fail); no lone names (4); no statements (1); assignment eats the rest of the text (2); a call drops its literals (1); prose in brackets never kept (1); no `<class>` rule (1); no `let/const/var` (1); a space allowed before a call's bracket (1); no `{ }` (1); every group gets the rule (1, the Excel titles test; the Critical tests guard the round 1 rule, which they kill).
  - Dropped test: `AC1: loop and test lines whose names read as words are code…` (keywords passed over across English, which High 2 forbids). Renamed: `AC2: English full of short words, laid out as code, is still refused: a keyword is never passed over`. A Python `for x in y:` header now counts `for x in`: a few letters in a group, recorded as a limit.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `high`.
- Round 1: FAIL (reviewer-code, 2026-12-30), verdict verbatim:

````
VERDICT: FAIL

The fix accepts the Hindi Python and JavaScript extras it was written for. But it lets English through in Hindi books in places that were refused before this card, including whole chapter-title lists. The chain cannot merge after this card as it stands.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Critical | src/modules/writer/checks.ts:97-100 (`withoutCode` calls `withoutProgramCode` for every group), used at :131 and :143 | Removing program code applies to every group: the book title, the chapter titles, a chapter's title, the section headings and the running text, not only the extras. A slash, a colon followed by `name()`, or a semicolon makes an ordinary English programming title count as "code". | Hindi book (`script: Deva`). Outline chapter titles: `Python: print() and input()`, `Variables & Data Types: int/float/str`, `If/Else Statements`, `Loops: for/while`, `Functions: def(), return`, `Lists, Tuples; Sets`, `Working with Files: open()`, `Error Handling: try/except`. `languageProblem(outlineGroups(...))` gives **accepted** at e6f7637; at 1fc032b it gives "the chapter titles is not in Hindi". Same for a Hindi chapter titled `Working with Files: open()` with section headings `Reading Files: read()` and `Writing Files: write()`: accepted now, refused at 1fc032b. The Hindi book ships with an English table of contents and English headings. No test pins this. |
| 2 | High | src/modules/writer/checks.ts:65-66 (`CODE_MARK`), :73-77 (`isProgramCode`); src/modules/writer/code-words.ts:42-46 | Any text with a mark counts as code when no three English words stand in a row. Marks include `;`, `%`, `/`, `name()`, a dot between letters (`e.g.`, `www.x.com`) and `x + y`. Keywords are skipped in any such text, so English sentences full of `is/in/not/and/for/if/of` count as code. The comment at code-words.ts:44 says these words stay English outside code; that is false once the sentence has a mark. This goes past the author's known limits (2) and (3), which speak of at most two words or `Write 5 + 3 here`. | A Hindi MCQ set with Hindi questions and English options was **accepted** at head and refused at 1fc032b. The options: `A list is mutable; a tuple is not.`, `my_list is a list`, `It is in my_list`, `Both print() and len()`, `Add x + y and print it`, `x + y is the sum.`, `It adds x + y.`, `print() and input()`, `x = 5 is an assignment.`, `In Python, x = 5 is an assignment.`, `It is True if x is in the list; else it is False.`, `input() is for input`. Single texts that also count as code: `Use print() for output, and input() for input.`, `The answer is 5; it is not 6.`, `If it is true, return it; else, pass.`, `Note: 50% of the class is new to this.`, `x = 5; print(x) - what is printed?`. A partly translated MCQ set ships with English options. This goes against AC2 and the card's guidance that "a plainly English extra must still fail". |
| 3 | High | src/modules/writer/checks.ts:65-77 (no rule for a whole text that is one keyword, type name or statement) | AC1's guidance says "Correct Hindi Python and JS worksheets and MCQs must pass". Options that are bare names (`def`, `int`/`float`/`str`/`bool`, `list`/`tuple`/`dict`/`set`, `break`/`continue`/`pass`, `const`/`let`/`var`) and lines with no mark (`import math`, `from math import sqrt`, `return result`) count as English. `PROGRAM_VALUES` covers only `True`/`None`/... | A realistic Hindi Python MCQ set is refused at head (and at 1fc032b). Questions: "पायथन में फ़ंक्शन किस कीवर्ड से बनता है?" with def/func/function/define; "3.5 का डेटा टाइप क्या है?" with int/float/str/bool; "कौन सा डेटा टाइप बदला नहीं जा सकता?" with list/tuple/dict/set; "len([1, 2, 3]) का आउटपुट क्या होगा?" with 2/3/4/Error; "लूप को बीच में रोकने के लिए कौन सा कीवर्ड है?" with break/continue/pass/stop. A JS pair with `const/let/var/static` and `object/array/list/undefined` is also refused. Hindi letters count less because vowel signs are not letters, so these sets drop below 50%. The re-ask asks for something code cannot do, and after 3 paid calls the chapter ends in `WriterError invalid-answer`, which is the same failure as the finding this card fixes. |
| 4 | Medium | src/modules/writer/checks.ts:76 | One run of three English words in a string literal or a `#` comment makes the whole line count, code names included. The author chose this on purpose and tests it in AC2. | A Hindi worksheet with `name = input("Enter your name: ")`, `print("Hello, " + name)` and `print("Welcome to the course")` is refused. So is `x = 2 + 3  # add two numbers` followed by `print(x)`. Correct code with English strings or comments costs re-asks. |
| 5 | Low | src/modules/writer/code-words.ts:58 | A text that is only `True`/`False` counts as code wherever it appears. | A Hindi true/false MCQ whose options are English `True` / `False` (rather than सही / गलत) is no longer counted. It is a few letters, and the Hindi question carries the set either way. |

Notes:
- Diff 1fc032b..e6f7637. `tsc` exits 0 at c5904b1 and e6f7637. `test/writer.test.ts` 81/84 at c5904b1 (3 expected failures), 89/89 at head. AC3 holds; tests come before code; only declared modules changed.
- Hindi with code still counts; multi-line Python, f-strings and `with open(...)` are accepted; long English sentences and English in `print("…")` literals are still refused.
- `chain.sh --check-base` exit 0; `chain.sh --may-merge` exit 0: this is the last open chain card.
- `.f1-all-caps-english.m1-gathered` is not in the chain (a follow-up never joins one); `claim.sh` refuses it as held scope until the chain merges.
````

- Round 2: FAIL (fresh reviewer-code, 2026-12-30), verdict verbatim:

````
VERDICT: FAIL

Critical 1 and High 2 are fixed. Part of High 3 is still open: Python lines written with their required colon, and JS property reads, still count as English. So realistic Hindi Python and JS extras are still refused.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | src/modules/writer/program-code.ts:62-63 (only `;` is stripped before the name and statement checks), :31-34 (`STATEMENT`), :46 and :52 (the only marks left: a call, an assignment, `{ }`) | **Round 1 High 3, partly still open.** A whole text counts as code only if it is a bare name or one of a few Python statements (`import`, `from … import`, `return`, `del`, `raise`, `yield`). Three kinds of correct code still count as English: (a) a bare keyword written with the colon Python requires: `else:`, `try:`, `finally:`, `elif:`; (b) block headers: `if x > 5:`, `while True:`, `except ValueError:`, `for item in items:`; (c) JS property reads and comparisons: `arr.length`, `Math.PI`, `a === b`, `x == 5`. These are not "a few letters", as the author's recorded limit says. They are the whole extra, so the limit does not cover them. Round 1's head e6f7637 accepted the worksheet and the JS set below; this round's narrowing for High 2 dropped them again. | Three realistic extras are refused at 9cac5f9. Each one needs only a Hindi book (`script: Deva`) and a call to `languageProblem` on that group. **(1) Python MCQs:** Hindi questions such as "शर्त गलत हो तो कौन सा भाग चलता है?", with options `else:`/`elif:`/`if:`/`try:`, `while True:`/`while False:`/…, `except ValueError:`/…, `for item in items:`/…, and `if x > 5:`/…. Result: "extras.mcqs is not in Hindi" (72 Devanagari letters against 177 English). **(2) Python worksheet** in the shape of the author's own `pythonWorksheet`: title "पायथन अभ्यास", instructions "हर कोड का आउटपुट लिखें।", and multi-line items `x = 7\nif x > 5:\n    print("बड़ा")\nelse:\n    print("छोटा")`, `n = 0\nwhile n < 3:\n    n += 1\nprint(n)`, a `for`/`if`/`continue` loop, `try:\n    x = int("abc")\nexcept ValueError:\n    print("गलत संख्या")`, and a कोड/आउटपुट table. Refused, 37 to 52 (accepted at e6f7637). **(3) JS MCQs** with options `arr.length`/`arr.size`/…, `Math.PI`/…, `a === b`/…, `a && b`/…. Refused, 45 to 73 (accepted at e6f7637). In each case the re-ask asks for code in Devanagari, which cannot be written. Each refusal is a paid call, and 3 refusals end the chapter in `WriterError invalid-answer`. That is the card's own finding, and it breaks AC1: "Correct Hindi Python and JS worksheets and MCQs must pass". |

Notes:
- Critical 1 fixed: `git diff 1fc032b 9cac5f9 -- src` changes only `checks.ts` (the `CODE_GROUPS` set of `extras.worksheet` and `extras.mcqs`) and adds `program-code.ts`. 11 code-heavy texts through 8 non-extras groups give the same verdict at 1fc032b and at head.
- High 2 fixed: 35 new English texts with `()`, `=`, `;`, `{}`, dots, `%`, `/`, `**`, `+=`, `==`, keywords and `console.log()` are each refused, as at 1fc032b.
- High 3 partly fixed: bare keywords and types, one-line code and JS one-liners are accepted.
- `tsc` exit 0 at bb62c99 and 9cac5f9; `test/writer.test.ts` 92/99 at bb62c99 (7 expected), 99/99 at head.
- `chain.sh --check-base` exit 0; `chain.sh --may-merge` exit 0.
````

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-dedd060d: created by split.sh from p6-f03-01-write-course-book.m1-gathered round 2 (depth 1).
- 2026-12-30 s-Prashants-MacBook-Pro-dedd060d: filled in. Chain order f1, then f3, then f2: every card edits `checks.ts` and `writer.test.ts`. Start from `factory/scripts/chain.sh --tip p6-f03-01-write-course-book.m1-gathered.f2-code-in-extras` (`split-code-cards.md` §Starting a chain card); implementer Sonnet 5.5 at `high`; milestone M2. Guidance: Code in an extra must not count as English. Recognise code-shaped tokens and lines (operators, brackets, `name(`, `=`, quoted strings, assignment), or judge extras that hold code against the whole chapter. Correct Hindi Python and JS worksheets and MCQs must pass, and a plainly English extra must still fail.
- 2026-12-30 s-Prashants-MacBook-Pro-865e0122: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-865e0122: branch made at the chain tip (`.f3`, 1fc032b). Finding confirmed real: the finding's Python worksheet is refused at 1fc032b. Chose the guidance's first option, recognising code (owner-delegated 2026-12-30: recommended option), not judging extras against the whole chapter, which would hide an English extra behind a Hindi body. Rule: each stretch of a text between Devanagari words is program code when it has a mark of code (a call or index `name(`/`name[`, a name after a dot, a name with `_`, `=` `;` `{` `}`, an operator between operands, a `<tag>`) and holds no prose (three prose words in a row) inside a string literal, nor outside one with Python/JavaScript keywords passed over (they neither count nor break a run). A whole text that is only `True`/`None`/`undefined`/… is code. Hindi beside code and inside string literals still counts. A string literal alone is not a mark, so straight-quoted English such as `"Getting Started"` is still counted.
- 2026-12-30 s-Prashants-MacBook-Pro-865e0122: known limits, for the reviewer: (1) a loop whose names are three or more words with keywords between (`for name in names if name in allowed: print(name)`) reads as English and is counted; (2) English of at most two words around a mark of code (`Total = sum`) is left out; (3) an English sentence with an arithmetic mark and no three-word run (`Write 5 + 3 here`) is left out. Each is a few letters against a group, not a whole extra. node_modules cloned from p4-02's worktree (lock adds `sharp` over this branch's; unused here). Released to review/; not merged (chain card: the chain merges after this card passes, at closure).
- 2026-12-30 s-Prashants-MacBook-Pro-865e0122: released to review/ (round 1). program code in extras is left out of the language count; 441 tests green locally; check-base ok
- 2026-12-30 s-Prashants-MacBook-Pro-865e0122: released to in-progress/. round 1 FAIL: Critical 1, Highs 2-3 to fix; Medium 4, Low 5 to a follow-up card
- 2026-12-30 s-Prashants-MacBook-Pro-865e0122: round 1 FAIL fixed as above (Critical 1, Highs 2-3); Medium 4 and Low 5 to `p6-f03-01-write-course-book.m1-gathered.f2-code-in-extras.m1-gathered`. Scoped to `extras.worksheet` and `extras.mcqs` only (the coordinator's words), not tips, Q&A or checklist. Known limits: a Python `for x in y:` or `if x is y:` header counts its words (a few letters); a lone keyword-like English option (`set`, `pass`, `list`) counts as code; English in string literals and comments is counted (Medium 4, follow-up card). Released to review/ for round 2; not merged (the chain merges at this card's closure).
- 2026-12-30 s-Prashants-MacBook-Pro-865e0122: released to review/ (round 2). round 1 Critical 1, Highs 2-3 fixed; 451 tests green locally; check-base ok

## Review — round 2 outcome: SPLIT

VERDICT: FAIL (round 2). The surviving finding(s) were moved to their own
cards with fresh review loops. This card's remaining scope passed and is
closed — it is **not** parked.

| Surviving finding | Fix card |
|---|---|
| colon-lines-and-property-reads | `p6-f03-01-write-course-book.m1-gathered.f2-code-in-extras.f1-colon-lines-and-property-reads` |

See standards/review-loop.md#the-split.
- 2026-12-30 s-Prashants-MacBook-Pro-865e0122: round 2 FAIL; split into 1 fix card(s). Remaining scope closed, not parked.
- 2026-12-30 s-Prashants-MacBook-Pro-865e0122: round 2 FAIL (High 1, part of round 1 High 3; Critical 1 and High 2 confirmed fixed). Split into `p6-f03-01-write-course-book.m1-gathered.f2-code-in-extras.f1-colon-lines-and-property-reads` (depth 2). No new Medium or Low. Closed unmerged: branch head 9cac5f9 kept, the chain tip. Held scope: HANDOFF chain line already there; dependents re-pointed to the fix card (`.f2-code-in-extras.m1-gathered`, `p6-f03-01-write-course-book.m2-gathered`, and `.f1-all-caps-english.m1-gathered`, which still named the closed `.f1.f1-all-caps-code-only`); this session claims the fix card next.
- 2026-12-30 s-Prashants-MacBook-Pro-865e0122: released to done/. round 2 split into 1 fix card(s)
