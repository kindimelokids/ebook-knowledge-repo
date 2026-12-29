---
id: p6-f04-08-readability-check
title: "Check each chapter's sentence and word length against its reader level and language's limits, English and Hindi"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/modules/validator]
depends_on: [p6-f04-06-named-content-checks]
milestone: M3
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p6-f04-08-readability-check — The readability check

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

The `readability` free check measures each chapter's running text as feature-04 D8 says (mean words per sentence, mean letters per word, letters as grapheme clusters; sentences end at `.` `?` `!` and Hindi's `।` `॥`) and compares it with the limits for the book's reader level and language in `validator_readability_limits`. A pair with no limits is recorded as not checked, never passed or failed (AC11); until the calibration run (plan Risk 5) every pair is.

## Why these dependencies

`p6-f04-06` is the card before this one on `validator`.

## Acceptance criteria

- [ ] AC1 — Given `validator`'s own migration, then `validator_readability_limits` holds `{level, lang, maxWordsPerSentence, maxLettersPerWord, calibrationId}` and no rows (plan §Validator interface).
- [ ] AC2 — Given English chapters with known counts (fixtures with long and short sentences) and limits for their pair, when `freeChecks` runs, then a chapter over either limit fails `readability` naming it, with its two measures and the limits in `detail`, and one within both passes (feature-04 AC11, D8).
- [ ] AC3 — Given a Hindi chapter, then a sentence ends at `।` or `॥`, and a word's letters are counted as grapheme clusters, so `क्षत्रिय` is 4 letters and not 8 code points.
- [ ] AC4 — Given a pair with no row, then each chapter's `readability` result is `not-checked` and nothing fails (AC11, AC30).
- [ ] AC5 — Given a chapter, then only its running text is measured (intro, section paragraphs, callouts, summary, tips, QnA model answers), never headings, MCQ options, worksheet labels or checklist lines (D8).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Determinism over cleverness | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-04-validator.md` §Validator interface (rows `freeChecks`, `calibrate`), §Risks (row 5) | the table and why it starts empty |
| `projects/ebook-generator/specs/features/feature-04-validator.md` §B. Free checks (AC11), §G. Readability limits, §Open questions (D8) | the behaviour and the measure |
| `projects/ebook-generator/specs/SPEC.md` §Left to Phase 4 (readability row), §Non-functional requirements (N6) | how the limits are set |
| `projects/ebook-generator/architecture/book-schema.json` `$defs` `CourseBody` (read with a line limit) | which fields are running text |
| `projects/ebook-generator/architecture/module-map.md` §Modules (row `validator`) | interface, owned tables |
| `projects/ebook-generator/specs/features/known-issues-f04.md` whole | by the rule (its header names `validator`; §p5-03-plan-f04-validator rounds 1 and 2 included); accounted in the plan |
| `projects/ebook-generator/adr/known-issues-adr.md` §1, §2, §4, §6 | by the rule (tagged `validator`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f03.md` §4, §6 | by the rule (tagged `validator`); accounted in the plan |

Known-issues lists by the rule for `validator` (re-run 2026-12-29): the three above.

## Out of scope

- Making limits → `p6-f04-10`. The other seven languages → feature 12's launches (`p5-08`).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high` (not payment, refund or deletion code: HANDOFF §Decisions 2026-12-28). Author: `implementer`, Sonnet 5.5 at `medium` (app code, HANDOFF §Decisions 2026-12-27, 2026-12-28).
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: written by `p5-03-plan-f04-validator` (plan `plans/feature-04-validator.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb (architect, `p6-f02-map-sync-2` round 1 High 1; coordinator decision 2026-12-29, owner-delegated: fail closed): every `validator.freeChecks` call this card makes or tests must pass `ctx.createdAt`, the `Version.createdAt` the version will carry (required; missing or malformed, the `schema` check fails, never `not-checked`) (map rows `validator`, `library`; choices A24; known-issues-architecture-part2.md open item 3). No criterion changed here; the coordinator brings the AC text level.
