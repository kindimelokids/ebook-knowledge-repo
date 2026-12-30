---
id: risk-006-operator-pseudocode-heads.f1-marked-code
title: "Fix risk-006 round 2 Highs 1-2 by marked code: the model puts code in backticks and the check drops only what is marked"
phase: 6
agent: implementer
status: done
modules: [ebook-app/src/modules/writer, ebook-app/test/writer.test.ts]
depends_on: []
repo: ebook-app
severity: High
reviewer: reviewer-code
milestone: D
parent: risk-006-operator-pseudocode-heads
depth: 1
source: review of risk-006-operator-pseudocode-heads round 2, 2026-12-30
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-865e0122
claimed_at: 2026-12-30T20:30:34+0530
branch: card/risk-006-operator-pseudocode-heads.f1-marked-code
review_round: 2
review_lines: 1
---

# risk-006-operator-pseudocode-heads.f1-marked-code — marked code: the model marks its code, the check stops guessing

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

Paste the reviewer's row and its concrete failure from `risk-006-operator-pseudocode-heads`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

> | # | Severity | File:line | Finding | Concrete failure |
> |---|----------|-----------|---------|------------------|
> | 1 | High | src/modules/writer/program-code.ts:97 (`HEAD_OPERAND`: a bracket counts only after a name), :139 (`EXCEPTION`: no tuple), :148 (`for` shape: the targets must be bare `IDENT`s), :164-173 (`isCodeHeader`: `STRONG_MARK` is gone, so CamelCase inside brackets no longer marks code) | **The card brings back realistic Python heads counted as English, in a new form (a regression from 9c37d57).** A bracketed group that does not follow a name is not an operand. Such groups are exception tuples, bracketed loop targets and a bracketed bare name. So these heads stay English. The same root also leaves part of round 1 High 1 open: a list, tuple or set literal after `in` is not an operand. AC2 claims "The `for` shape takes any operand after `in`", and that does not hold. | All tests went through the writer, in a Hindi book. English letters left uncounted at 9c37d57 are now counted at head: `except (ValueError, TypeError):` 0→25, `except (KeyError, IndexError) as e:` 0→27, `except (ValueError, ZeroDivisionError):` 0→33, `except (TypeError, ValueError) as err:` 0→30, `for idx, (name, score) in enumerate(results):` 0→17, `for (key, value) in data.items():` 0→13, `if (score > 90) or (bonus):` 0→9. **Worksheet** "त्रुटियाँ" / "हर पंक्ति समझाइए।" with the three tuple `except` lines plus `except Exception as e:`, `except:`, `finally:`: accepted in 1 call at 9c37d57. At head, if the model gives the same answer each time, it takes 3 paid calls and ends in `WriterError` "the extras.worksheet is not in Hindi". **MCQs:** 5 Hindi questions ("दो त्रुटियाँ एक साथ कैसे पकड़ें?", ...), options such as `except (ValueError, TypeError):` / `except ValueError:`: accepted in 1 call at 9c37d57, refused at head. A worksheet "फ़ाइल और त्रुटि" was also accepted at 9c37d57 and is refused at head. **The same root, refused at both commits:** `for prime in [2, 3, 5, 7]:` (10 letters counted), `for num in (1, 2, 3):` (8), `for value in {1, 2, 3}:` (10), `for fruit in ["सेब", "आम", "केला"]:` (10), `for name in ("राम", "श्याम"):` (9), `if choice in ("y", "n"):` (12). The worksheet "लूप" / "आउटपुट लिखिए।" built from them is refused, and so is a Hindi MCQ set built from them. |
> | 2 | High | src/modules/writer/program-code.ts:105-108 (`OPERAND_EXPRESSION`: `and`/`or`/`is` join bare words onto a code expression), :115-119 (`isCodeExpression`: one symbol operator makes the whole chain code), :132-133 (`residueOf`), :170-172 | **The card's own finding is still open in another form.** When a symbol comparison is joined to an English clause by `and`/`or`, the clause becomes part of one "code expression" and the whole head is dropped. That clause is bare words joined by `is`. The card's own rule counts such a clause as English when it stands alone (`if PowerPoint is open:`, `if light is red or signal is off:` keep every letter). The direction says "every other word stays counted English". | Single texts that lose every letter at head (as at 9c37d57): `if speed > 80 and road is wet:` 19→0, `if temperature > 30 and sky is clear:` 26→0, `while fuel > 0 and engine is on:` 22→0, `if balance >= price and card is valid:` 28→0, `if marks > 90 or student is topper:` 24→0, `while count < 10 and game is running:` 26→0, `if score > 50 and player is alive:` 23→0, `if age >= 18 and voter is registered:` 25→0, `if marks >= 33 and attendance is good:` 26→0. **Worksheet** "छद्म कोड" / "हर पंक्ति को पायथन में लिखें।" of the first six: accepted in 1 call. **MCQs:** 5 Hindi questions ("कौन सी शर्त सही है?", ...) whose options are these lines: accepted in 1 call. The Hindi book ships an English pseudocode worksheet or English MCQ options, which is the defect this card exists to refuse. Python compares two plain variables with `is` almost never; it uses `is` with `None`, `True` or `False`. |

