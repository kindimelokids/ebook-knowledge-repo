---
id: p5-generation-interface-decisions
title: "Record the generation interface choices and the worker entry path in the map, the f03 plan and the cards"
phase: 5
agent: planner
reviewer: reviewer-plan
status: done
modules: [projects/ebook-generator/architecture/module-map.md, projects/ebook-generator/plans/feature-03-generation.md, projects/ebook-generator/adr/known-issues-adr.md, projects/ebook-generator/adr/INDEX.md, projects/ebook-generator/plans/INDEX.md, projects/ebook-generator/board/todo/p6-f02-11-pay-accepts-order.md, projects/ebook-generator/board/todo/p6-f02-13-deadline-tests.md, projects/ebook-generator/board/todo/p6-f02-14-deadlines-and-delay-notice.md, projects/ebook-generator/board/todo/p6-f03-12-attempts-to-the-callers-policy.md, projects/ebook-generator/board/todo/p6-f03-worker-adapters.md, projects/ebook-generator/plans/feature-01-accounts.md, projects/ebook-generator/plans/feature-02-order.md, projects/ebook-generator/plans/feature-04-validator.md, projects/ebook-generator/plans/feature-08-library.md, projects/ebook-generator/plans/feature-09-payments.md, projects/ebook-generator/plans/feature-11-admin.md, projects/ebook-generator/plans/feature-12-languages.md, projects/ebook-generator/specs/features/known-issues-f03.md, projects/ebook-generator/board/todo/p6-f01-06-sign-in-screens.md, projects/ebook-generator/board/todo/p6-f03-09-notify-by-email-and-in-app.md, projects/ebook-generator/board/todo/p6-f08-07-remake-a-missing-file.md, projects/ebook-generator/board/todo/p6-f09-03-refund-decided-and-issued.md, projects/ebook-generator/board/todo/p6-f09-04-refund-sweep-and-stop.md]
depends_on: []
milestone: M1
repo: knowledge-repo
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-5f62ec3d
claimed_at: 2026-12-30T01:17:47+0530
branch: 
review_round: 2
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
  and D1 is where the map names the worker entry (`app` row or §Files no module owns). Every document changed (AC1-AC5)
  opens with an INDEX, stays ≤300 lines, and any directory INDEX giving its line count is exact.
- [x] AC2 — ADR 0002 is not edited; `adr/known-issues-adr.md` gains an entry (with its INDEX line) saying ADR 0002
  §Queues lists no settings for `generation`'s timer queue (D5), sourced to `p6-f03-08` round 1 finding 8.
- [x] AC3 — `plans/feature-03-generation.md` §Generation interface records D2-D5, and the module key line of the eight
  feature plans (f01, f02, f03, f04, f08, f09, f11, f12) says `src/app` is the route files and `src/worker` the worker
  entry and subscriptions; `specs/features/known-issues-f03.md` §4 Low 9 and the timer-queue Medium 1 note D2 and D5.
- [x] AC4 — D1 on the cards: `p6-f02-11` creates the worker entry at `src/worker/index.ts` and has this card in
  `depends_on`; every todo card that registers a queue, a subscription or a schedule in the worker entry (`p6-f02-11`,
  `p6-f02-14`, `p6-f03-12`, `p6-f03-worker-adapters`, `p6-f01-06`, `p6-f03-09`, `p6-f08-07`, `p6-f09-03`, `p6-f09-04`)
  has `ebook-app/src/worker` in `modules:` and names the entry as `src/worker`, not `src/app`. Each card changed gets a
  dated log line.
