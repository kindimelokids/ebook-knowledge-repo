---
id: p6-f04-11-characters-show
title: "Fail a part holding a character its book language cannot show, in English and Hindi"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/modules/validator, ebook-app/src/modules/languages]
depends_on: [p6-f04-10-readability-calibration, p6-f11-09-admin-billing-country]
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p6-f04-11-characters-show — The characters check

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

`languages.badChars(text, lang)` names each character outside the book language's showable set, and the `characters` free check runs it on every text of the version, failing the part that holds one (feature-04 AC15, F12), so that part is regenerated like any failing part. The sets for English and Hindi are named here; the other seven come with their launch (`p5-08`), and the course theme's fonts drawing every character of the two sets is a `layout` font test (plan Risk 4).

## Why these dependencies

`p6-f04-10` is the card before this one on `validator`. `p6-f11-09` is the last open card on `languages`: it follows `p6-f09-10` and every other card that edits it (plan Risk 10).

## Acceptance criteria

- [ ] AC1 — Given a part with an emoji, a control character, or a script other than the book's (Tamil letters in a Hindi book), when `freeChecks` runs, then it fails `characters` naming the part and each character with its index (feature-04 AC15).
- [ ] AC2 — Given `languages.badChars`, then English's set is Latin letters, digits 0-9, common punctuation and typographic quotes and dashes, and Hindi's is the Devanagari block, `।` `॥`, digits 0-9, the same punctuation and Latin letters (set-apart English, feature-12 AC22a), each named in `languages` (known-issues-f12 m5).
- [ ] AC3 — Given English and Hindi fixtures from `p6-f03-01`, then every check passes.
- [ ] AC4 — Given the check's answer, then the failing `partRef` is the part as `book-model` names it, so `p6-f03-11`'s loop regenerates that part (feature-04 AC18).
- [ ] AC5 — Given the tests, then they include text at the edges of each set (the first and last Devanagari code points, a zero-width joiner in a conjunct).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Determinism over cleverness | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-04-validator.md` §Validator interface (rows `freeChecks`, `languages.badChars`), §Risks (row 4) | the calls and the split with `p5-08` |
| `projects/ebook-generator/specs/features/feature-04-validator.md` §B. Free checks (AC15) | the behaviour |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `validator`, `languages`) | interfaces |
| `projects/ebook-generator/specs/features/known-issues-f04.md` whole | by the rule (its header names `validator`); accounted in the plan |
| `projects/ebook-generator/adr/known-issues-adr.md` §1, §2, §4, §6 | by the rule (tagged `validator`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f03.md` §4, §6 | by the rule (tagged `validator`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f12.md` whole | by the rule (its header names `languages`); AC2 is m5 |
| `projects/ebook-generator/specs/features/known-issues-f02.md` §p5-01-plan-f02-order round 1, findings 4-7 | by the rule (tagged `languages`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f09.md` §p5-05-plan-f09-payments round 2, findings 11-15 | by the rule (tagged `languages`); accounted in the plan |

Known-issues lists by the rule for `validator`, `languages` (re-run 2026-12-29): the six above.

## Out of scope

- Wrongly joined letters (shaping), AI-written native digits, characters an edit may hold → feature 12 (`p5-08`).
- The other seven languages → feature 12's launches.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high` (not payment, refund or deletion code: HANDOFF §Decisions 2026-12-28). Author: `implementer`, Sonnet 5.5 at `medium` (app code, HANDOFF §Decisions 2026-12-27, 2026-12-28).
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: written by `p5-03-plan-f04-validator` (plan `plans/feature-04-validator.md`). Not claimed.
