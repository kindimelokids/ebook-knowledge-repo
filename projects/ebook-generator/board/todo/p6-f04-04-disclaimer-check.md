---
id: p6-f04-04-disclaimer-check
title: "Fail a version whose disclaimer page is missing, unwanted, or worded otherwise than the order's wording"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/modules/validator]
depends_on: [p6-f04-03-disclaimer-tests, p6-f04-01-dated-disclaimer-wording, p6-f03-07-ai-judge]
milestone: M3
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p6-f04-04-disclaimer-check — The disclaimer page check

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

`validator.freeChecks` gains its `ctx` argument and its `results` (plan §Validator interface) and the `disclaimer` check: from the profile's tick, confirmation and topic-check kinds and the judged kinds the caller passes, it works out whether the version must carry the page, with which kinds and why, and compares every wording with `content-policy.disclaimer(kind, language, orderedAt)` (feature-04 AC12, AC23 to AC26, D2).

## Why these dependencies

`p6-f04-03` holds its failing tests (G1). `p6-f04-01` gives the dated wording. `p6-f03-07` is the last open card on `validator`.

## Acceptance criteria

- [ ] AC1 — Given `p6-f04-03`'s group G1, when this card ends, then each of its tests passes, unchanged.
- [ ] AC2 — Given `freeChecks(content, pageCounts, overflows, ctx)`, then it returns `results` with one row per check (`passed`, `failed` or `not-checked`) beside f03's `failures`, and a call without `ctx` gives the same `failures` as before this card for every check `p6-f03-06` added (plan §Validator interface).
- [ ] AC3 — Given `ctx.judgedKinds` (the kinds of the content as delivered, feature-04 D7), then the expected page follows the plan's disclaimer rule exactly, and a version breaking it fails `partRef: 'disclaimerPage'` with `detail` `{missing}`, `{unexpected}`, `{kinds: {expected, found}}` or `{wording: kind}`.
- [ ] AC4 — Given `content-policy.disclaimer` answering `no-wording` for a kind the version needs, then the call is `{passed: false, unavailable: true, reason}`, never a pass (feature-04 AC21).
- [ ] AC5 — Given the report, then it is stored in `validator_reports` as `p6-f03-06` stores it, `results` included.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Determinism over cleverness | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-04-validator.md` §Phase table, §Validator interface (rows `freeChecks`, disclaimer rule) | the exact call and rule |
| `projects/ebook-generator/specs/features/feature-04-validator.md` §B. Free checks (AC12), §E. Disclaimer page, §Open questions (D2, D7) | the behaviour |
| `projects/ebook-generator/board/done/p6-f03-06-free-checks-decide.md` §Acceptance criteria | the call this card extends |
| `projects/ebook-generator/architecture/book-schema.json` `$defs` `Profile`, `DisclaimerPage`, `DisclaimerMatchesOrder` (read with a line limit) | the fields read |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `validator`, `content-policy`), §Allowed calls (row `validator`) | interfaces, allowed calls |
| `projects/ebook-generator/specs/features/known-issues-f04.md` whole | by the rule (its header names `validator`; §p5-03-plan-f04-validator rounds 1 and 2 included); accounted in the plan |
| `projects/ebook-generator/adr/known-issues-adr.md` §1, §2, §4, §6 | by the rule (tagged `validator`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f03.md` §4, §6 | by the rule (tagged `validator`); accounted in the plan |

Known-issues lists by the rule for `validator` (re-run 2026-12-29): the three above.

## Out of scope

- Putting the page in the book → `p6-f04-05`. Later versions keeping every kind any version had → `library` rule 6 (`p5-06`, F7).
- Other free checks → `p6-f04-06`, `-08`, `-09`, `-11`.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high` (not payment, refund or deletion code: HANDOFF §Decisions 2026-12-28). Author: `implementer`, Sonnet 5.5 at `medium` (app code, HANDOFF §Decisions 2026-12-27, 2026-12-28).
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: written by `p5-03-plan-f04-validator` (plan `plans/feature-04-validator.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator edit 2026-12-29 (p5-11 round 1, High 2): Files to load names this upstream card in `board/done/`, not `board/todo/` (`p6-f03-06`; each is upstream, so it is in `done/` when this card can be claimed). No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb (architect, `p6-f02-map-sync-2` round 1 High 1; coordinator decision 2026-12-29, owner-delegated: fail closed): every `validator.freeChecks` call this card makes or tests must pass `ctx.createdAt`, the `Version.createdAt` the version will carry (required; missing or malformed, the `schema` check fails, never `not-checked`) (map rows `validator`, `library`; choices A24; known-issues-architecture-part2.md open item 3). No criterion changed here; the coordinator brings the AC text level.
