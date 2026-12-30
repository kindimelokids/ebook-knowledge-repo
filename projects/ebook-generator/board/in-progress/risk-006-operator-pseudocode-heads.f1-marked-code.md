---
id: risk-006-operator-pseudocode-heads.f1-marked-code
title: "Fix risk-006 round 2 Highs 1-2 by marked code: the model puts code in backticks and the check drops only what is marked"
phase: 6
agent: implementer
status: in-progress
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

- [ ] AC1 — **Prompt.** For a book whose script is not Latin, the chapter prompt tells the model to put every code fragment in
      single backticks: inline code in a sentence, and a whole code line in an extra, a worksheet item or an MCQ option. A
      Latin-script book's prompt is unchanged. Shown by a test on the prompt the fake adapter receives.
- [ ] AC2 — **Check.** In a worksheet and in MCQs the language check drops only the text inside backtick spans; everything
      outside them is counted as written, with no shape guessing. The head and operand heuristics (`program-code.ts`) are gone.
      Abuse is refused: a text wholly in backticks where prose goes (a worksheet's title or instructions, an MCQ's question or
      explanation) counts whole, and a group with nothing outside backticks counts whole. Titles, headings and running text keep
      their current rules.
- [ ] AC3 — **Re-ask.** When a worksheet or MCQs fail, the re-ask names the backtick rule. Shown with the fake adapter: unmarked
      code is refused, the second prompt carries the rule, and the answer with its code in backticks is accepted in 2 calls.
- [ ] AC4 — **Output.** After the check the writer strips the backticks: the chapter it returns, and its word count, hold no
      backtick span, so everything downstream is unchanged. A Latin-script book's text is returned as written.
- [ ] AC5 — **Tests, written first.** Every text from the chain's review verdicts (`.f2-code-in-extras` rounds 1-2,
      `.f1-colon-lines-and-property-reads` rounds 1-2, risk-006 rounds 1-2), wrapped as a correct model would wrap it, is
      accepted; their English, unwrapped, is refused; English in backticks in a whole field is refused; the re-ask path is
      covered. They fail at `507826e`.
- [ ] AC6 — **Scope.** Changes stay in `ebook-app/src/modules/writer` and `ebook-app/test/writer.test.ts` (the prompt lives in
      `src/modules/writer/prompts/`, checked 2026-12-30).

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

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist (code and tests) on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending — **not** a reviewer who graded either round of `risk-006-operator-pseudocode-heads`
- Round 2: pending — fresh

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-865e0122: created by split.sh from risk-006-operator-pseudocode-heads round 2 (depth 1).
- 2026-12-30 s-Prashants-MacBook-Pro-865e0122: filled in: Highs 1-2 verbatim, reproduction, the marked-code approach and its ACs (coordinator direction, owner-delegated 2026-12-30: recommended option). split.sh copied the reviewer as `implementer`; corrected to `reviewer-code`. A code card of the chain: start from `chain.sh --tip`.
- 2026-12-30 s-Prashants-MacBook-Pro-865e0122: claimed.
