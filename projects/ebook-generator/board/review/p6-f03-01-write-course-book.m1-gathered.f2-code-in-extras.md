---
id: p6-f03-01-write-course-book.m1-gathered.f2-code-in-extras
title: "Correct Hindi programming extras (worksheets, MCQs) are refused because lowercase code counts as English"
phase: 6
agent: implementer
status: review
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
review_round: 1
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

- [x] AC1 — Given the Python worksheet and MCQ extras in the reproduction (Hindi title, instructions and questions), when the writer judges the chapter, then they are accepted in 1 call. Guidance: code in an extra must not count as English. Recognise code-shaped tokens and lines (operators, brackets, `name(`, `=`, quoted strings, assignment), or judge extras that hold code against the whole chapter. Correct Hindi Python and JS worksheets and MCQs must pass.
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

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `high`.
- Round 1: pending — **not** a reviewer who graded either round of `p6-f03-01-write-course-book.m1-gathered`
- Round 2: pending — fresh

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-dedd060d: created by split.sh from p6-f03-01-write-course-book.m1-gathered round 2 (depth 1).
- 2026-12-30 s-Prashants-MacBook-Pro-dedd060d: filled in. Chain order f1, then f3, then f2: every card edits `checks.ts` and `writer.test.ts`. Start from `factory/scripts/chain.sh --tip p6-f03-01-write-course-book.m1-gathered.f2-code-in-extras` (`split-code-cards.md` §Starting a chain card); implementer Sonnet 5.5 at `high`; milestone M2. Guidance: Code in an extra must not count as English. Recognise code-shaped tokens and lines (operators, brackets, `name(`, `=`, quoted strings, assignment), or judge extras that hold code against the whole chapter. Correct Hindi Python and JS worksheets and MCQs must pass, and a plainly English extra must still fail.
- 2026-12-30 s-Prashants-MacBook-Pro-865e0122: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-865e0122: branch made at the chain tip (`.f3`, 1fc032b). Finding confirmed real: the finding's Python worksheet is refused at 1fc032b. Chose the guidance's first option, recognising code (owner-delegated 2026-12-30: recommended option), not judging extras against the whole chapter, which would hide an English extra behind a Hindi body. Rule: each stretch of a text between Devanagari words is program code when it has a mark of code (a call or index `name(`/`name[`, a name after a dot, a name with `_`, `=` `;` `{` `}`, an operator between operands, a `<tag>`) and holds no prose (three prose words in a row) inside a string literal, nor outside one with Python/JavaScript keywords passed over (they neither count nor break a run). A whole text that is only `True`/`None`/`undefined`/… is code. Hindi beside code and inside string literals still counts. A string literal alone is not a mark, so straight-quoted English such as `"Getting Started"` is still counted.
- 2026-12-30 s-Prashants-MacBook-Pro-865e0122: known limits, for the reviewer: (1) a loop whose names are three or more words with keywords between (`for name in names if name in allowed: print(name)`) reads as English and is counted; (2) English of at most two words around a mark of code (`Total = sum`) is left out; (3) an English sentence with an arithmetic mark and no three-word run (`Write 5 + 3 here`) is left out. Each is a few letters against a group, not a whole extra. node_modules cloned from p4-02's worktree (lock adds `sharp` over this branch's; unused here). Released to review/; not merged (chain card: the chain merges after this card passes, at closure).
- 2026-12-30 s-Prashants-MacBook-Pro-865e0122: released to review/ (round 1). program code in extras is left out of the language count; 441 tests green locally; check-base ok
