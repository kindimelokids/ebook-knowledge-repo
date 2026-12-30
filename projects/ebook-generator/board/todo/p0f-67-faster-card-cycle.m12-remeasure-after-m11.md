---
id: p0f-67-faster-card-cycle.m12-remeasure-after-m11
title: "Re-measure release → merge on three light-tier p6 code cards after the merge-up-during-review change"
phase: 0
agent: implementer
reviewer: reviewer-plan
status: todo
modules: []
depends_on: [p0f-67-faster-card-cycle.m11-merge-up-during-review]
milestone: side
repo: knowledge-repo
severity: Medium
source: p0f-67-faster-card-cycle.m10-post-review-merge-wait AC3 (moved here, round 1 finding 6), 2026-12-31
created: 2026-12-31
claimed_by:
claimed_at:
branch:
---

# p0f-67-faster-card-cycle.m12-remeasure-after-m11 — re-measure release → merge after m11

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Measured](#measured)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Goal

m3 measured release → merge on three light-tier `p6-` code cards: 15.2 / 45.3 / 12.6 min. Most of it was a merge-up plus
a CI re-run after review. m11 moves the merge-up into the review. This operations card measures whether that worked.
It is a separate card so that m11 does not hold `merge-card.sh`, DoD and their tests while waiting for later cards.
Claim it once three light-tier `p6-` code cards claimed after m11's done commit are in `done/`.

## Acceptance criteria

- [ ] AC1 — Three light-tier `p6-` code cards, each claimed after m11's done commit, are measured the way
  `p0f-67-faster-card-cycle.m3-measure-the-cycle` §Measured does: commit and CI-run timestamps, nothing estimated, and
  any unreadable step marked with why. If fewer than three exist, the card says so and goes back to `todo/`.
- [ ] AC2 — For each card: release → merge, set against 15.2 / 45.3 / 12.6 min; how many merge-ups `merge-up.sh` made
  during review; and whether a CI run was still being waited on after the PASS, with its minutes.
- [ ] AC3 — A one-line verdict: did m11 cut release → merge? If any card still waited on a CI run after its PASS, the
  cause is named, and a follow-up card is filed if one is needed.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/board/*/p0f-67-faster-card-cycle.m3-measure-the-cycle.md` §Measured | method and baseline |
| `projects/ebook-generator/board/*/p0f-67-faster-card-cycle.m11-merge-up-during-review.md` §Goal | what changed |

## Out of scope

- Changing any script → the follow-up card AC3 may file.

## Measured

<filled by the claimant>

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-plan.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-plan`
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-6ecbcbef (implementer of `p0f-67-faster-card-cycle.m10-post-review-merge-wait`): filed for m10's AC3
  after round 1 finding 6. Not claimed.
