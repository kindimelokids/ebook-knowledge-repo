---
id: p5-generation-interface-decisions
title: "Record the generation interface choices and the worker entry path in the map, the f03 plan and the cards"
phase: 5
agent: planner
reviewer: reviewer-plan
status: review
modules: [projects/ebook-generator/architecture/module-map.md, projects/ebook-generator/plans/feature-03-generation.md, projects/ebook-generator/adr/known-issues-adr.md, projects/ebook-generator/adr/INDEX.md, projects/ebook-generator/plans/INDEX.md, projects/ebook-generator/board/todo/p6-f02-11-pay-accepts-order.md, projects/ebook-generator/board/todo/p6-f02-13-deadline-tests.md, projects/ebook-generator/board/todo/p6-f02-14-deadlines-and-delay-notice.md, projects/ebook-generator/board/todo/p6-f03-12-attempts-to-the-callers-policy.md, projects/ebook-generator/board/todo/p6-f03-worker-adapters.md]
depends_on: []
milestone: M1
repo: knowledge-repo
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-5f62ec3d
claimed_at: 2026-12-30T01:17:47+0530
branch: 
review_round: 1
review_lines: 1
---

# p5-generation-interface-decisions — Generation interface choices and the worker entry, in the documents

## INDEX
1. [Goal](#goal)
2. [Decisions to record](#decisions-to-record)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Goal

`p6-f03-08-attempt-policy-tests` round 1 (FAIL, 2026-12-30, findings 4 and 8) found interface choices that live only
in that suite's `VERIFY.md`, and a worker entry path no card agrees on. After this card the module map, the f03 plan
and every card that builds or calls them say the same thing, before `p6-f02-11-pay-accepts-order` creates the worker
entry (it `depends_on` this card).

## Decisions to record

Coordinator decisions, 2026-12-30, owner-delegated (recommended option):

- **D1.** The worker entry is `ebook-app/src/worker/index.ts`.
- **D2.** Generation policy times are `Date` objects. `start` refuses a missing time, an invalid time,
  `lateAt >= endAt`, and `maxAttempts < 1`.
- **D3.** `generation` has no fixed attempt cap; retries are the caller's policy (map A4).
- **D4.** `createGeneration` takes `validator: { judge }` (as `createValidator` returns it) and `freeChecks` as a
  separate plain function (A16).
- **D5.** `generation` has a third queue, for its late/end timers.

## Acceptance criteria

- [x] AC1 — `architecture/module-map.md`'s `generation` row records D2-D5 (D5 in its Owns column as a third queue),
  and D1 is where the map names the worker entry (`app` row or §Files no module owns); the map stays ≤300 lines.
- [x] AC2 — ADR 0002 is not edited; `adr/known-issues-adr.md` gains an entry (with its INDEX line) saying ADR 0002
  §Queues lists no settings for `generation`'s timer queue (D5), sourced to `p6-f03-08` round 1 finding 8.
- [x] AC3 — `plans/feature-03-generation.md` §Generation interface records D2-D5.
- [x] AC4 — D1 on the cards: `p6-f02-11` creates the worker entry at `src/worker/index.ts` and has
  `ebook-app/src/worker` in `modules:` and this card in `depends_on`; `p6-f03-12` AC5, `p6-f02-14` AC5 and
  `p6-f03-worker-adapters` AC2 name the worker entry as `src/worker`; `p6-f03-12` and `p6-f02-14` have
  `ebook-app/src/worker` in `modules:`. Each card changed gets a dated log line.
- [x] AC5 — `p6-f02-13`'s expectations take policy times as `Date` objects (D2), stated in its criteria.
- [x] AC6 — Every document changed opens with an INDEX, stays ≤300 lines, and any INDEX that gives line counts is exact.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/planner.md` | role |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `jobs`, `generation`, `app`), §Files no module owns | AC1 |
| `projects/ebook-generator/plans/feature-03-generation.md` §Generation interface | AC3 |
| `projects/ebook-generator/adr/known-issues-adr.md` INDEX, §ADR 0002 round 1 | AC2 |
| `projects/ebook-generator/board/*/p6-f03-08-attempt-policy-tests.md` §Review (round 1, findings 4 and 8) | the source |
| the five cards in `modules:` (front matter, the criteria named in AC4-AC5) | AC4, AC5 |

## Out of scope

- Fixing `p6-f03-08`'s `VERIFY.md` or test files → that card's round-1 fix.
- ADR 0011 (proposed) Decision 2's wording → its owner, `p4-a22-languages-only`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-plan.md`'s checklist on 2026-12-30, 2 items fixed (D-labels in the plan clashed with the spec's D1-D6, now dated; the two directory INDEX line counts were not in `modules:`).

## Review

- Reviewer agent: `reviewer-plan`, Opus 5.5 at `medium`. Author: `planner`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-30 coordinator: seeded from `p6-f03-08-attempt-policy-tests` round 1 findings 4 and 8, with decisions D1-D5
  (owner-delegated). On the M1 critical path ahead of `p6-f02-11`.
- 2026-12-30 s-Prashants-MacBook-Pro-5f62ec3d: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-5f62ec3d (planner): done AC1-AC6. `adr/INDEX.md` and `plans/INDEX.md` added to
  `modules:` (their line counts, AC6). The timer queue's name, `generation.timers`, is this card's choice (D5 names no
  queue). Not edited: `plans/milestones.md` (this card is not in its M1 list; `p6-f02-11`'s new dependency is done
  before it matters) and ADR 0011 (proposed) Decision 2. Next: `reviewer-plan`, Opus 5.5 at `medium`.
- 2026-12-30 s-Prashants-MacBook-Pro-5f62ec3d: released to review/ (round 1). 