**The approach changes** (coordinator, owner-delegated 2026-12-30: recommended option). Five rounds of telling code from English
by its shape swung back and forth and will not converge, so the model marks its code and the check stops guessing:

- **Prompt:** for a book whose script is not Latin, the writer's prompt tells the model to wrap every code fragment (inline code,
  or a whole code line in an extra, worksheet item or MCQ option) in single backticks.
- **Check:** the language check drops only the text inside backtick spans. Everything outside them is counted, with no shape
  guessing for those fields; the head and operand heuristics go wherever backticks are used.
- **Re-ask:** when a field fails, the re-ask names the backtick rule, which makes the re-ask achievable (asking for code in
  Devanagari is not).
- **Output:** after the check the writer strips the backticks, so the book it returns, and everything downstream, is unchanged.

## Reproduction

```sh
# in the app worktree, at 507826e (risk-006 round 1 head): tests in test/writer.test.ts through the writer with the fake adapter
# (chapterCalls / withExtras), a Hindi chapter whose worksheet is "त्रुटियाँ" / "हर पंक्ति समझाइए।" with items
# `except (ValueError, TypeError):`, `except (KeyError, IndexError) as e:`, `except (ValueError, ZeroDivisionError):`,
# `except Exception as e:`, `except:`, `finally:`; and one whose worksheet is "छद्म कोड" / "हर पंक्ति को पायथन में लिखें।" with
# `if speed > 80 and road is wet:`, `if temperature > 30 and sky is clear:`, `while fuel > 0 and engine is on:`, ...
DEEPSEEK_API_KEY= AI_API_KEY= AI_LIVE= ANTHROPIC_API_KEY= OPENAI_API_KEY= node --import ./test/helpers/tsx-register.ts --test test/writer.test.ts
```

Observed 2026-12-30 (the verdict): the code worksheet takes 3 calls and ends in `WriterError` "the extras.worksheet is not in
Hindi"; the English pseudocode worksheet is accepted in 1 call.

## Acceptance criteria

- [x] AC1 — **Prompt.** For a book whose script is not Latin, the chapter prompt tells the model to put every code fragment in
      single backticks: inline code in a sentence, and a whole code line in an extra, a worksheet item or an MCQ option. A
      Latin-script book's prompt is unchanged. Shown by a test on the prompt the fake adapter receives.
  Evidence: `prompts/chapter.ts` adds `markingLine` when `marksCode(profile)` (script not `Latn`, `marked-code.ts`): "Put every piece of code in single backticks, as in `print(x)` or `=SUM(A1:A5)`: code inside a sentence, and a whole line of code as a worksheet item or an MCQ option. The backticks are the one mark allowed; only code goes in them, and every other word is in Hindi." Test `AC1 (marked code)`: the Hindi prompt has it, the English prompt has no `backtick`.
