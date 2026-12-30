---
id: p0f-67-faster-card-cycle.m2-light-tier-module-map
title: "reviewer-code.md: the light tier's load rule and the checklist item that needs the module map agree"
phase: 0
agent: implementer
reviewer: reviewer-spec
status: review
modules: [factory/agents/reviewer-code.md]
depends_on: [p0f-67-faster-card-cycle]
milestone: side
repo: knowledge-repo
severity: Medium
source: review of p0f-67-faster-card-cycle round 1, finding 4, 2026-12-30
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-b97dc851
claimed_at: 2026-12-31T01:06:17+0530
branch: 
review_round: 1
review_lines: 1
---

# p0f-67-faster-card-cycle.m2-light-tier-module-map — reviewer-code.md: the light tier's load rule and the checklist item that needs the module map agree

## INDEX
1. [Finding](#finding)
2. [Goal](#goal)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Finding

Source: review of `p0f-67-faster-card-cycle` round 1, finding 4 (Medium), word for word:

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 4 | Medium | factory/agents/reviewer-code.md:40-43 vs :114 | The light tier tells the reviewer to load "no feature file, module map or ADRs" and then walk the card kind's checklist. That checklist includes "Public interfaces match the module map". | A light-tier reviewer must either skip that item or break the tier's load rule. Either way, a boundary leak in a card of 200 lines or less is not graded the same way every time. |

## Goal

A light-tier review loads no module map, yet the implementation checklist asks whether public interfaces match it. Make the two agree, so every light review grades a boundary leak the same way. Factory document card; reviewer `reviewer-spec`.

## Acceptance criteria

- [x] AC1 — `factory/agents/reviewer-code.md` says, for the light tier, exactly how the item "Public interfaces match the
  module map" is graded: either the light tier loads the module map's rows for the card's modules (and only those), or
  the item names what a light reviewer checks instead. No item of the checklist is left that the light tier's load rule
  forbids the reviewer to grade.
- [x] AC2 — `review-loop.md` §Review depth still matches (its light row's "The review" column), or is left unchanged if it
  already does; both files keep their INDEX exact and stay at most 300 lines.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/reviewer-code.md` §Review depth, §What you load, §Checklist | the conflict |
| `factory/standards/review-loop.md` §Review depth | the tier table |

## Out of scope

- The tier rule itself (`pre-review.sh`).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-31, 1 item fixed: "What you load"'s
  module-map row now points light reviews to the checklist's *Light:* notes. No other file cites the light load rule
  (`grep -rn "module map or ADRs"` over `factory/`).

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-b97dc851 (implementer of `p0f-67-faster-card-cycle`, round 1 fix; owner-delegated 2026-12-30:
  recommended option): filed from the round 1 review. Not claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-b97dc851: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926 (implementer): `factory/agents/reviewer-code.md` only. Option chosen:
  the item names what a light reviewer checks instead. Light, from the diff alone: cross-module imports go through the
  other module's entry point, vendor types stay in adapters; a changed entry-point export or signature makes the
  reviewer read that one module's row of the module map (deeper than the tier, which §Review depth allows). The same
  conflict held for "No new dependency without an ADR" (light loads no ADRs): light greps `adr/` for the package
  name. "What you load" row points to the notes. AC2: `review-loop.md` light row ("the diff, the card's tests and its
  criteria") still matches, so it is unchanged. 182 lines, INDEX unchanged (no heading added).
  `factory/scripts/tests/pre-review.sh` and `any-tool.sh` run under /bin/bash 3.2.
- 2026-12-31 s-Prashants-MacBook-Pro-b97dc851: released to review/ (round 1). light-tier *Light:* notes for module-map and ADR items
