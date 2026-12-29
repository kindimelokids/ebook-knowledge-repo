---
id: p6-f03-08-attempt-policy-tests
title: "Write failing tests for an order job's attempts, deadlines, events and save"
phase: 6
agent: test-writer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/tests/f03-generation]
depends_on: [p6-f02-07-per-book-payment]
milestone: M2
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-747442ec
claimed_at: 2026-12-29T23:42:33+0530
branch: card/p6-f03-08-attempt-policy-tests
created: 2026-12-29
---

# p6-f03-08-attempt-policy-tests — Write failing tests for an order job's attempts, deadlines, events and save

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

A test-first card: a failing suite in `ebook-app/tests/f03-generation/` for `generation`'s save of a passing book and its attempts to the caller's policy (cards `p6-f03-11` and `p6-f03-12`), before they exist. Timers, a duplicate run after a Mac sleep and "delivered or ended, never both" are not obvious, so they come first. Written against plan §Generation interface, the payloads `p6-f02-13` reads too.

## Why these dependencies

`p6-f02-07-per-book-payment` creates `jobs` and its fakes, which the suite drives.

## Acceptance criteria

- [ ] AC1 — Given the criteria of `p6-f03-11` and `p6-f03-12`, when the suite runs, then each has a test named after it, and each fails with a message naming the missing behaviour, not an import error.
- [ ] AC2 — Given the invariants, then the suite states and asserts them: at most `maxAttempts` attempts; exactly one of `JobSucceeded` or `JobEnded` per job, each published under the job's lock while it runs, an end sealing the job's saves first (plan Risk 3); `JobLate` at most once and never after either; no attempt starts and no version is kept after an end or `stop`: a later save answers `sealed` and keeps nothing (feature-03 AC15, AC17, D6); a version exists only for a succeeded job; each event carries exactly the fields of plan §Generation interface.
- [ ] AC3 — Given fixtures with an injected clock for the attempts, `endAt` a few seconds from the database's clock for the save cases (the timer is the only clock), and the writer, image, render (its bytes not a PDF, or a PDF with no text, so `template` is `not-checked`: `plans/feature-04-validator.md` Risk 12) and judge fakes (passes on attempt 1 at 10 minutes; passes on attempt 3 at 31 minutes; all 4 fail by 20 minutes; still running at 24 hours; a version kept just before the `endAt` timer's seal: delivered; the seal first: the save answers `sealed`, refunded; a save step resumed past the mark: the kept version or `sealed`, as the end recorded; `stop` during a save: `succeeded` or `stopped`, never both; a chapter failing the judge 3 times; a book still outside N to N+2 at the fit limit), when the suite runs, then each ends as feature-03 AC6a, AC11, AC12, AC13, AC15 and AC17 say.
- [ ] AC4 — Given a `generation.attempts` job the monitor retries while its first run is still going (a Mac sleep, `known-issues-adr.md` §ADR 0002 round 1, finding 3), when both runs finish, then the suite expects one outcome: a made book gets `JobSucceeded` and never `JobEnded` (§ADR 0002 fix card .f1-retention-sweep, finding 1).
- [ ] AC5 — Given the finished suite, then the exact command to run it and the expected failures are in this card's handoff log.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/test-writer.md` | role |
| `factory/standards/definition-of-done.md` §Code — a test-first card | the gate |
| `projects/ebook-generator/plans/feature-03-generation.md` §Phase table, §Generation interface, §Risks row 3 | the cards and payloads under test; the one decider |
| `projects/ebook-generator/board/todo/p6-f03-11-save-only-a-passing-book.md` §Acceptance criteria | criteria to test |
| `projects/ebook-generator/board/todo/p6-f03-12-attempts-to-the-callers-policy.md` §Acceptance criteria | criteria to test |
| `projects/ebook-generator/specs/features/feature-03-generation.md` §Acceptance criteria, §Open questions (D2, D3, D6) | the behaviour |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `generation`, `jobs`); `projects/ebook-generator/architecture/module-map-choices.md` (A4) | the interfaces |
| `projects/ebook-generator/adr/0002-hosting-and-jobs.md` §Queues, capacity and the scheduler (row `generation.attempts`), §The core-first slice, traced | queues, restarts |
| `projects/ebook-generator/specs/features/known-issues-f03.md` INDEX only | every entry is accounted in the plan |
| `projects/ebook-generator/adr/known-issues-adr.md` §ADR 0002 round 1, findings 3-9; §ADR 0002 fix card .f1-retention-sweep, round 1, findings 1-6 | by the rule (`generation`); AC4 |
| `projects/ebook-generator/prototypes/ai-cost/known-issues-ai-cost.md` whole | by the rule (its header names the generation module); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f02.md` §p5-01-plan-f02-order round 1, findings 4-7 | by the rule (tagged `generation`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f03.md` §p5-02-plan-f03-generation.f2-fence-decides-outcome round 2, findings 1-5 | findings 1-3: test the overlapping seal/save interleaving, the timer's queue and bound, and a kept version with no success |

Known-issues lists by the rule for the suite's subject, `generation` (re-run 2026-12-29): the three above.

## Out of scope

- Making them pass → `p6-f03-11`, `p6-f03-12`. What `orders` does with the events → `p6-f02-13`'s suite.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `xhigh` (refund path: `JobEnded` decides an order's refund). Author: `test-writer`, Sonnet 5.5 at `high`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: written by `p5-02-plan-f03-generation` (plan `plans/feature-03-generation.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: p5-02 round 1, High 2: AC2 and AC3 follow feature-03 D6 revised (a save fenced at commit), agreeing with AC15 and `p6-f02-13`'s "not made at 24 hours: refunded".
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: `p5-02-plan-f03-generation.f2-fence-decides-outcome`: AC2 asserts one decider; AC3 adds the three cases and sets `endAt` by the database's clock (plan Risk 3).
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: `p5-02-plan-f03-generation.f2-fence-decides-outcome` round 1 fix: AC2, AC3 follow the seal (plan Risk 3 (g)).
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: coordinator's delegated edit (`p5-02-plan-f03-generation.f2-fence-decides-outcome` round 2): loads `known-issues-f03.md` §p5-02-plan-f03-generation.f2-fence-decides-outcome round 2, findings 1-5; Medium 2 (post-lock fresh read, tested by overlapping the seal and the save) and Medium 1 (which queue the `endAt` timer runs on, and its bound against AC15/Q9) must be settled by this card's author and reviewer.
- 2026-12-29 p5-10-pre-build-coordinator-edits: AC3: the render fake returns non-PDF or text-free bytes (`plans/feature-04-validator.md` Risk 12, coordinator note). No other criterion changed.
- 2026-12-29 coordinator: coordinator edit 2026-12-29 (p6-f02-map-sync round 1 finding 8): Files to load points the map's §Choices at `module-map-choices.md`, where A1-A21 moved. No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-747442ec: claimed.