- [x] AC2 — **Check.** In a worksheet and in MCQs the language check drops only the text inside backtick spans; everything
      outside them is counted as written, with no shape guessing. The head and operand heuristics (`program-code.ts`) are gone.
      Abuse is refused: a text wholly in backticks where prose goes (a worksheet's title or instructions, an MCQ's question or
      explanation) counts whole, and a group with nothing outside backticks counts whole. Titles, headings and running text keep
      their current rules.
  Evidence: `checks.ts` `chapterGroups` gives `extras.worksheet` and `extras.mcqs` as placed texts (`PLACED`): title, instructions, question and explanation where prose goes; items (labels, options, cells) and options where code goes. `placedLetters` drops only marked spans and counts every other letter as written (no quote, formula or ALL-CAPS rule there); a wholly marked text where prose goes counts whole, and a group with nothing outside its marks counts whole. `program-code.ts` deleted. Tests: marked English instructions, a whole worksheet in backticks, items-only marked English, a marked English question over Hindi options, a marked English explanation: refused; English around marked code and an English title over marked Hindi: refused; an unmarked formula, function name or code line counts as written; chapter title and headings in backticks refused, a Hindi paragraph with marked code kept (titles, headings and running text keep their rules).
- [x] AC3 — **Re-ask.** When a worksheet or MCQs fail, the re-ask names the backtick rule. Shown with the fake adapter: unmarked
      code is refused, the second prompt carries the rule, and the answer with its code in backticks is accepted in 2 calls.
  Evidence: a failing worksheet or MCQs gets "…write all of it in the Devanagari script, and put each piece of program code in single backticks, as in `print(x)`: only what is in backticks is left out" (`MARKING_RULE`); other groups' re-asks are as before. Test `AC3 (marked code)` with the fake adapter: unmarked code worksheet and MCQs refused, the second prompt carries the rule, the marked answer accepted (2 calls), returned labels unmarked; an English title's re-ask has no backtick.
- [x] AC4 — **Output.** After the check the writer strips the backticks: the chapter it returns, and its word count, hold no
      backtick span, so everything downstream is unchanged. A Latin-script book's text is returned as written.
  Evidence: `index.ts` returns `unmarked(part)` for a book that marks code, and counts its words after. Test `AC4 (marked code)`: no backtick anywhere in the returned chapter; intro, labels and options as written without marks; `words` equals the words of the returned part; an English chapter's backticks are kept as written.
- [x] AC5 — **Tests, written first.** Every text from the chain's review verdicts (`.f2-code-in-extras` rounds 1-2,
      `.f1-colon-lines-and-property-reads` rounds 1-2, risk-006 rounds 1-2), wrapped as a correct model would wrap it, is
      accepted; their English, unwrapped, is refused; English in backticks in a whole field is refused; the re-ask path is
      covered. They fail at `507826e`.
  Evidence: tests `50c7699`, `fd3c2af` before code `2625660`; 10 of 93 fail on the old code (program-code.ts in place), 93/93 pass at head. 238 lines of code (153 Python, 85 JS and Excel) from the six verdicts and the tests they became (Python, JS, Excel), each marked and alone under the title अभ्यास: accepted. 10 worksheets (the reviews' Python, JS, blocks, loops, search, errors, files, literals, JS loop worksheets, and an inline one) and 9 MCQ sets marked: accepted in 1 call. 98 English texts (round 1 marks, headers, operator heads, round 2's `and`/`or` heads, laid-out-as-code English, joined sentences) unmarked, each alone: refused; the reviews' pseudocode worksheets and 4 MCQ sets: refused. The Excel MCQ test of an earlier card now marks its function names.
