---
id: p6-f04-07-version-validation-record
title: "Keep with each version its full validation record, and with a failed attempt which check each part failed"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/modules/generation]
depends_on: [p6-f04-05-disclaimer-page-added, p6-f04-09-template-check]
milestone: C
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

The check record `generation` passes to `library.addVersion` becomes the plan's `ValidationRecord`: each check's result, the AI judge's four scores and kinds per chapter, each picture's result, the regenerations each part used, the kinds found, the disclaimer page added and why, and any finding on a book confirmed not sensitive (feature-04 AC28, AC25). A failed attempt keeps which check each failing part failed (AC22), and a `template` failure (`page:<n>`) is not regenerated: the attempt fails (D10). Screens read it (`p6-f04-12`, `p5-06`).

## Why these dependencies

`p6-f04-05` is the card before this one on `generation`, and sets the disclaimer fields. `p6-f04-09` builds the last check the record names before this card (`template`, after `readability` in `p6-f04-08` and the named checks in `p6-f04-06`), so AC3 and AC4 test real checks, never rows faked inside `generation` (plan Risk 13). B's `p6-f05-09` is upstream through `p6-f04-05` → `p6-f03-12` → `p6-f03-11`.

## Acceptance criteria

- [ ] AC1 — Given a passing attempt, when it saves, then the version's check record is exactly the plan's `ValidationRecord` and `library.version(id)` returns it (feature-04 AC28).
- [ ] AC2 — Given a part regenerated once and another twice, then `regenerations` says 1 and 2 for them and 0 for every other part; a fit change counts as one (feature-04 AC18, AC19).
- [ ] AC3 — Given an attempt that fails, then `generation_attempts` keeps its last report's failures `[{partRef, check, detail}]`, and nothing of it is in the library (feature-04 AC22; f03-11 AC5); given a `template` failure `page:<n>` from `p6-f04-09`'s check (a screen PDF rendered with a font swapped, as 09 AC2), then no part is regenerated and the attempt fails with that failure kept (feature-04 D10, AC20).
- [ ] AC4 — Given a pair with no row in `validator_readability_limits` (`p6-f04-08`), and the screen bytes of `p6-f03-08`'s render fake (`template` `not-checked`, `p6-f04-09` AC4), then the record shows `readability` and `template` as `not-checked`, never `passed`; pictures marked `standIn` show `skipped: stand-in` (ADR 0005 Decision 7).
- [ ] AC5 — Given a confirmed-not-sensitive book whose judge found a kind, then `confirmedNotFindings` lists it and `disclaimer` is null (AC25).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Determinism over cleverness | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-04-validator.md` §Validator interface (rows `ValidationRecord`, failed attempt) | the exact record |
| `projects/ebook-generator/specs/features/feature-04-validator.md` §D. Regeneration and attempts (AC18, AC19, AC22), §F. Success and record (AC28) | the behaviour |
| `projects/ebook-generator/board/done/p6-f03-11-save-only-a-passing-book.md` §Acceptance criteria (AC3) | the save this card extends |
| `projects/ebook-generator/board/done/p6-f04-09-template-check.md` §Acceptance criteria (AC2, AC4) | what makes `template` fail or answer `not-checked` |
| `projects/ebook-generator/specs/features/feature-04-validator.md` §Open questions (D10) | a template difference fails the attempt |
| `projects/ebook-generator/adr/0005-image-ai.md` §Decision (7) | stand-in pictures |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `generation`, `library`), §Rules every module keeps (6) | the version's check record |
| `projects/ebook-generator/specs/features/known-issues-f04.md` INDEX only | the feature's list; every entry is accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f04.md` §p5-03-plan-f04-validator round 1, findings 4-13 | by the rule (tagged `generation`, `app`, `orders`, `notifications`); the plan's review findings left open, accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f04.md` §p5-03-plan-f04-validator round 2, findings 3-6 | by the rule (tagged `generation`, `orders`, `notifications`, `languages`, `layout`); the plan's round 2 findings left open, accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f03.md` whole | by the rule (its header names `generation`); accounted in the plan |
| `projects/ebook-generator/adr/known-issues-adr.md` §1, §3, §5 | by the rule (tagged `generation`); accounted in the plan |
| `projects/ebook-generator/prototypes/ai-cost/known-issues-ai-cost.md` whole | by the rule (its header names the generation module); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f02.md` §p5-01-plan-f02-order round 1, findings 4-7 | by the rule (tagged `generation`); accounted in the plan |

Known-issues lists by the rule for `generation` (re-run 2026-12-29): the six above.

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
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: re-cut by `p5-03`'s round 1 fix (High 2): now depends on `p6-f04-09` so AC4 tests real `readability` and `template` rows; AC3 takes the `page:<n>` failure from `p6-f04-05`; id kept (`p6-f05-09` depends on it). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator edit 2026-12-29 (p5-11 round 1, High 2): Files to load names these 2 upstream cards in `board/done/`, not `board/todo/` (`p6-f03-11`, `p6-f04-09`; each is upstream, so it is in `done/` when this card can be claimed). No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb (architect, `p6-f02-map-sync-2` round 1 High 1; coordinator decision 2026-12-29, owner-delegated: fail closed): every `library.addVersion` call this card makes or tests passes `{originRef, createdAt}`, stored as `Version.createdAt`, never stamped by `library` (map rows `validator`, `library`; choices A24; known-issues-architecture-part2.md open item 3). No criterion changed here; the coordinator brings the AC text level.
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73 (planner, `p5-reorder-milestones-b-to-e`): depends_on += `p6-f05-09` (the card before it on `generation`; it used to wait on this card). Why rewritten; no criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73 (planner, `p5-reorder-milestones-b-to-e` round 2): depends_on: `p6-f05-09` dropped (upstream through `p6-f03-11`). Why rewritten; no criterion changed.
