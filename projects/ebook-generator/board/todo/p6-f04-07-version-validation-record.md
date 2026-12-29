---
id: p6-f04-07-version-validation-record
title: "Keep with each version its full validation record, and with a failed attempt which check each part failed"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/modules/generation]
depends_on: [p6-f04-05-disclaimer-page-added]
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p6-f04-07-version-validation-record — The validation record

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

The check record `generation` passes to `library.addVersion` becomes the plan's `ValidationRecord`: each check's result, the AI judge's four scores and kinds per chapter, each picture's result, the regenerations each part used, the kinds found, the disclaimer page added and why, and any finding on a book confirmed not sensitive (feature-04 AC28, AC25). A failed attempt keeps which check each failing part failed (AC22). Screens read it (`p6-f04-12`, `p5-06`).

## Why these dependencies

`p6-f04-05` is the card before this one on `generation`, and sets the disclaimer fields.

## Acceptance criteria

- [ ] AC1 — Given a passing attempt, when it saves, then the version's check record is exactly the plan's `ValidationRecord` and `library.version(id)` returns it (feature-04 AC28).
- [ ] AC2 — Given a part regenerated once and another twice, then `regenerations` says 1 and 2 for them and 0 for every other part; a fit change counts as one (feature-04 AC18, AC19).
- [ ] AC3 — Given an attempt that fails, then `generation_attempts` keeps its last report's failures `[{partRef, check, detail}]`, and nothing of it is in the library (feature-04 AC22; f03-11 AC5).
- [ ] AC4 — Given a pair with no readability limits or no screen file, then the record shows `readability` or `template` as `not-checked`, never `passed`; pictures marked `standIn` show `skipped: stand-in` (ADR 0005 Decision 7).
- [ ] AC5 — Given a confirmed-not-sensitive book whose judge found a kind, then `confirmedNotFindings` lists it and `disclaimer` is null (AC25).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Determinism over cleverness | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-04-validator.md` §Validator interface (rows `ValidationRecord`, failed attempt) | the exact record |
| `projects/ebook-generator/specs/features/feature-04-validator.md` §D. Regeneration and attempts (AC18, AC19, AC22), §F. Success and record (AC28) | the behaviour |
| `projects/ebook-generator/board/todo/p6-f03-11-save-only-a-passing-book.md` §Acceptance criteria (AC3) | the save this card extends |
| `projects/ebook-generator/adr/0005-image-ai.md` §Decision (7) | stand-in pictures |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `generation`, `library`), §Rules every module keeps (6) | the version's check record |
| `projects/ebook-generator/specs/features/known-issues-f04.md` INDEX only | the feature's list; every entry is accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f03.md` whole | by the rule (its header names `generation`); accounted in the plan |
| `projects/ebook-generator/adr/known-issues-adr.md` §1, §3, §5 | by the rule (tagged `generation`); accounted in the plan |
| `projects/ebook-generator/prototypes/ai-cost/known-issues-ai-cost.md` whole | by the rule (its header names the generation module); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f02.md` §p5-01-plan-f02-order round 1, findings 4-7 | by the rule (tagged `generation`); accounted in the plan |

Known-issues lists by the rule for `generation` (re-run 2026-12-29): the four above.

## Out of scope

- Showing it → `p6-f04-12` (progress page, notice), `p5-06` (book page A12), feature 11 later (admin B15).
- `validator.reports(filter)` for the admin → feature 11's later slice.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high` (not payment, refund or deletion code: HANDOFF §Decisions 2026-12-28). Author: `implementer`, Sonnet 5.5 at `medium` (app code, HANDOFF §Decisions 2026-12-27, 2026-12-28).
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: written by `p5-03-plan-f04-validator` (plan `plans/feature-04-validator.md`). Not claimed.
