---
id: risk-006-operator-pseudocode-heads
title: "Accepted limitation: English pseudocode heads with an operator are dropped whole in Hindi extras"
phase: 6
agent: implementer
reviewer: reviewer-code
milestone: D
status: review
modules: [ebook-app/src/modules/writer, ebook-app/test/writer.test.ts]
depends_on: []
repo: ebook-app
severity: High
parent: p6-f03-01-write-course-book.m1-gathered.f2-code-in-extras.f1-colon-lines-and-property-reads
source: review of p6-f03-01-write-course-book.m1-gathered.f2-code-in-extras.f1-colon-lines-and-property-reads round 2, 2026-12-30 — accepted at the decomposition limit
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-865e0122
claimed_at: 2026-12-30T19:23:29+0530
branch: card/risk-006-operator-pseudocode-heads
review_round: 2
review_lines: 1
---

# risk-006-operator-pseudocode-heads — accepted limitation: operator-pseudocode-heads

## INDEX
1. [What was accepted](#what-was-accepted)
2. [Why it was accepted](#why-it-was-accepted)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## What was accepted

A Critical/High finding on `p6-f03-01-write-course-book.m1-gathered.f2-code-in-extras.f1-colon-lines-and-property-reads` survived three bounded review loops on
progressively narrower cards. From `p6-f03-01-write-course-book.m1-gathered.f2-code-in-extras.f1-colon-lines-and-property-reads`'s round-2 verdict:

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | src/modules/writer/program-code.ts:118-123 (`isCodeHeader`: no function word plus `STRONG_MARK` makes the whole head code), :89-90 (`STRONG_MARK`), :153 (the whole head is replaced by `literalsIn(body)`) | **Round 1 High 1 is still open in another form: English pseudocode with an operator in it is dropped whole.** If a head has no word from the 20-word function-word list and contains any strong mark (`< > = !`, `name(`, `_`, CamelCase, `x-1`), every word in it is dropped. That includes the English words around the code token. The direction says "Each piece is dropped only as the code token, never the English around it", and these lines are not Python. Some of this is a regression from the head round 1 graded: the 3-words-in-a-row guard at d2add99 was replaced by the function-word test. | I tested a Hindi book (`script: Deva`) through the writer, using `chapterCalls`/`withExtras`. **(1) Worksheet:** title "छद्म कोड अभ्यास", instructions "हर पंक्ति को पायथन में लिखें।", items `if marks >= 33, print pass:`, `if marks < 33, print fail:`, `while count < 10, keep adding numbers:`, `if age >= 18, allow vote:`, `if temperature > 40, show warning:`, `else:`. At 9c37d57 it is accepted in 1 call; at 9cac5f9 (the chain tip) it is refused ("extras.worksheet is not in Hindi"). **(2) MCQs:** 5 Hindi questions (e.g. "पास होने की शर्त कौन सी है?") whose options are those lines, plus `if password != saved password, show error:`. Accepted in 1 call at head, refused at 9cac5f9. Single texts that lose every letter at head: `while count < 10, keep adding numbers:` 27→0 (d2add99 kept 22), `while balance > 0, keep spending money:` 29→0 (d2add99 kept 22), `if score is less than 0, print error():` 27→0 (d2add99 kept 22), `if age > 18 then print adult:` 19→0, `if possible, use print():` 18→0, `with YouTube videos:` 17→0, `if PowerPoint is open:` 18→0, `for class-10 students:` 16→0. The result is a Hindi book that ships an English pseudocode worksheet or English MCQ options, which is the defect this chain exists to refuse. |

```sh
# in the app worktree: a test in test/writer.test.ts with a Hindi chapter (chapterCalls / withExtras) whose extras.worksheet is
# title "छद्म कोड अभ्यास", instructions "हर पंक्ति को पायथन में लिखें।", items `if marks >= 33, print pass:`, `if marks < 33, print fail:`,
# `while count < 10, keep adding numbers:`, `if age >= 18, allow vote:`, `if temperature > 40, show warning:`, `else:`
node --import ./test/helpers/tsx-register.ts --test test/writer.test.ts
```

Observed 2026-12-30 at 9c37d57 (the review): that worksheet, and Hindi MCQs whose options are those lines, are accepted in 1 call (refused at 9cac5f9). Single texts lose every letter: `while count < 10, keep adding numbers:` 27→0, `while balance > 0, keep spending money:` 29→0, `if score is less than 0, print error():` 27→0, `if age > 18 then print adult:` 19→0, `if possible, use print():` 18→0, `with YouTube videos:` 17→0, `if PowerPoint is open:` 18→0, `for class-10 students:` 16→0.

## Why it was accepted

Decomposition reached depth 2. Further splitting was judged not to help.
Work proceeded deliberately with this defect known and recorded — it was not
dismissed, and it keeps its original severity.

- Cost of living with it: a Hindi Course book whose worksheet or MCQ options are English pseudocode with an operator in each line (`if marks >= 33, print pass:`) passes the writer's language check and ships English, until the validator's `language` check (`p6-f12-02`) catches it later at the cost of a paid regeneration. Real Hindi Python and JS extras are accepted, and every other group (titles, headings, running text) is judged as before. The chain's passed scope stays off main until this card passes.
- What would change the decision: nothing; the fix direction is set (owner-delegated 2026-12-30: recommended option): in a head, drop only the code tokens (the keyword, the operator and its operands, calls, dotted names, literals); every other word stays counted English. So `if marks >= 33, print pass:` keeps `print pass` counted, `if x > 5:` drops all of it, and `with YouTube videos:`, `if PowerPoint is open:`, `for class-10 students:` stay counted. Every test from rounds 1 and 2 keeps passing; the reviewers' failing texts become tests first.

## Acceptance criteria

- [x] AC1 — The finding is reproduced, and either fixed or shown not to be real.
  Evidence: the reviewer's worksheet, its MCQs and its 8 single texts are tests (`risk-006 AC1: …`, commit `3ad613d`); 4 of 117 fail at 9c37d57, and all pass at `56c9a61`. Fixed on the direction: in a head only the code tokens are dropped (`program-code.ts` `residueOf`, `isCodeHeader`; `STRONG_MARK` removed).
- [x] AC2 — If fixed, the class is addressed, not only this instance.
  Evidence: a head is code, keyword and all, only when its body is empty, or (no English function word) is a Python shape or leaves only one-letter names and `is/not/in/and/or` once its code tokens are gone (literals, calls, indexes, expressions, dotted names, names with `_` or a digit, `True/False/None`), and something was removed or a one-letter name stands. Otherwise the head stays and the line drops only its code tokens: `if marks >= 33, print pass:` keeps 11 of 16 letters, `with YouTube videos:`, `if PowerPoint is open:`, `for class-10 students:` keep all. Tests: 18 English heads refused alone (the review's, plus `if and/or:`, `if well-known:`, `if age>18 vote:`, `while True keep going:`, `if Hello.World:`); 5 kept more English than a 4-letter Hindi title; 6 code-token heads accepted (`if items[0] > 3:`, `if len(items) == 0:`, `while n > 0 and not done_flag:`, `if not x:`, `if x > 5: print(x)`, `if total // 2 > limit_2:`). Every test of rounds 1 and 2 passes unchanged (118/118). 16 mutants of the new code, each applied and reverted, each fail at least one test (no function words 1, no shapes 3, no expressions 2, no code names 2, literal not an operand 1, `if and/or` as code 1, no word operators 2, no one-letter names 2, `with … as` kept 1, no index 1, joined sentences in the residue 1, no dotted 1, no calls 1, no spaced minus 1, no CamelCase `except` 1).
  Round 1 fix (High 1: Python heads with calls, indexes or dotted names next to multi-letter names were English again): a head's body is parsed into operands and expressions (direction owner-delegated 2026-12-30: recommended option). An operand is a literal, or a name (not a keyword), dotted or not, with any calls and indexes after it (`len(nums)`, `arr[mid]`, `data.items()`, `students[:3]`, nested `sorted(d.items())`), `not` allowed before it; an expression joins operands with symbol operators, spaced `-` `/`, or `is`, `is not`, `in`, `not in`, `and`, `or`. An expression goes whole when it has a symbol operator, a call or an index, a string literal, `None/True/False` or a dotted name that is not joined sentences; bare words or a number joined only by word operators stay (`if PowerPoint is open:`, `if rain or snow:`, `if age is 18 or more:`). The `for` shape takes any operand after `in` and any number of names before it. A colon inside brackets or quotes is not the head's colon (`for student in students[:3]:`). `if marks >= 33, print pass:` still keeps `, print pass`. Tests first (`3b5c157`, failing: 3 of 122 at `56c9a61`): the verdict's 11 heads plus 9 more (`for student in students[:3]:`, `while low <= high:`, `if len(name) > limit:`, `elif score >= 75:`, `if ch in "अआइ":`, `for k, v in sorted(d.items()):`, `while stack and stack[-1] > x:`, `if node.left is None:`, `for name, age, city in zip(names, ages, cities):`) each accepted alone; both Hindi worksheets and the 5 MCQs accepted in 1 call; 7 word-operator heads and `else x > 5:`, `try total > 0 first:` refused as English. Every earlier test passes unchanged (122/122). 21 mutants of the new code, each applied and reverted, each fail at least one test (bare `for` operand 2, colon in brackets 1, every expression code 6, no expression code 4, digit qualifies 1, no word operators 1, no calls in operand 4, no index 3, no dots 4, joined sentences code 1, no literal qualifier 1, no `None` qualifier 1, one bracket level 1, keywords as operands 1, one comma only 1, no function words 1, no shapes 6, nothing removed is code 1, no code names 1, `else`/`try` body 1, `with … as` kept 1).
- [ ] AC3 — `board/HANDOFF.md` no longer lists it under Known gaps. (At closure, after the PASS: the closer removes the line with the chain merge.)

This card is claimable by anyone, at any time. On a code card it gates the chain: the chain's
passed scope stays off main until this card passes (standards/split-code-cards.md).

## Files to load

| Path | Why |
|---|---|
| `ebook-app/src/modules/writer/program-code.ts` | the defect (`isCodeHeader`, `STRONG_MARK`, the head replacement) |
| `ebook-app/test/writer.test.ts` | the tests to extend |
| `projects/ebook-generator/board/done/p6-f03-01-write-course-book.m1-gathered.f2-code-in-extras.f1-colon-lines-and-property-reads.md` §Review | the verdict |

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (code and tests) on 2026-12-30, 2 items fixed (`if and/or:` was taken for code: a head with nothing removed and no one-letter name is English; an unused `-` before a digit in the expression rule removed).
- Branch `card/risk-006-operator-pseudocode-heads`, head `507826e`, cut from `chain.sh --tip` = `origin/card/p6-f03-01-write-course-book.m1-gathered.f2-code-in-extras.f1-colon-lines-and-property-reads` (`9c37d57`, `--no-track`); pushed. Commits: tests `3ad613d` (failing), `a71b7dd`; code `56c9a61`; round 1: tests `3b5c157` (failing), `968b45e`; code `fdc5590`; tests `507826e`.
- `npx tsc --noEmit` exit 0; `test/writer.test.ts` 122/122. Full suite locally (the chain branch has no CI), `--test-concurrency=1`, AI keys empty: `npm test` 474 tests, 474 pass, 0 fail, 0 skipped. `chain.sh --check-base` exit 0 (`ok: HEAD holds every closed card of chain 'p6-f03-01-write-course-book.m1-gathered'`).
- `pre-review.sh` final output:
  ```
  PASS (a) every changed file is under a declared module
  PASS (b) no relative new URL with import.meta.url under src/
  PASS (c) a test-only commit precedes the first commit that touches src/
  PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
  PASS (e) the working tree is clean
  OK pre-review risk-006-operator-pseudocode-heads: all checks passed
  ```

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`.
- Round 1: FAIL (reviewer-code, 2026-12-30), verdict verbatim:

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | src/modules/writer/program-code.ts:126 (`for` shape needs a bare `IDENT` after `in`), :102-111 (`residueOf` takes out calls and indexes before `EXPRESSION`, so `count < len(nums)` leaves `count <` and `arr[mid] == target` leaves `target`), :148-150 (the head is code only if every word left is one letter or `is/not/in/and/or`); `STRONG_MARK` removed | **This card brings back the old failure in the other direction: realistic Python heads are counted as English again.** When a head has a call, an index or a dotted name next to a variable name of two or more letters, it is no longer code. These heads were accepted at 9c37d57, the chain tip this card was cut from, and are refused again at head, as they were at 9cac5f9. This breaks the chain's AC1 ("Correct Hindi Python and JS worksheets and MCQs must pass"; the direction lists `for item in items:` and other heads). It also contradicts this card's own claim "Real Hindi Python and JS extras are accepted". No test covers a loop or comparison name longer than one letter next to a call or index. | Tested through the writer in a Hindi book (`script: Deva`). Each text alone in a worksheet was accepted at 9c37d57 and is refused at 56c9a61: `for index, value in enumerate(items):` (29→15 letters counted), `for word in text.split():` (18→9), `for key, value in data.items():` (22→13), `for i, ch in enumerate(word):` (21→8), `for row in range(rows):` (17→8), `for name, marks in zip(names, scores):` (28→14), `for item in cart.items:` (18→9), `while count < len(nums):` (17→10), `if arr[mid] == target:` (14→14), `if total > max(values):` (16→7), `while head is not None:` (18→18). **Worksheet** "लूप का अभ्यास" / "हर पंक्ति का आउटपुट लिखें।" with the first four loop items plus `for student in students[:3]:` and `while count < len(nums):`: 1 call at 9c37d57, refused at head. **Worksheet** "खोज" / "हर पंक्ति समझाइए।" with `if arr[mid] == target:`, `while low <= high:`, `if len(name) > limit:`, `if total > max(values):`, `elif score >= 75:`, `else:`: 1 call at 9c37d57, refused at head. **MCQs**: 5 Hindi questions ("अक्षर और स्थान?", "कुंजी और मान?", ...) with options `for i, ch in enumerate(word):`/`for ch in word:`, `for key, value in data.items():`/`for key in data:`, `for word in text.split():`/..., `while head is not None:`/`while head:`, `for row in range(rows):`/...: accepted in 1 call at 9c37d57. At head, when the model answers the same each time, it takes 3 paid calls and ends in `WriterError` "the extras.mcqs is not in Hindi". The re-ask asks for Python in Devanagari, which cannot be done. A second Hindi set (binary search, `len(name) > limit`, `max(values)`) is also refused at head and accepted at 9c37d57. |

Notes:
- Diff 9c37d57..56c9a61 touches only `program-code.ts` and `writer.test.ts`; tests (3ad613d, a71b7dd) before code (56c9a61); no existing test edited. `tsc` exit 0 at a71b7dd and head. `writer.test.ts`: 5 failing at a71b7dd, 118/118 at head.
- Full suite in the reviewer's scratch clone: 34 failures in app-server and render tests, none importing the writer; counted as scratch-setup noise. Author reports 470/470.
- The accepted finding is fixed: 64 of 65 new English pseudocode heads keep their English counted (56 of them were accepted at 9c37d57). The one accepted, `if is_raining take_umbrella:`, is fair to call code.
- All listed realistic texts accepted alone at head (`else:`, `for i in range(3):`, `except ValueError:`, `if x > 5:`, `while i < len(arr):`, `if a == b and c != d:`, `def add(a, b):`, `arr.length`, `Math.PI`, `a === b`, `print(x)`, `if speed > limit:`, `if word in stop_words:`, `class Dog(Animal):`, `except ZeroDivisionError as e:`, `if node.left is None:`).
- Residual (refused at 9c37d57 too): `while not done:`, `while queue:`, `if not found:`, `for line in open("data.txt"):`, `for student in students[:3]:`, `with open("data.txt") as file:`.
- `chain.sh --check-base` exit 0; `chain.sh --may-merge` exit 0. No Mediums.
````

- Round 2: pending — fresh

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-865e0122: filed by split.sh --accept from p6-f03-01-write-course-book.m1-gathered.f2-code-in-extras.f1-colon-lines-and-property-reads at depth 2.
- 2026-12-30 s-Prashants-MacBook-Pro-865e0122: filled in: finding verbatim, reproduction, cost, fix direction (coordinator, owner-delegated 2026-12-30: recommended option). split.sh copied the reviewer as `implementer`; corrected to `reviewer-code`. A code card of the chain: start from `chain.sh --tip`; it merges the chain when it passes.
- 2026-12-30 s-Prashants-MacBook-Pro-865e0122: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-865e0122: claimed; branch at the chain tip (9c37d57). Finding reproduced and fixed as above. Known limits for the reviewer: an English clause of exactly a Python shape is still code (`for practice in groups:`, recorded since the parent); a head with an operator keeps its keyword counted when English stays (`if , print pass` counts `if`); short markless code heads (`if done:`, `while running:`) are counted, the cautious side. node_modules cloned from another worktree (its lock adds `sharp`). Released to review/; not merged: when it passes, `chain.sh --may-merge` should exit 0 and this card merges the chain.
- 2026-12-30 s-Prashants-MacBook-Pro-865e0122: released to review/ (round 1). operator heads keep their English; 470 tests green locally; check-base ok
- 2026-12-30 s-Prashants-MacBook-Pro-865e0122: released to in-progress/. round 1 FAIL: High 1 to fix (Python heads with calls, indexes or dotted names)
- 2026-12-30 s-Prashants-MacBook-Pro-865e0122: round 1 High 1 fixed at `507826e` (operands and expressions parsed; see AC2). Still out of scope, as the verdict lists: markless short heads (`while not done:`, `while queue:`, `if not found:`) are counted as English, the cautious side; `for line in open("data.txt"):` and `with open("data.txt") as file:` now count as code (a call operand / the `with … as` rule).
- 2026-12-30 s-Prashants-MacBook-Pro-865e0122: released to review/ (round 2). round 1 High fixed: operands and expressions parsed; 474 tests green locally; check-base ok
