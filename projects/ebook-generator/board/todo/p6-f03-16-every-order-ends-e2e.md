---
id: p6-f03-16-every-order-ends-e2e
title: "Check end to end that every accepted order ends delivered or refunded, and a passing one in time"
phase: 6
agent: e2e-tester
reviewer: reviewer-code
status: todo
modules: [ebook-app/tests/f03-e2e]
depends_on: [p6-f03-worker-adapters, p6-f03-15-library-being-made, p6-f02-15-failed-order-refund, p6-f04-05-disclaimer-page-added, p6-f03-05a-render-hindi, p6-f01-06-sign-in-screens]
milestone: E
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p6-f03-16-every-order-ends-e2e — Every accepted order ends delivered or refunded, end to end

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

An end-to-end run on this Mac with the local stand-ins (the fake payment provider, placeholder pictures, email to the local log, DeepSeek or its fake by setting): from a paid order to the screen PDF in My Library, and the failure paths to a refund. It verifies feature-03 AC18 and the core part of AC6.

## Why these dependencies

`p6-f03-15`, My Library; `p6-f02-15`, the refund it checks; `p6-f04-05`, so a ticked order gets its disclaimer page instead of failing every attempt (`plans/feature-04-validator.md` Risk 7); `p6-f03-05a-render-hindi`, as AC2's Hindi order needs Hindi PDFs. `p6-f01-06-sign-in-screens`: the run comes after the stand-in user is switched off in local development and turns it back on with plan Risk 3's local setting (`p5-reorder-milestones-b-to-e` round 2).

## Acceptance criteria

- [ ] AC1 — Given accepted orders with an injected or accelerated clock, including some whose every attempt is forced to fail, one whose attempts never finish, one whose passing save is kept just before its 24-hour end is recorded and one whose save comes after it, when 24 hours have passed from each acceptance, then each has ended delivered or refunded, the kept one delivered and the later one refunded with no version kept (D6; plan Risk 3), none is running, and none waited for the user (feature-03 AC15, AC18; N4).
- [ ] AC2 — Given one English and one Hindi Course order of 24 pages on the DeepSeek setting (the owner's key read from `ebook-app/.env.local`, never printed), when they run on a real clock, then each is in My Library with a screen PDF of 24 to 26 pages and max(5, 1 + chapters) pictures, the cover and every chapter opener, then section pictures up to the seeded Basic count of 5 (`p6-f02-06` AC2; plan Risk 18), within 30 minutes of acceptance, its page showed each stage, and one ready notice was sent (AC1, AC6's screen-PDF part, AC8; N2).
- [ ] AC3 — Given an order made to pass only after the 30-minute mark, then one delay notice and then one ready notice were sent, and no refund was decided (AC12, AC13).
- [ ] AC4 — Given an order whose 4 attempts fail, then one refund was decided, one "could not be made" notice linking to the order's page was sent, My Library holds no book, version or file from it, and no ready notice was sent (AC15-AC17).
- [ ] AC5 — Given the run, then the commands, the clock used, and each order's outcome and times are in this card's handoff log.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/e2e-tester.md` | role |
| `factory/standards/definition-of-done.md` §End-to-end card | the gate |
| `projects/ebook-generator/plans/feature-03-generation.md` §Phase table, §Feature criteria covered, §Risks row 18 | what this run checks; how many pictures |
| `projects/ebook-generator/specs/features/feature-03-generation.md` §Acceptance criteria | the behaviour |
| `projects/ebook-generator/specs/SPEC.md` §Non-functional requirements (N2, N4) | the bounds |
| `projects/ebook-generator/adr/0002-hosting-and-jobs.md` §The core-first slice, traced | the processes run |
| `projects/ebook-generator/specs/features/known-issues-f03.md` INDEX only | every entry is accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f03.md` §p5-02-plan-f03-generation.f2-fence-decides-outcome round 2, findings 1-5 | finding 1: the `endAt` timer's queue and bound against AC15/Q9, for the save-at-the-mark orders |

Known-issues lists by the rule: the suite is no module of the map; none applies beyond the feature's list.

## Out of scope

- Print files, EPUBs, downloads → feature 08's plans. Previews, credits, account deletion → later features.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `e2e-tester`, Sonnet 5.5 at `medium`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: written by `p5-02-plan-f03-generation` (plan `plans/feature-03-generation.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: p5-02 round 1, Highs 1-2: AC1 adds the save at the mark (D6 revised); AC2 counts the catalog's images.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: `p5-02-plan-f03-generation.f1-image-count-per-chapter`: AC2 expects max(5, 1 + chapters) pictures, not a flat 5 (plan Risk 18 (c)).
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: `p5-02-plan-f03-generation.f2-fence-decides-outcome` edited on the coordinator's word: AC1's save at the mark, kept first delivered, after the end refunded (plan Risk 3 (g); feature-03 AC17).
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: coordinator's delegated edit (`p5-02-plan-f03-generation.f2-fence-decides-outcome` round 2): loads `known-issues-f03.md` §p5-02-plan-f03-generation.f2-fence-decides-outcome round 2, findings 1-5; Medium 1 (which queue the `endAt` timer runs on, and its bound against AC15/Q9) must be settled by this card's author and reviewer.
- 2026-12-29 p5-10-pre-build-coordinator-edits: AC4 "My Library holds nothing from it" → "holds no book, version or file from it" (`plans/feature-08-library.md` Risk 6; known-issues-f08 §4 finding 4): `p6-f08-06` lists the failed order as "refunded". `depends_on` gains `p6-f04-05` (f04 plan Risk 7, its option "add 05"; owner-delegated 2026-12-29: recommended option, no criterion text changes for it). No other criterion changed; the walk in p5-10's Pre-flight finds no cycle.
- 2026-12-29 coordinator: depends on `p6-f03-worker-adapters` (worker wiring, recut-05 round 2 finding 7).
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73 (planner, `p5-reorder-milestones-b-to-e`): depends_on += `p6-f03-05a-render-hindi`: AC2's Hindi order needs Hindi book PDFs, and the card was not upstream. Milestone E → D: every card it waits on is D or earlier, and `p6-f01-06` (C) needs it first. The edge from `p6-f01-06` to this card is kept as a real test need (`plans/milestones.md` §Dependency conflicts). No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73 (planner, `p5-reorder-milestones-b-to-e` round 2): milestone back to E; depends_on += `p6-f01-06` (the run follows the stand-in switch-off; feature-01 plan Risk 3's local setting turns it back on). AC2's Hindi order also needs the uncarded lift of `p6-f02-16`'s English-only refusal (`known-issues-plans.md`). Why rewritten; no criterion changed.