- [x] AC5 — `p6-f02-13` AC2 and `p6-f02-14` AC2 state policy times as `Date` objects (D2).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/planner.md` | role |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `jobs`, `generation`, `app`), §Files no module owns | AC1 |
| `projects/ebook-generator/plans/feature-03-generation.md` §Generation interface | AC3 |
| `projects/ebook-generator/adr/known-issues-adr.md` INDEX, §ADR 0002 round 1 | AC2 |
| `projects/ebook-generator/board/in-progress/p6-f03-08-attempt-policy-tests.md` §Review (round 1, findings 4 and 8) | the source |
| `projects/ebook-generator/board/todo/p6-f02-11-pay-accepts-order.md`, `p6-f02-13-deadline-tests.md`, `p6-f02-14-deadlines-and-delay-notice.md`, `p6-f03-12-attempts-to-the-callers-policy.md`, `p6-f03-worker-adapters.md`, `p6-f01-06-sign-in-screens.md`, `p6-f03-09-notify-by-email-and-in-app.md`, `p6-f08-07-remake-a-missing-file.md`, `p6-f09-03-refund-decided-and-issued.md`, `p6-f09-04-refund-sweep-and-stop.md` (front matter, the criteria AC4-AC5 name) | AC4, AC5 |
| `projects/ebook-generator/plans/feature-{01,02,03,04,08,09,11,12}-*.md` module key line (lines 15-21); `projects/ebook-generator/specs/features/known-issues-f03.md` §4 Low 9, the Medium 1 on the timer | AC3 |

## Out of scope

- Fixing `p6-f03-08`'s `VERIFY.md` or test files → that card's round-1 fix.
- ADR 0011 (proposed) Decision 2's wording → its owner, `p4-a22-languages-only`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-plan.md`'s checklist on 2026-12-30, 2 items fixed (D-labels in the plan clashed with the spec's D1-D6, now dated; the two directory INDEX line counts were not in `modules:`).

## Review

