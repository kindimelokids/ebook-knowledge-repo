---
id: p6-f12-01-language-check-tests
title: "Failing tests: which sentences of generated text are in another script than the book's, and what counts as set apart"
phase: 6
agent: test-writer
reviewer: reviewer-code
status: todo
modules: [ebook-app/tests/f12-language]
depends_on: [p6-f04-11-characters-show]
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p6-f12-01-language-check-tests — Tests for the `language` free check

## INDEX
1. [Goal](#goal)
2. [Why these dependencies](#why-these-dependencies)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Goal

A failing suite, group G1, that pins the `language` free check before it is built: a generated or AI-rewritten part
whose running text holds a whole sentence in another script than the book's fails (feature-12 AC22, as edited by
`p5-08`), and English set apart in quotation marks, brackets or a table passes (AC22a). The invariants are not obvious
(what a sentence and a word are, which spans are removed, which fields are never judged), so they are written first.
Only `p6-f12-02-book-text-in-its-language` must pass G1, and G1 needs only 02's code and earlier cards'.

## Why these dependencies

`p6-f04-11-characters-show` is the last card that changes `validator.freeChecks` before 02 (the chain `p6-f03-06` …
`p6-f04-11`), so the call, its `ctx` and its `results` rows are final when these tests are written to them.

## Acceptance criteria

- [ ] AC1 — Given content built with `book-model`'s types and `validator.freeChecks(content, pageCounts, overflows, ctx)`
  as `plans/feature-04-validator.md` §Validator interface gives it, when the suite runs, then it has one named test per
  case of `plans/feature-12-languages.md` §Languages interface row `language`: a Hindi paragraph holding "This is a very
  important step." fails naming that sentence with `script: 'Latn'`; the same sentence inside “ ”, " ", ‘ ’, « », ( ) or
  [ ] passes; `कहिए: "How are you?"` passes (known-issues-f12 m11); a table cell holding it passes; a Hindi sentence
  with one English term or a bracketed term passes (feature-12 AC15); a Devanagari sentence of 3 or more words in an
  English book fails with `script: 'Deva'`, and one Hindi word in English text passes (plan Risk 1); a Tamil sentence
  in a Hindi book fails with `script: 'Taml'`.
- [ ] AC2 — Given the fields the check never judges, then tests show that `cover.title`, `cover.subtitle`,
  `cover.author`, `copyrightPage`, `disclaimerPage` and `profile.topic` holding an English sentence in a Hindi book
  pass, and that a back-cover paragraph and an image caption holding one fail; each failure is
  `{partRef, check: 'language', detail: {sentences: [{path, index, script, text}]}}` with `index` in code points, and
  every call has exactly one `results` row `{check: 'language'}`.
- [ ] AC3 — Given the invariants, then they are asserted, not only shown by example: a Text in which every sentence has
  a word in the book's script never fails; removing a closed bracket or quotation span never turns a passing Text into
  a failing one; adding or removing digits, symbols or punctuation never changes the outcome; a span with no closing
  mark removes nothing; a 2-word English sentence in a Hindi book passes.
- [ ] AC4 — Given the fixtures, then they include the empty Text, a 300-page Premium Hindi Course book's content (the
  largest), malformed input (an unclosed quotation mark, a sentence ending in `।` with no space), and a realistic Hindi
  chapter in the shape `p6-f03-01`'s fake writes.
- [ ] AC5 — Given `p6-f04-11`'s code and no `language` check, when the suite runs, then every test fails with a message
  naming the missing `language` check or result, never an import error; the exact command and the expected failures
  are in the handoff log; no file outside `ebook-app/tests/f12-language` changes.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/test-writer.md` | role |
| `factory/standards/definition-of-done.md` §Code — a test-first card | the gate |
| `factory/standards/design-principles.md` §Tests first | rules the tests are reviewed against |
| `projects/ebook-generator/plans/feature-12-languages.md` §Languages interface (row `language`), §Risks (rows 1, 2, 16) | the rule the tests pin |
| `projects/ebook-generator/plans/feature-04-validator.md` §Validator interface (rows `freeChecks`, `characters`) | the call, `ctx`, `results` |
| `projects/ebook-generator/specs/features/feature-12-languages.md` §Acceptance criteria (AC15, AC22, AC22a) | the behaviour |
| `projects/ebook-generator/architecture/book-schema.json` `$defs` `BookContent`, `Cover`, `BackCover`, `Language` | the content the fixtures build |
| `projects/ebook-generator/board/todo/p6-f03-01-write-course-book.md` §Acceptance criteria (AC1) | the fake's Hindi running text |
| `projects/ebook-generator/specs/features/known-issues-f12.md` whole | by the rule (the feature planned); m11 is AC1 |
| `projects/ebook-generator/specs/features/known-issues-f04.md` §p5-03-plan-f04-validator.f2-never-shown-not-pictographic round 2, findings 1-5 | finding 2 is why this check exists (plan Risk 1) |
| `projects/ebook-generator/specs/features/known-issues-f01.md` §p5-07-plan-f01-accounts.f1-resend-not-counted-yet round 2, findings 1-3 | by the rule (tagged `tests`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f08.md` §p5-06-plan-f08-library round 1, findings 1-14 | by the rule (tagged `tests`); accounted in the plan |

Known-issues lists by the rule for `tests/f12-language` (re-run 2026-12-29): the four above.

## Out of scope

- The check itself → `p6-f12-02-book-text-in-its-language`. A user's edit (AC24's warning) → feature 07's plan.
- Hindi and Marathi told apart → out of scope (feature-12, owner-delegated, plan Risk 10).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high` (not payment, refund or deletion code: HANDOFF §Decisions 2026-12-28). Author: `test-writer`, Sonnet 5.5 at `medium` (tests, HANDOFF §Decisions 2026-12-27).
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: written by `p5-08-plan-f12-languages` (plan `plans/feature-12-languages.md`). Not claimed.
