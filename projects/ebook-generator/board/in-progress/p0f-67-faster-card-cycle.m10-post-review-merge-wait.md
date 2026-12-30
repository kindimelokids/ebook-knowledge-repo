---
id: p0f-67-faster-card-cycle.m10-post-review-merge-wait
title: "Cut the post-review merge wait: master merged into the branch and CI re-run on every light card"
phase: 0
agent: implementer
reviewer: reviewer-plan
status: in-progress
modules: []
depends_on: [p0f-67-faster-card-cycle.m3-measure-the-cycle]
milestone: side
repo: knowledge-repo
severity: Medium
source: measurement in p0f-67-faster-card-cycle.m3-measure-the-cycle §Measured, 2026-12-31
created: 2026-12-31
claimed_by: s-Prashants-MacBook-Pro-6ecbcbef
claimed_at: 2026-12-31T02:14:48+0530
branch: 
---

# p0f-67-faster-card-cycle.m10-post-review-merge-wait — Cut the post-review merge wait

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Three light-tier `p6-` code cards measured after p0f-67 took 43.5 min on average, against the 20-minute target. The slowest
step is release → merge, including the merge-up and the re-run CI: after release, `origin/master` was merged into the branch
on all three and a full CI run was waited on again (7.6, 13.7 in two rounds, 6.4 min). Only card A separates verdict → merge
(8.6 min). Review plus merge is 15.2 / 45.3 / 12.6 min, 56% of the total.
Find what forces the second CI wait, and cut it where the safety check stays.

## Acceptance criteria

- [ ] AC1 — The card names, from `factory/scripts/merge-card.sh` and `factory/standards/definition-of-done.md` §Closing order,
  which rule or check forces the merge-up and the second CI run, and for each of the three measured cards says whether
  the master change it merged in touched anything the card's tests cover (commands and results in the card).
- [ ] AC2 — A change to the script or the standard, with its test under `factory/scripts/tests/`, shortens the wait for a
  light-tier card without removing a check: the full suite still runs on the commit that merges, by CI or locally.
- [ ] AC3 — The next three light-tier `p6-` code cards after this card's merge are measured the same way as
  `p0f-67-faster-card-cycle.m3-measure-the-cycle` (or this card says why they cannot be), and release → merge is
  stated against the 15.2 / 45.3 / 12.6 min above.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/board/*/p0f-67-faster-card-cycle.m3-measure-the-cycle.md` §Measured | the numbers and commit ids |
| `factory/scripts/merge-card.sh` | the merge-up and suite steps |
| `factory/standards/definition-of-done.md` §Closing order | the rule it enforces |

## Out of scope

- Review time itself (not separable on two of the three cards; no verdict commit before the merge) → none yet.
- Branch CI speed (6.0-7.7 min a run) → none yet.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-plan.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-plan`
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-6ecbcbef (implementer of `p0f-67-faster-card-cycle.m3-measure-the-cycle`): filed from AC3 of m3. Not claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-6ecbcbef: claimed.
