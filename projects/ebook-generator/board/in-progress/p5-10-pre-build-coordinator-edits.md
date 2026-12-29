---
id: p5-10-pre-build-coordinator-edits
title: "Apply every Phase 5 plan's coordinator edits before the first build card"
phase: 5
agent: architect
reviewer: reviewer-architecture
status: in-progress
modules: [projects/ebook-generator/architecture/module-map.md, projects/ebook-generator/architecture/account-deletion.md, projects/ebook-generator/architecture/cost-model.md, projects/ebook-generator/specs/SIGN-OFF.md, projects/ebook-generator/specs/INDEX.md, projects/ebook-generator/plans/INDEX.md, projects/ebook-generator/INDEX.md, projects/ebook-generator/plans, projects/ebook-generator/board/todo]
depends_on: [p5-01-plan-f02-order, p5-02-plan-f03-generation, p5-03-plan-f04-validator, p5-04-plan-f05-book-types, p5-05-plan-f09-payments, p5-06-plan-f08-library, p5-07-plan-f01-accounts, p5-08-plan-f12-languages, p5-09-plan-f11-admin]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-a20c58c3
claimed_at: 2026-12-29T10:03:25+0530
branch: 
created: 2026-12-29
review_round: 0
review_lines: 0
---

# p5-10-pre-build-coordinator-edits — Apply every Phase 5 plan's coordinator edits before the first build card

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Each of the nine Phase 5 plans listed edits a planner may not make: module-map rows, account-deletion rows, cost-model rows, SIGN-OFF's delegated list, index line counts, and criterion edits on other plans' `p6-` cards with a deadline ("before X is claimed"). Code review checks every build card against the module map (DoD §Code "Public interfaces match what the module map declares"), so these edits must land before the first build card is claimed. This card applies all of them in one place and gates the first build cards on itself.

Sources (each plan's coordinator list; read each, apply each, record each): f02 plan Risks (incl. Risk 6); f03 Risk 12; f09 Risk 10; f01 Risks 9-13, 15, 16, 17 and known-issues-f01 §7 findings 1-2 (`accounts.links` queue; tombstones not erased by user id); f11 Risks 6-11; f04 Risk 8 (and Risk 5, Risk 12 coordinator note on `p6-f03-08`'s render fake); f05 Risk 9 (incl. `p4-09` per-type condition, `catalog.typeForSale`, `orders` `type-not-for-sale`); f08 Risk 16 and known-issues-f08 §4 findings 4, 5; f12 Risks 5, 12-17 and the card's handoff log (Risks 13, 21 to SIGN-OFF); `badChars(text, covers)`; HANDOFF §State right now "Coordinator card also" and "Before Phase 6" lines.

Owner direction: autopilot (HANDOFF §Decisions 2026-12-28). Every choice this card makes that a plan did not already make is marked "owner-delegated 2026-12-29: recommended option" and listed for the owner's bulk review.

## Acceptance criteria

- [ ] AC1 — Given every plan's coordinator list above, when this card ends, then `architecture/module-map.md` declares every interface, table, queue, setting, notice kind and allowed-call edge the plans' cards build (names, arguments and answers exactly as each plan's interface section gives them), and `architecture/account-deletion.md` has a row for every new table or column holding user data (and a note for tables that hold none, e.g. `accounts_links` tombstones, `validator_calibrations`, `policy_disclaimers`). A table in the card's Pre-flight maps each listed edit to the line that applies it, or to a one-line reason it is not applied.
- [ ] AC2 — Given the criterion edits other plans asked for on `p6-` cards with a deadline (at least: `p6-f03-16` AC4 and `p6-f03-15` AC3 for f08; `p6-f04-11` AC1 hedge and AC5 narrowed to what its own code proves, and plan f04 :59/:166/Risk 4 pointing other scripts to f12's `language` check; `p6-f04-13` AC4's test letter; `p6-f02-14` AC2 `profile.caseHeadingSet`; `p6-f02-06` AC2 and `p6-f11-03` AC5 picture rule per type; `p6-f03-08`'s render-fake bytes; `p6-f03-01` `Profile.caseHeadingSet`), then each is applied to that card with a handoff-log line naming the plan Risk that asked for it, and no other criterion text changes. Each edited card's existing test groups stay valid (walk both directions with a closure script that handles ranges, continuation lists and f10+ ids).
- [ ] AC3 — Given `specs/SIGN-OFF.md`, then its owner-delegated list gains every plan's delegated decisions not yet on it (at least f02 D3; f03 D1-D7 and Risk 18; f09 D1, Risks 2-5, 8; f01 D4, Risks 16-17; f11 Risks 1-4; f04 D6-D10; f05 D10-D12 with the case/picture loss sentence; f08 D6, D7 and Risks 1-10; f12 Risks 1-10, 13, 21), each one line with its source; and `specs/INDEX.md`, `plans/INDEX.md` and the project `INDEX.md` give every file's current line count.
- [ ] AC4 — Given `architecture/cost-model.md`, then it carries the plans' cost results: the picture rule m = max(T, R) per type with K (Basic 7 / Premium 45), the per-type break-even picture prices and the ₹0.73 Course ceiling (the `p4-09` condition stated per type), the Basic text budget ₹4.24, the Hindi Basic C ₹16.14 vs AC28's ₹10, the f12 regeneration cost, the f08 download cost per MB and per passed-on link, and the f04 calibration spend, each with its source line and `UNVERIFIED` where the plan had it.
- [ ] AC5 — Given the open `p6-` cards, then every card that is claimable once its `p6-` dependencies are met and that has no `p6-` dependency of its own `depends_on` this card, so no build card can be claimed before the map matches; the exclusivity script over all open cards (parent and child paths shared) finds no new pair and no cycle; `factory/scripts/tests/any-tool.sh` and `known-issues-rule.sh` exit 0; every edited file stays ≤300 lines with its INDEX.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/index-first.md` | INDEX and 300-line rule |
| `factory/standards/review-loop.md` §Finding every list | the known-issues rule |
| `projects/ebook-generator/board/HANDOFF.md` §State right now | the coordinator lines |
| `projects/ebook-generator/plans/feature-01-accounts.md` … `feature-12-languages.md` (all nine) — each plan's interface section and coordinator Risks only | the edits |
| `projects/ebook-generator/architecture/module-map.md`, `account-deletion.md`, `cost-model.md` | the files edited |
| `projects/ebook-generator/specs/SIGN-OFF.md`, `specs/INDEX.md`, `plans/INDEX.md`, `INDEX.md` | the files edited |
| `projects/ebook-generator/board/done/p5-*.md` handoff logs | items planners logged for the coordinator |
| known-issues lists the rule selects for the modules above | step 3 |
| each `p6-` card AC2 names | the criterion edits |

## Out of scope

- Any decision a plan did not make that needs the owner beyond autopilot (send to HANDOFF instead).
- New cards, except where a plan explicitly asked the coordinator to seed one (f05: an admin per-type switch card and an f02 off-sale criterion; f11 Risk 11 later cards): those are listed in HANDOFF §Known gaps, not seeded here.
- Code in `../ebook-app`.

## Pre-flight

(Filled by the author: edit → line table, closure-walk output, exclusivity output.)

## Review

Reviewer: `reviewer-architecture`, Opus 5.5 at `high` (paper). Author: `architect`, Opus 5.5 at `high`.

## Handoff log

- 2026-12-29 — seeded by the coordinator (s-…747442ec) after all nine Phase 5 plans passed review.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: claimed.
