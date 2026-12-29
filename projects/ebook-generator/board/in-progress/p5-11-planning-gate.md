---
id: p5-11-planning-gate
title: "The Phase 5 gate packet: plans passed, no overlapping or vague cards, owner bulk review"
phase: 5
agent: orchestrator
reviewer: reviewer-plan
status: in-progress
modules: [projects/ebook-generator/plans/phase-5-gate.md]
depends_on: [p5-10-pre-build-coordinator-edits]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-a20c58c3
claimed_at: 2026-12-29T10:56:58+0530
branch: 
created: 2026-12-29
review_round: 0
review_lines: 0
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

- [ ] AC1 — The packet lists each Phase 5 card with its closing verdict and the commit that holds it. That covers `p5-01`…`p5-10` and every fix card. It also gives each plan's file, line count and cards cut, and the total number of `p6-` cards.
- [ ] AC2 — "No overlapping tasks" is shown by a re-run, at the packet's HEAD, of two checks, with the command and output summary committed in the packet:
  - the exclusivity script over all open cards, with parent and child paths shared: no unordered pair involving a `p6-` card, no cycle, no missing dependency;
  - the suite-walk closure check, which handles ranges, continuation lists and f10+ ids: 0 violations.

  The pre-existing factory and planning pairs are listed with why each is harmless.
- [ ] AC3 — "No vague tasks" is shown by a scripted check over every `p6-` card:
  - every task-card field is present;
  - the card has 1 to 5 Given/when/then criteria;
  - `modules` come from the module map;
  - every Files to load path exists;
  - `depends_on` ids exist;
  - the reviewer has a model and effort, and payment, refund and deletion cards are at `xhigh`.

  Any card that fails is listed and fixed by a coordinator edit, recorded in that card's handoff log, before release.
- [ ] AC4 — The owner's bulk review is one section, grouped and plainly worded, each item with its source and the recommended answer already taken. It covers:
  - `specs/SIGN-OFF.md` §6, the delegated decisions;
  - `architecture/cost-model.md` §10, the cost results, especially: case and picture books lose money at every listed image price; the ₹0.73 Course picture ceiling; the Hindi Basic ₹16.14 vs ₹10; a passed-on link at about ₹2,050; both tiers losing money at the dear image price;
  - the owner items in HANDOFF §State and §Known gaps: the calibration spend vs the $0.43 DeepSeek balance, the six disclaimer wordings, the Hindi native reader, production fonts, `fit_bias.py` runs, and G7 printer question status.

  It ends with the question the owner answers: "Accept all", or change items by number.
- [ ] AC5 — The packet lists what Phase 6 starts with, in order:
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

(Filled by the author.)

## Review

Reviewer: `reviewer-plan`, Opus 5.5 at `xhigh` (phase-gate card, HANDOFF §Decisions 2026-12-28 review depth). Author: Opus 5.5 at `high`.

## Handoff log

- 2026-12-29: seeded by the coordinator (s-…747442ec) after `p5-10` passed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: claimed.
