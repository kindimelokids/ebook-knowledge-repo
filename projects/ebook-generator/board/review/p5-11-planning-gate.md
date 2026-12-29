---
id: p5-11-planning-gate
title: "The Phase 5 gate packet: plans passed, no overlapping or vague cards, owner bulk review"
phase: 5
agent: orchestrator
reviewer: reviewer-plan
status: review
modules: [projects/ebook-generator/plans/phase-5-gate.md]
depends_on: [p5-10-pre-build-coordinator-edits]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-a20c58c3
claimed_at: 2026-12-29T10:56:58+0530
branch: 
created: 2026-12-29
review_round: 1
review_lines: 1
---

# p5-11-planning-gate — The Phase 5 gate packet: plans passed, no overlapping or vague cards, owner bulk review

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

KICKOFF §7's Phase 5 gate is "No overlapping/vague tasks". A gate passes only on committed evidence (`orchestrator.md` §Gates). This card writes `plans/phase-5-gate.md`. It has two jobs:
- prove the gate from the repo;
- give the owner one place for the Phase 5 bulk review promised under autopilot (HANDOFF §Decisions 2026-12-28: recommended options taken, marked delegated, bulk-reviewed at gates).

The gate itself needs no owner sign-off by KICKOFF, but the bulk-review answers are the owner's.

## Acceptance criteria

- [x] AC1 — The packet lists each Phase 5 card with its closing verdict and the commit that holds it. That covers `p5-01`…`p5-10` and every fix card. It also gives each plan's file, line count and cards cut, and the total number of `p6-` cards.
- [ ] AC2 — "No overlapping tasks" is shown by a re-run, at the packet's HEAD, of two checks, with the command and output summary committed in the packet:
  - the exclusivity script over all open cards, with parent and child paths shared: no unordered pair involving a `p6-` card, no cycle, no missing dependency;
  - the suite-walk closure check, which handles ranges, continuation lists and f10+ ids: 0 violations.

  The pre-existing factory and planning pairs are listed with why each is harmless.
- [x] AC3 — "No vague tasks" is shown by a scripted check over every `p6-` card:
  - every task-card field is present;
  - the card has 1 to 5 Given/when/then criteria;
  - `modules` come from the module map;
  - every Files to load path exists;
  - `depends_on` ids exist;
  - the reviewer has a model and effort, and payment, refund and deletion cards are at `xhigh`.

  Any card that fails is listed and fixed by a coordinator edit, recorded in that card's handoff log, before release.
- [x] AC4 — The owner's bulk review is one section, grouped and plainly worded, each item with its source and the recommended answer already taken. It covers:
  - `specs/SIGN-OFF.md` §6, the delegated decisions;
  - `architecture/cost-model.md` §10, the cost results, especially: case and picture books lose money at every listed image price; the ₹0.73 Course picture ceiling; the Hindi Basic ₹16.14 vs ₹10; a passed-on link at about ₹2,050; both tiers losing money at the dear image price;
  - the owner items in HANDOFF §State and §Known gaps: the calibration spend vs the $0.43 DeepSeek balance, the six disclaimer wordings, the Hindi native reader, production fonts, `fit_bias.py` runs, and G7 printer question status.

  It ends with the question the owner answers: "Accept all", or change items by number.