- [x] AC6 — **Scope.** Changes stay in `ebook-app/src/modules/writer` and `ebook-app/test/writer.test.ts` (the prompt lives in
      `src/modules/writer/prompts/`, checked 2026-12-30).
  Evidence: `pre-review.sh` (a) PASS; the diff is `src/modules/writer/{checks.ts,index.ts,marked-code.ts,program-code.ts (deleted),prompts/chapter.ts}` and `test/writer.test.ts`.

**Round 1 fix** (High 1 fixed, Medium 2 folded as a coordinator exception to rule 6; direction owner-delegated 2026-12-30: recommended
option). The mark is now `⟦ … ⟧` (U+27E6, U+27E7) in place of single backticks, for every AC above: backticks are code (JS template
literals, shell) and prose. The prompt asks for code in `⟦ ⟧`; the check drops only `⟦…⟧` spans; the writer takes off only `⟦` and `⟧`
(`marked-code.ts` `MARKED`, `MARKS`, `unmarked`), so backticks in code and in running text come back exactly. The re-ask for a worksheet
or MCQs is "the extras.worksheet is not in Hindi: put each piece of program code in ⟦ ⟧; write everything else in Hindi"
(`markingRule`), and says nothing of how the check reads the marks; the prompt names the same rule. Tests first (`4e3ae4c`, failing:
11 of 96 at `2625660`): the reviewer's template-literal worksheet items, the MCQ whose answer is `` `Hello ${name}` ``, the
running-text paragraph about backticks, `echo "आज `date` है"` (marked, in an item and in the summary), and the English-inside-template-
literal MCQ set: each accepted in 1 call and returned byte for byte apart from the marks; backticks in a Hindi paragraph are kept;
the re-ask holds the rule and no "left out". The 238 marked code lines and 98 unmarked English texts, and every worksheet, MCQ set and
abuse case above, run again with `⟦ ⟧` (the tests' `code` helper): all pass. Medium 3: `risk-006-operator-pseudocode-heads.f1-marked-code.m1-prose-places`.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `ebook-app/src/modules/writer/checks.ts` | the language check (`languageProblem`, `chapterGroups`) |
| `ebook-app/src/modules/writer/program-code.ts` | the heuristics this card removes |
| `ebook-app/src/modules/writer/index.ts` | the re-ask and the returned part |
| `ebook-app/src/modules/writer/prompts/chapter.ts`, `prompts/shared.ts` | the prompt |
| `ebook-app/test/writer.test.ts` | the tests to rewrite and extend |
| `projects/ebook-generator/board/done/risk-006-operator-pseudocode-heads.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.
- Round 2 finding 3 (Medium): `risk-006-operator-pseudocode-heads.m1-js-and-plain-lines`, likely closed by this card.
- A model that puts English in backticks where code goes (a worksheet item, an MCQ option) is trusted: that is the approach.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (code and tests) on 2026-12-30, 3 items fixed (two mutants survived: a question or an explanation taken as a code place; tests added before the code. The marked-span pattern's `\n` guard was untestable, as the schema refuses line breaks: removed).
- Branch `card/risk-006-operator-pseudocode-heads.f1-marked-code`, head `b8cc43f`, cut from `chain.sh --tip` = `origin/card/risk-006-operator-pseudocode-heads` (`507826e`, `--no-track`); pushed. Commits: tests `50c7699` (failing), `fd3c2af`; code `2625660`; round 1: tests `4e3ae4c` (failing), code `b8cc43f`.
- `npx tsc --noEmit` exit 0; `test/writer.test.ts` 96/96. Full suite locally (the chain branch has no CI), `--test-concurrency=1`, AI keys empty: `npm test` 448 tests, 448 pass, 0 fail, 0 skipped. `chain.sh --check-base` exit 0 (`ok: HEAD holds every closed card of chain 'p6-f03-01-write-course-book.m1-gathered'`).
- Round 1: 23 mutants, each applied and reverted, each fail at least one test (strip backticks too 3, strip nothing 4, backtick spans 7, re-ask says "left out" 1, no rule in re-ask 1, rule in every re-ask 1, no prompt line 1, prompt line for Latin 2, no unmarking 4, unmark a Latin book 1, no unmark in arrays 18, marks not dropped 8, code place counts whole 7, prose place drops whole marks 1, no whole-group fallback 1, options as prose 5, items as prose 3, title as code place 1, explanation as code place 1, question as code place 1, old rules on worksheet 2, no placed groups 8). One survived, a span allowing a `⟦` inside it, which no input tells apart; the pattern was simplified to that form (`⟦[^⟧]*⟧`).
- `pre-review.sh` final output:
  ```
  PASS (a) every changed file is under a declared module
  PASS (b) no relative new URL with import.meta.url under src/
  PASS (c) a test-only commit precedes the first commit that touches src/
  PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
  PASS (e) the working tree is clean
  OK pre-review risk-006-operator-pseudocode-heads.f1-marked-code: all checks passed
  ```

## Review

- Reviewer agent: `reviewer-code`
- Round 1: FAIL (reviewer-code, 2026-12-30), verdict verbatim:

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | src/modules/writer/marked-code.ts:11 (`MARKED` = `` /`[^`]*`/ ``), :23-24 (`unmarked`), src/modules/writer/index.ts:117, src/modules/writer/prompts/chapter.ts:17-18 (no rule for code that holds a backtick) | **Code that contains a backtick is broken in the returned book, and in some cases correct code is refused.** In a Hindi book, the writer now treats every pair of backticks in every text as a mark and strips it. That includes a JS template literal's own backticks and shell command substitution. No test covers this case. The card says this was a residual, but only in its handoff log, and only as "split a span". Its Out of scope does not list it. | Tested through the writer with the fake adapter, in a Hindi book. **Worksheet items, marked as the prompt asks:** `` `console.log(`नमस्ते ${नाम}`);` `` is accepted in 1 call and returned as `console.log(नमस्ते ${नाम});`. `` `const संदेश = `कुल: ${a + b}`;` `` is returned as `const संदेश = कुल: ${a + b};`. Both are invalid JS, printed in the book. **MCQ:** "जावास्क्रिप्ट में टेम्पलेट लिटरल कौन सा है?" has the correct option `` `Hello ${name}` `` (answer 0). It is returned as `Hello ${name}`, which is not a template literal, so the answer key points at wrong code. **Running text (a regression):** "जावास्क्रिप्ट में `नमस्ते ${name}` जैसी स्ट्रिंग को टेम्पलेट लिटरल कहते हैं, और इसमें बैकटिक लगते हैं।" is returned as written at 507826e. At head it comes back without the backticks, so the paragraph about backticks shows none. `echo "आज `date` है"` becomes `echo "आज date है"`. **Refused:** a correct, marked MCQ set on template literals with English inside the literal (`` `console.log(`Hello ${name}, welcome back`)` `` ...) fails 3 calls and ends in `WriterError` "the extras.mcqs is not in Hindi". The text between the literal's backticks counts as unmarked English. This breaks the chain goal "correct code in its extras is accepted". |
| 2 | Medium | src/modules/writer/marked-code.ts:17 (`MARKING_RULE`: "only what is in backticks is left out") | The re-ask tells the model how to get past the check, which widens the trusted residual. My judgement: the residual itself ("English in backticks where code goes is trusted") is acceptable and not a High. The card explicitly puts it out of scope as the approach, owner-delegated, and a whole wholly-backticked worksheet or MCQ set is refused. But the re-ask's last clause invites a model to wrap whatever was refused. | A worksheet "छद्म कोड" of unmarked English pseudocode (`if speed > 80 and road is wet:`, ...) is refused. The fake adapter's second answer has the same lines in backticks and is accepted (2 calls). The Hindi book ships `if speed > 80 and road is wet:` unchanged, which is the case round 2 High 2 described. This depends on how the model behaves, so it is Medium. |
| 3 | Medium | src/modules/writer/checks.ts:122-129 (`placedLetters`: a prose place counts whole only when nothing is outside its marks) | English in backticks is also trusted where prose goes (a question, instructions, an explanation), provided one letter is outside the marks. The card's Out of scope covers only places where code goes. AC2 as worded is met. | 5 MCQs whose question is ``` `Which of these loops never ends in Python?` चुनें ``` and whose explanation is ``` `Because the condition is always true and nothing breaks it.` देखें ```: accepted in 1 call and returned as English questions. Instructions ``` `Write the output of each program in the box below.` लिखें ```: accepted in 1 call. Scenario: a model following "only code goes in them" would rarely write this. |

Notes:
- Diff 507826e..2625660; tests (50c7699, fd3c2af) before code (2625660). `tsc` exit 0 at fd3c2af and head; `writer.test.ts` 83/93 at fd3c2af (failing on behaviour), 93/93 at head. Scratch full suite: 36 environmental failures in suites not importing the writer.
- Probes: 31 new wrapped lines accepted; 8 of 9 unwrapped English lines refused (`set total to zero` passes on the unchanged 50% threshold); wholly backticked worksheet and MCQ set refused.
- Prompt rule only for the Hindi book; re-ask names the rule; no backtick left in the returned chapter; Latin-script books keep backticks.
- Excel strict choice accepted as recorded owner-delegated decision.
- `chain.sh --check-base` exit 0; `chain.sh --may-merge` exit 0. No merge this round.
````

- Round 2: PASS (reviewer-code, 2026-12-30), verdict verbatim:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | src/modules/writer/index.ts:115 (`lengthVerdict` counts the marked json), :117-118 | The length is judged on the marked text, but the words are counted on the unmarked one. A mark written with spaces inside it is also kept as stray white space. | Worksheet items `⟦ print(x) ⟧`, `⟦ len(y) ⟧` are accepted and come back as `" print(x) "` and `" len(y) "`. During the length check each spaced `⟦` and `⟧` counts as a word. This only happens if the model spaces its marks, which the prompt's examples do not do. |
| 2 | Low | src/modules/writer/marked-code.ts:11 (`MARKED`), checks.ts:122-129 | When marks are not balanced or are nested, everything they wrap is counted as English. The re-ask does not tell the model that the marks were malformed. | The items `⟦print(x)` and `print("नमस्ते")⟧` (a lone opener and a lone closer), or the nested `⟦if x ⟦and⟧ the light is red and the road is wet⟧`, take 3 calls and end in `WriterError` "the extras.worksheet is not in Hindi: put each piece of program code in ⟦ ⟧; …". The error goes in the safe direction: nothing English is accepted. It depends on the model writing broken marks. |
| 3 | Low | src/modules/writer/marked-code.ts:28 (`unmarked`) | A lone mark in a title or heading is removed and the white space next to it stays. | The title `अध्याय ⟦` comes back as `"अध्याय "`, and the heading `⟧ लूप` as `" लूप"`. Nothing reaches the reader beyond a space. |

Notes:
- Diff 2625660..b8cc43f; tests 4e3ae4c before code b8cc43f. `tsc` exit 0 at both; `writer.test.ts` 85/96 at 4e3ae4c (11 fail on behaviour), 96/96 at head.
- High 1 fixed: template-literal items, the template-literal MCQ answer, the backticks paragraph, `echo "आज `date` है"` and the English-inside-template-literal MCQ set all accepted in 1 call and returned byte for byte apart from the marks.
- Medium 2 folded: the re-ask has no "left out".
- Chain goal holds; English books unchanged; no mark left in a returned Hindi chapter.
- `chain.sh --check-base` exit 0; `chain.sh --may-merge` exit 0. No GitHub run for b8cc43f (chain branch has no CI).
````

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-865e0122: created by split.sh from risk-006-operator-pseudocode-heads round 2 (depth 1).
- 2026-12-30 s-Prashants-MacBook-Pro-865e0122: filled in: Highs 1-2 verbatim, reproduction, the marked-code approach and its ACs (coordinator direction, owner-delegated 2026-12-30: recommended option). split.sh copied the reviewer as `implementer`; corrected to `reviewer-code`. A code card of the chain: start from `chain.sh --tip`.
- 2026-12-30 s-Prashants-MacBook-Pro-865e0122: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-865e0122: branch at the chain tip (507826e). Built test-first on the marked-code approach. Decisions (owner-delegated 2026-12-30: recommended option): in a worksheet and MCQs no other rule applies outside the marks, so Excel's formula and ALL-CAPS rules no longer leave anything out there (the prompt names `=SUM(A1:A5)`; the earlier Excel MCQ test now marks its function names); a text wholly marked counts whole only where prose goes, and a group with nothing outside its marks counts whole; the re-ask names the rule only for those two groups. Residual risks: a model that marks English as code in an item or option is trusted (the approach); a JS template literal's own backticks split a span (`const s = `hi``); a model that ignores the rule costs a re-ask, now one it can meet; outline and back cover are not asked to mark and are not unmarked. Likely also closes `risk-006-operator-pseudocode-heads.m1-js-and-plain-lines` (its lines, marked, are in this card's tests) and `.f2-code-in-extras.m1-gathered` findings 4-5 (marked strings and comments are dropped). node_modules cloned from another worktree. Released to review/; not merged: when it passes, `chain.sh --may-merge` should exit 0 and this card merges the chain.
- 2026-12-30 s-Prashants-MacBook-Pro-865e0122: released to review/ (round 1). marked code: model marks code in backticks, check drops only marks; 445 tests green locally; check-base ok
- 2026-12-30 s-Prashants-MacBook-Pro-865e0122: released to in-progress/. round 1 FAIL: High 1 (backticks in code) to fix, Medium 2 folded
- 2026-12-30 s-Prashants-MacBook-Pro-865e0122: round 1 FAIL (High 1, Mediums 2-3). Fixed High 1 and folded Medium 2 at `b8cc43f` (the mark is `⟦ ⟧`; see the Round 1 fix under the ACs); Medium 3 filed as `risk-006-operator-pseudocode-heads.f1-marked-code.m1-prose-places`. The backtick residual of the earlier entry is gone. Residual: a model that puts `⟦` or `⟧` in code itself (never seen) splits a span; marked English where code goes stays trusted. Released to review/ for round 2; not merged.
- 2026-12-30 s-Prashants-MacBook-Pro-865e0122: released to review/ (round 2). round 1 High fixed (mark is ⟦ ⟧), Medium 2 folded; 448 tests green locally; check-base ok
- 2026-12-30 s-Prashants-MacBook-Pro-865e0122: round 2 PASS (3 Lows filed as `risk-006-operator-pseudocode-heads.f1-marked-code.m2-mark-edges`). `chain.sh --may-merge` exit 0; the branch holds the tip (`merge-base --is-ancestor origin/card/risk-006-operator-pseudocode-heads`). origin/master merged into the branch (normal merge `71c775f`, no conflicts; master had changed `ai-text`'s fake adapter, `book-model`'s schema check and the lock: `tsc` 0, `writer.test.ts` 96/96 locally); pushed; GitHub run on `71c775f` success: https://github.com/kindimelokids/ebook-app/actions/runs/52791689726 (tests 1084, pass 973, fail 0, skipped 111). Merged by `merge-card.sh` (`FACTORY_MERGE_INSTALL='npm ci --offline'`, AI keys empty): app master `20cd46d`. coordinator 2026-12-30: narrow merge suite; full suite green on GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/52791689726. `chain.sh --merged` exit 0: the p6-f03-01-write-course-book.m1-gathered chain is on main.
- 2026-12-30 s-Prashants-MacBook-Pro-865e0122: released to done/. round 2 PASS; chain merged