- Reviewer agent: `reviewer-plan`, Opus 5.5 at `medium`. Author: `planner`.
- Round 1: FAIL, 2026-12-30 (fresh `reviewer-plan`, Opus 5.5 medium)

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Critical | `board/todo/p6-f03-09-notify-by-email-and-in-app.md:8, :42` (AC3); `board/todo/p6-f08-07-remake-a-missing-file.md:8, :44` (AC5); `board/todo/p6-f01-06-sign-in-screens.md:8, :35, :65` (AC4); against `architecture/module-map.md:63` (row `app`: "a card lists `ebook-app/src/worker`") | D1 moves the worker entry out of `src/app` into `src/worker/index.ts`, but only four of the cards that edit it were given `ebook-app/src/worker`. Three more register a queue in the worker entry and hold only `ebook-app/src/app`: f03-09 (`messaging.send`), f08-07 (`library.remake`, whose text still says "the worker entry in `src/app`") and f01-06 (`messaging.signin`). | Once `p6-f02-11` and `p6-f02-12` merge, `p6-f03-09` (holds `src/app`, not `src/worker`) and `p6-f03-worker-adapters` (holds `src/worker`, not `src/app`) can both be claimed. `claim.sh` keeps them apart only by `modules:`, so two sessions edit `src/worker/index.ts` at once and one of them loses its wiring when they merge. f08-07 and f01-06 can collide with `p6-f03-worker-adapters` the same way. |
| 2 | High | `plans/feature-03-generation.md:17-18`; same key line in `plans/feature-01-accounts.md:21`, `feature-02-order.md:16`, `feature-04-validator.md:18`, `feature-08-library.md:18`, `feature-09-payments.md:17`, `feature-11-admin.md:18`, `feature-12-languages.md:19` | The plans' module key still reads "`src/app` = route files, the worker entry and subscriptions". This card edited the f03 plan and left that line as it was. It now contradicts D1 and map row `app`. | A planner who cuts or re-cuts a card that wires the worker from any of these plans follows the key and declares only `ebook-app/src/app`. That brings back finding 1's collision on every new card. |
| 3 | Medium | `board/review/p5-generation-interface-decisions.md` §Acceptance criteria | The card has 6 acceptance criteria, and the checklist allows at most 5 per card. No failure scenario identified. | n/a. AC6 is a hygiene check that could be folded into AC1-AC3. |
| 4 | Low | `board/review/p5-generation-interface-decisions.md` §Files to load, rows 5-6 | Two rows are not exact file names: `board/*/p6-f03-08-…` is a glob, and "the five cards in `modules:`" names no file. | A resuming session has to resolve the glob and the card list itself. It costs only time. |
| 5 | Low | `board/todo/p6-f03-12-attempts-to-the-callers-policy.md:41` (AC2) | AC2 still cites "delayed entries, ADR 0002 §Queues" for the timers, but ADR 0002 lists no timer queue (the card's own known-issues-adr entry 7). AC5 is correct. | An implementer reading AC2 alone looks in ADR 0002 for timer settings and finds none. AC5 resolves it. |
| 6 | Low | `specs/features/known-issues-f03.md:184` (§4 Low 9); `:270` (Medium 1, "AC5 defines only `generation.attempts` and `generation.events`") | D2 now settles Low 9's open question (Date vs ISO vs epoch), and D5 changes what Medium 1 describes. Neither entry notes this. | Someone planning f03 later reopens a question that is already decided. |
| 7 | Low | `board/todo/p6-f02-14-deadlines-and-delay-notice.md:51` (AC2), `:113` (log) | The log line says "AC2's `lateAt` and `endAt` are `Date` objects", but AC2's text was not changed (`lateAt: +30 min, endAt: +24 h`). The type comes only through plan §Generation interface. | A reader of AC2 alone does not see D2. `p6-f02-13` AC2 states it explicitly, so a mismatch would be caught by that suite. |

Notes: Commit b5778490 (11 files) reviewed; map, map-surface, plans, all todo/in-progress/review cards and known-issues lists grepped. D2-D5 consistent in map row generation, plan §Generation interface, known-issues-adr entry 7 and f03-12 AC5; no two-queue wording left; ISO hits unrelated. Accepted ADRs unedited. Dependencies fine, no cycle. Line counts ≤300, INDEX exact.
````

- Fix (round 1, coordinator decision 2026-12-30, owner-delegated: Medium 3 and Lows 4-7 fixed in this loop as a recorded
  exception to rule 6):
  - Critical 1: reproduced (grep of todo/ for "worker", "subscri", "register", "queue", handler names: five more cards
    register in the worker entry: `p6-f01-06`, `p6-f03-09`, `p6-f08-07`, `p6-f09-03`, `p6-f09-04`); changed: each has
    `ebook-app/src/worker` in `modules:`, its text names `src/worker/index.ts`, and a log line; `p6-f02-15` and
    `p6-f11-05` only add handlers that `p6-f02-14` and `p6-f09-03` register, so unchanged; verified: every todo card
    whose text registers in the worker entry holds `ebook-app/src/worker`.
  - High 2: reproduced (eight key lines); changed: each now reads `src/app` = route files, `src/worker` = the worker
    entry and subscriptions; verified: no plan line pairs `src/app` with the worker entry; line counts unchanged.
  - Medium 3: AC6 folded into AC1. Low 4: Files to load names exact files. Low 5: `p6-f03-12` AC2 points at
    `generation.timers`. Low 6: notes on known-issues-f03 Low 9 and Medium 1. Low 7: `p6-f02-14` AC2 states `Date`.

- Round 2: PASS, 2026-12-30 (fresh `reviewer-plan`, Opus 5.5 medium)

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | `plans/feature-02-order.md:41, :44`; `plans/feature-03-generation.md:35, :39, :89`; `plans/feature-01-accounts.md:38, :83`; `plans/feature-08-library.md:34, :69`; `plans/feature-09-payments.md:31, :33, :71`; `plans/feature-11-admin.md:71`; `plans/feature-12-languages.md:72` | The key lines are fixed, but the phase tables' Modules column still lists only `src/app` for the 8 cards that edit the worker entry (f01-06, f02-11, f02-14, f03-09, f03-12, f08-07, f09-03, f09-04). None of the exclusivity maps has a `src/worker` row, so each plan's "No collision" claim never checks that module. The cards themselves are correct, and `claim.sh` reads only the cards. | A planner who re-cuts one of these cards from its phase-table row drops `ebook-app/src/worker` and brings back the round-1 collision. This only happens if the key line two screens up is ignored, so it is Medium, not High. |
| 2 | Medium | `board/todo/p6-f03-worker-adapters.md:8-9` against `p6-f02-14…:8-9`, `p6-f03-09…:8-9`, `p6-f03-12…:8-9`, `p6-f09-03…:8-9` | Now that all five cards declare `ebook-app/src/worker`, `p6-f03-worker-adapters` shares it with these four cards, and no `depends_on` path connects it to any of them (checked over the whole board). This breaks the plans' rule that cards sharing a module reach each other through `depends_on`. `claim.sh` refuses a second claim while the first card is in flight, and both cards hold the exact same string, so two sessions never edit `src/worker/index.ts` at once. The order between them is left to `milestones.md` steps 7/9/11/12/13. | After `p6-f02-11` merges, sessions claim worker-adapters and `p6-f03-09` in either order. The second session is refused ("held") and loses a claim attempt. Nothing in a card fixes the order in which the two wire the entry. |

Notes: All 14 cards that mention the worker entry were checked. 9 cards edit `src/worker/index.ts`, and all 9 list `ebook-app/src/worker` and name `src/worker`. No card or plan line still places the worker entry in `src/app`. All 8 plan key lines are correct. `p6-f02-15`, `p6-f11-05`, `p6-f01-04` and `p6-f09-05` do not edit the entry. The collision check holds. `p6-f02-11` depends on this card. Milestone-field edits from the re-plan were ignored.
````

Closure: Passed. Mediums 1-2 to `architecture/known-issues-architecture-part2.md` §p5-generation-interface-decisions round 2 (product document, rule 6); no app merge (knowledge-repo card).

## Handoff log

- 2026-12-30 coordinator: seeded from `p6-f03-08-attempt-policy-tests` round 1 findings 4 and 8, with decisions D1-D5
  (owner-delegated). On the M1 critical path ahead of `p6-f02-11`.
- 2026-12-30 s-Prashants-MacBook-Pro-5f62ec3d: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-5f62ec3d (planner): done AC1-AC6. `adr/INDEX.md` and `plans/INDEX.md` added to
  `modules:` (their line counts, AC6). The timer queue's name, `generation.timers`, is this card's choice (D5 names no
  queue). Not edited: `plans/milestones.md` (this card is not in its M1 list; `p6-f02-11`'s new dependency is done
  before it matters) and ADR 0011 (proposed) Decision 2. Next: `reviewer-plan`, Opus 5.5 at `medium`.
- 2026-12-30 s-Prashants-MacBook-Pro-5f62ec3d: released to review/ (round 1). 
- 2026-12-30 s-Prashants-MacBook-Pro-5f62ec3d: released to in-progress/. 
- 2026-12-30 s-Prashants-MacBook-Pro-5f62ec3d (planner): round 1 fixes done (above); `modules:` gains the seven other
  plans, `known-issues-f03.md` and the five cards. Next: round 2, fresh `reviewer-plan`, Opus 5.5 at `medium`.
- 2026-12-30 s-Prashants-MacBook-Pro-5f62ec3d: released to review/ (round 2). 
- 2026-12-30 s-Prashants-MacBook-Pro-5f62ec3d (closer): round 2 PASS recorded; Mediums 1-2 verbatim to `architecture/known-issues-architecture-part2.md` §p5-generation-interface-decisions round 2 (its INDEX count in `architecture/INDEX.md` corrected to 293; it read 278); `known-issues-rule.sh` ok. No app merge. Next: none; `p6-f02-11` may be claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-5f62ec3d: released to done/. Passed: round 2 VERDICT: PASS
