---
id: p6-f03-01-write-course-book.m1-gathered.f2-code-in-extras
title: "Correct Hindi programming extras (worksheets, MCQs) are refused because lowercase code counts as English"
phase: 6
agent: implementer
status: in-progress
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

- [ ] AC1 — Given the Python worksheet and MCQ extras in the reproduction (Hindi title, instructions and questions), when the writer judges the chapter, then they are accepted in 1 call. Guidance: code in an extra must not count as English. Recognise code-shaped tokens and lines (operators, brackets, `name(`, `=`, quoted strings, assignment), or judge extras that hold code against the whole chapter. Correct Hindi Python and JS worksheets and MCQs must pass.
- [ ] AC2 — A plainly English extra (an English worksheet or MCQ set for a Hindi book) is still refused, and so are English sentences laid out to look like code. Add a JS worksheet and JS MCQs as accepted cases too.
- [ ] AC3 — Each test fails without the fix (checked by reverting the code).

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

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist (code and tests) on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `high`.
- Round 1: pending — **not** a reviewer who graded either round of `p6-f03-01-write-course-book.m1-gathered`
- Round 2: pending — fresh

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-dedd060d: created by split.sh from p6-f03-01-write-course-book.m1-gathered round 2 (depth 1).
- 2026-12-30 s-Prashants-MacBook-Pro-dedd060d: filled in. Chain order f1, then f3, then f2: every card edits `checks.ts` and `writer.test.ts`. Start from `factory/scripts/chain.sh --tip p6-f03-01-write-course-book.m1-gathered.f2-code-in-extras` (`split-code-cards.md` §Starting a chain card); implementer Sonnet 5.5 at `high`; milestone M2. Guidance: Code in an extra must not count as English. Recognise code-shaped tokens and lines (operators, brackets, `name(`, `=`, quoted strings, assignment), or judge extras that hold code against the whole chapter. Correct Hindi Python and JS worksheets and MCQs must pass, and a plainly English extra must still fail.
- 2026-12-30 s-Prashants-MacBook-Pro-865e0122: claimed.
