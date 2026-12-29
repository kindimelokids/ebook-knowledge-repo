---
id: p6-f04-10-readability-calibration
title: "Derive a reader level and language's readability limits from judged chapters, with AC30's stop and record"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/modules/validator, ebook-app/package.json]
depends_on: [p6-f04-09-template-check]
milestone: M3
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p6-f04-10-readability-calibration — Readability calibration runner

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

`validator.calibrate({level, lang}, {spend, maxPerKind: 20, target: 5}, costRef)` writes at-level chapters and harder ones (written for the next level up; for expert, over-dense on purpose) through `ai-text`'s `write` purpose, scores them with the AI judge, and stops at 5 hits or 20 of a kind (feature-04 AC30). It derives the pair's limits as D9 says, records every run, and keeps limits only when D9's test passes. `npm run calibrate:readability` runs it; without `--spend` it only estimates. Built and tested on fakes; the paid run is the owner's (plan Risk 5).

## Why these dependencies

`p6-f04-09` is the card before this one on `validator` and on `ebook-app/package.json`.

## Acceptance criteria

- [ ] AC1 — Given the judge fake scoring chosen chapters, when `calibrate` runs, then it writes at-level chapters until 5 score 4 or more and harder ones until 5 score 2 or less, at most 20 of each, and records per pair how many of each were written and how many scored as hoped in `validator_calibrations`, made by `validator`'s migration (feature-04 AC30).
- [ ] AC2 — Given 5 and 5 hits, then each limit is the 90th percentile of the at-level hits' measures (`p6-f04-08`'s measure), and they are written to `validator_readability_limits` only if 90% of the harder hits exceed one of them; else no limits, with the reason recorded (D9).
- [ ] AC3 — Given 20 of a kind without 5 hits, then the pair gets no limits, the record says so, and `readability` stays `not-checked` for it (AC30, AC11).
- [ ] AC4 — Given `npm run calibrate:readability -- --lang hi --level child` without `--spend`, then it prints the number of calls and an estimated cost in ₹ at peak and makes no provider call; with `--spend` it runs on the setting's provider, and its usage is metered against `costRef` (ADR 0004 §Settings; the key never printed).
- [ ] AC5 — Given expert, then the harder chapters are written over-dense on purpose (very long sentences, heavy jargon), as SPEC §Left to Phase 4 says.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Determinism over cleverness | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-04-validator.md` §Validator interface (row `calibrate`), §Risks (row 5) | the call, the command, why the run waits |
| `projects/ebook-generator/specs/features/feature-04-validator.md` §G. Readability limits (AC30), §Open questions (D8, D9) | the stop, the record, the derivation |
| `projects/ebook-generator/specs/SPEC.md` §Left to Phase 4 (readability row) | the 90% targets |
| `projects/ebook-generator/adr/0004-text-ai.md` §Decision (4, 6), §Settings | purposes, schema mode, settings |
| `projects/ebook-generator/architecture/cost-model.md` §Text per book, per tier and type | the estimate |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `validator`, `ai-text`), §Allowed calls (row `validator`) | the calls |
| `projects/ebook-generator/specs/features/known-issues-f04.md` whole | by the rule (its header names `validator`; §p5-03-plan-f04-validator rounds 1 and 2 included); accounted in the plan |
| `projects/ebook-generator/adr/known-issues-adr.md` §1, §2, §4, §6 | by the rule (tagged `validator`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f03.md` §4, §6 | by the rule (tagged `validator`); accounted in the plan |

Known-issues lists by the rule for `validator` (re-run 2026-12-29): the three above.

## Out of scope

- The paid run for English and Hindi → the owner, before launch (plan Risk 5).
- Other languages → feature 12's launches.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high` (not payment, refund or deletion code: HANDOFF §Decisions 2026-12-28). Author: `implementer`, Sonnet 5.5 at `medium` (app code, HANDOFF §Decisions 2026-12-27, 2026-12-28).
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: written by `p5-03-plan-f04-validator` (plan `plans/feature-04-validator.md`). Not claimed.
