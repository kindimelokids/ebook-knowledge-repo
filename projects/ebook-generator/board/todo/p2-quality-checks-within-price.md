---
id: p2-quality-checks-within-price
title: "Make feature-04's quality checks fit N1, C8 and the tier prices without dropping a check"
phase: 2
agent: spec-writer
reviewer: reviewer-spec
status: todo
modules: [projects/ebook-generator/specs/features/feature-04-validator.md, projects/ebook-generator/specs/features/feature-04-validator-book-wide.md]
depends_on: [p4-measure-quality-check-cost]
milestone: owner-gate
repo: knowledge-repo
severity: High
source: p4-measure-quality-check-cost round 1, findings 1-3; cost-model OQ4 (2026-12-31)
claimed_by:
claimed_at:
branch:
created: 2026-12-31
---

# p2-quality-checks-within-price — The quality checks within the price

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

**Owner-gate: start only after the owner has answered OQ4** (`architecture/cost-model-quality-checks.md` §4), at the
owner's next gate. As specified, feature-04's checks add ₹29.77 to a Basic English Course book and ₹363 to a Premium
one (modelled, `v4-pro` judge), breaking N1, C8, ₹23 and ₹122. The recommended answer is OQ4 (g): AC32 made linear
(section titles, one claims register), AC33 asked inside AC16's call, and a cheap judge from another company. After
this card feature-04 says whichever the owner chose, with every check kept.

## Acceptance criteria

- [ ] AC1 — feature-04-validator-book-wide AC32's input is bounded per call by a stated token figure that does not grow
  with the chapters before it, and its must-fail and must-pass cases (I1) still hold.
- [ ] AC2 — AC33's promise check is asked inside AC16's call (or the owner's other choice), and AC38's call caps and
  AC36's sample still hold.
- [ ] AC3 — The judge model rule (feature-04 D11, AC16b) states the owner's OQ4 answer; if another company's model,
  what a tier does while its key is missing.
- [ ] AC4 — Each changed AC names the cost figure it is meant to meet, from `cost-model-quality-checks.md` §3.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `projects/ebook-generator/architecture/cost-model-quality-checks.md` | the figures and OQ4 |
| `projects/ebook-generator/specs/features/feature-04-validator-book-wide.md` §Acceptance criteria | AC31-AC38 |
| `projects/ebook-generator/specs/features/feature-04-validator.md` §C, D11 | AC16, AC16b, the judge model |

## Out of scope

- Measuring the result: `p4-measure-quality-check-cost.m1-live-runs`, then a re-run after this card.
- Prices, N1 and C8 themselves: the owner's.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-spec.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-spec`, Opus 5.5 at `high`. Author: `spec-writer`, Opus 5.5 at `high`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-31 architect (`p4-measure-quality-check-cost` round 2): filed on the coordinator's instruction, from round 1
  findings 1-3 and OQ4. Owner-gate.