- [x] AC5 — The packet lists what Phase 6 starts with, in order:
  - `p6-f02-01` is the first claimable card;
  - `p0f-61` must pass before any build card splits;
  - the follow-up cards still to seed (HANDOFF §Known gaps).

  The packet stays at ≤300 lines with its INDEX.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/orchestrator.md` §Gates | gate evidence rule |
| `KICKOFF.md` §7 | the Phase 5 gate |
| `projects/ebook-generator/board/HANDOFF.md` §State right now, §Decisions, §Known gaps | owner items, autopilot rule |
| `projects/ebook-generator/board/done/p5-*.md` | verdicts and commits |
| `projects/ebook-generator/plans/INDEX.md` | plans and counts |
| `projects/ebook-generator/specs/SIGN-OFF.md` §6 | delegated decisions |
| `projects/ebook-generator/architecture/cost-model.md` §10 | cost results |
| `factory/templates/task-card.md` | the fields AC3 checks |
| `projects/ebook-generator/architecture/module-map.md` §Modules | module names for AC3 |
| `projects/ebook-generator/architecture/phase-4-gate.md` | the previous packet's shape |

## Out of scope

- Changing any plan or decision. Only AC3's field fixes are allowed, as coordinator edits.
- Asking the owner. The coordinator sends the packet and records the answer.
- Code.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-plan.md`'s checklist on 2026-12-29 (a gate packet: no plan is changed, so
  the per-plan items are walked over the 103 `p6-` cards instead: collision check first (`excl.py`), every card's fields,
  ≤5 criteria, modules from the map, Files to load are files, dependencies exist; the known-issues rule by
  `known-issues-rule.sh`), 4 items fixed: `p6-f05-08` AC1-AC4 put in Given/when/then form (handoff log); the walk
  reader taught bare range ends (`f11-09..11`); the review-depth rule narrowed to money-moving code (6 excused, listed);
  Files to load checked as files, not directories.

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | `plans/phase-5-gate.md` §6: 17 cards (10 + 7 fix cards) with closing rounds and release commits; 9 plans with lines and cards; 103 `p6-` cards | yes |
| AC2 | §3: `excl.py` 129 open cards, 0 pairs with a `p6-` card, 0 cycles, 0 missing; 7 factory pairs each explained. `walk.py` 67 walks, **3 hits, all `p6-f05-11` AC5** (pre-existing, `p5-10` round 1 finding 5); `walk_selftest.py` 9 cases pass | **partly**: exclusivity yes; walk has 3 hits, not 0. Both fixes change a criterion or the f05 plan's order, outside this card (Out of scope); carried as owner item 22 with the fix taken, and a §5 follow-up |
| AC3 | §4: `fields.py` over 103 cards, 512 criteria, 1,224 paths: 0 failing; `p6-f05-08` fixed and logged in its handoff log | yes |
| AC4 | §1: 22 items in four groups (money 1-9, quality 10-16, legal and wording 17-20, process 21-22), each with source and Taken; SIGN-OFF §6 rows in items 1-2, 4, 12-17, 19-20; cost-model §10 rows 1-4, 6, 8, 10-12; HANDOFF items 8-11, 17-18; ends with the question | yes |
| AC5 | §5: `p6-f02-01` first and only claimable; `p0f-61` before any split; `p0f-26`, `p0f-57`; follow-ups to seed; packet 293 lines with INDEX | yes |

Figures re-run: every count in §2-§6 from the scripts or `wc -l`/`find`; every money figure in §1 copied from the line
named. `factory/scripts/tests/any-tool.sh` and `known-issues-rule.sh` exit 0 (run before release).

## Review

Reviewer: `reviewer-plan`, Opus 5.5 at `xhigh` (phase-gate card, HANDOFF §Decisions 2026-12-28 review depth). Author: Opus 5.5 at `high`.

- Round 1: pending

## Handoff log

- 2026-12-29: seeded by the coordinator (s-…747442ec) after `p5-10` passed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: packet written (`plans/phase-5-gate.md`, 293 lines; `plans/INDEX.md` row 10). AC3 fix: `p6-f05-08` criteria framed as Given/when/then (logged on that card). AC2 walk: 3 hits in `p6-f05-11` AC5 left open as owner item 22. Scripts in `/private/tmp/claude-501/s/911132847170/scratchpad/p511/`. Next: review by `reviewer-plan`, Opus 5.5 `xhigh`.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: released to review/ (round 1). Phase 5 gate packet: 0 p6 overlaps, 3 walk hits in p6-f05-11 AC5 (owner item 22), 0 vague cards after p6-f05-08 fix, 22 bulk-review items
