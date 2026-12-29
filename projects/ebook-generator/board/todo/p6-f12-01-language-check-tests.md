---
id: p6-f12-01-language-check-tests
title: "Failing tests: which sentences of generated text are in another script than the book's, and what counts as set apart"
phase: 6
agent: test-writer
reviewer: reviewer-code
status: todo
modules: [ebook-app/tests/f12-language]
depends_on: [p6-f04-11-characters-show]
milestone: M3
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
whose prose holds a whole sentence in another script than the book's fails (feature-12 AC22, as edited by
`p5-08`), while formulas, code, names, acronyms, units and lists pass, and English set apart in quotation marks,
brackets or a table passes (AC22a). The invariants are not obvious (which elements are judged, how spans are masked,
what a sentence and a counting word are), so they are written first.
Only `p6-f12-02-book-text-in-its-language` must pass G1, and G1 needs only 02's code and earlier cards'.

## Why these dependencies

`p6-f04-11-characters-show` is the last card that changes `validator.freeChecks` before 02 (the chain `p6-f03-06` …
`p6-f04-11`), so the call, its `ctx` and its `results` rows are final when these tests are written to them.

## Acceptance criteria

- [ ] AC1 — Given content built with `book-model`'s types and `validator.freeChecks(content, pageCounts, overflows, ctx)`
  as `plans/feature-04-validator.md` §Validator interface gives it, when the suite runs, then each Text below, as a
  section paragraph, has its own named test, in a Hindi (`Deva`) and an English (`Latn`) book. **Pass in both**: `y = mx + c`,
  `x + y + z = 10`, `(a + b)² = a² + 2ab + b²`, `Hyper Text Markup Language`, `pip install numpy pandas`,
  `HTML, CSS, JavaScript`, `10 kg, 5 km, 3 cm`, `DNA RNA ATP`, `Clean Code by Robert Martin`, `α + β + γ = 180°`, each also
  ended with `.` except the command; the code line `"name = input("Enter your name: ")"` and `“name = input("Enter your name: ")”`.
  **Pass in Hindi**: `कहिए: "How are you?"`; "This is a very important step." inside “ ”, ( ), « » or ‘ ’; `कंप्यूटर
  (Computer) एक मशीन है।`; `हम Python में कोड लिखते हैं।`; `It is.`. **Fail in Hindi with `Latn`**: `यह एक अध्याय है। This
  is a very important step. आगे बढ़ें।`; `वह 5" स्क्रीन है। This phone is very cheap. "अच्छा"`; `This is a very important
  step.यह है।`; `यह है।This is a very important step.`. **English book**: `राम घर जाता है।` fails with `Deva`, `The word
  नमस्ते means hello.` passes; **Hindi book**: `இது ஒரு நல்ல புத்தகம்.` fails with `Taml` (plan Risks 1, 21).
- [ ] AC2 — Given the elements of plan §Languages interface row `language` step (0), then an English sentence in a
  Hindi book fails in each judged element (a back-cover paragraph, a callout, an MCQ explanation, a picture page) and
  passes in each element never judged (`cover.title`, `cover.author`, `profile.topic`, `disclaimerPage`, a section
  heading, a list item, a checklist item, a table cell, an MCQ option, a figure caption); each failure is
  `{partRef, check: 'language', detail: {sentences: [{path, index, length, script, text}]}}` where `text` equals the
  original Text's code points `index` to `index + length` (round 1 finding 14), and every call has exactly one
  `results` row `{check: 'language'}`.
- [ ] AC3 — Given the invariants, then property tests assert them over generated Texts: a sentence with a letter of the
  book's script outside every masked span never fails; a Text with no `.` `?` `!` `।` `॥` `…` never fails; a Text holding
  no `”` wrapped in “ ” never fails; a sentence with fewer than 3 counting words never fails; an element never judged
  never fails, whatever it holds; every reported `text` ends with a terminator and starts at `index`.
- [ ] AC4 — Given the fixtures, then they include the empty Text, a 300-page Premium Hindi Course book's content (the
  largest), malformed input with its expected result (`He said "this is wrong. यह गलत है।`, an unclosed quote, fails
  with `Latn`: an unclosed mark masks nothing; `“यह” is a very good book.` fails with `Latn`: masked letters do not count),
  and a realistic Hindi maths chapter (formulas, units, acronyms, quoted code) in the shape `p6-f03-01`'s fake writes,
  which passes.
- [ ] AC5 — Given `p6-f04-11`'s code and no `language` check, when the suite runs, then every test fails with a message
  naming the missing `language` check or result, never an import error; the exact command and the expected failures
  are in the handoff log; no file outside `ebook-app/tests/f12-language` changes.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/test-writer.md` | role |
| `factory/standards/definition-of-done.md` §Code — a test-first card | the gate |
| `factory/standards/design-principles.md` §Tests first | rules the tests are reviewed against |
| `projects/ebook-generator/plans/feature-12-languages.md` §Languages interface (row `language`), §Risks (rows 1, 2, 16, 21) | the rule the tests pin |
| `projects/ebook-generator/plans/feature-04-validator.md` §Validator interface (rows `freeChecks`, `characters`) | the call, `ctx`, `results` |
| `projects/ebook-generator/specs/features/feature-12-languages.md` §Acceptance criteria (AC15, AC22, AC22a) | the behaviour |
| `projects/ebook-generator/architecture/book-schema.json` `$defs` `BookContent`, `Cover`, `BackCover`, `Language` | the content the fixtures build |
| `projects/ebook-generator/board/done/p6-f03-01-write-course-book.md` §Acceptance criteria (AC1) | the fake's Hindi running text |
| `projects/ebook-generator/specs/features/known-issues-f12.md` whole | by the rule (the feature planned); m11 is AC1; its §p5-08-plan-f12-languages round 2, findings 1-7 (tagged `tests`, `validator`) added 2026-12-29 by the coordinator's loading edit |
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
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: coordinator-delegated loading edit after `p5-08-plan-f12-languages` round 2 (PASS): Files to load now names known-issues-f12 §p5-08-plan-f12-languages round 2, findings 1-7 in its whole-list row.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator edit 2026-12-29 (p5-11 round 1, High 2): Files to load names this upstream card in `board/done/`, not `board/todo/` (`p6-f03-01`; each is upstream, so it is in `done/` when this card can be claimed). No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb (architect, `p6-f02-map-sync-2` round 1 High 1; coordinator decision 2026-12-29, owner-delegated: fail closed): every `validator.freeChecks` call this card makes or tests must pass `ctx.createdAt`, the `Version.createdAt` the version will carry (required; missing or malformed, the `schema` check fails, never `not-checked`) (map rows `validator`, `library`; choices A24; known-issues-architecture-part2.md open item 3). No criterion changed here; the coordinator brings the AC text level.
