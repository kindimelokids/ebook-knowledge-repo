---
id: p0f-67-faster-card-cycle.m3-measure-the-cycle
title: "Measure the card cycle on the next three real p6- code cards after p0f-67"
phase: 0
agent: implementer
reviewer: reviewer-plan
status: in-progress
modules: []
depends_on: [p0f-67-faster-card-cycle]
milestone: side
repo: knowledge-repo
severity: Medium
source: review of p0f-67-faster-card-cycle round 1, finding 5, 2026-12-30
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-7bb55926
claimed_at: 2026-12-31T00:33:24+0530
branch: 
---

# p0f-67-faster-card-cycle.m3-measure-the-cycle — Measure the card cycle on the next three real p6- code cards after p0f-67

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

Source: review of `p0f-67-faster-card-cycle` round 1, finding 5 (Medium), word for word:

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 5 | Medium | board card, Pre-flight AC6 row and §Measured | AC6 is ticked `[x]`, but its own row says "partly". The agent steps are carried over from before or estimated. The 6.7 min merge figure is a CI median, not a `merge-card.sh` run (and given #2, local merges are usually narrowed). "The next three real cards will show them" has no card filed to do it. Missing the 20-minute target is allowed by the AC as recorded, and no check was removed, so this is not High. | The ~26-31 min results are mostly estimates, and with no follow-up card nobody will measure the real cycle. |

## Goal

`p0f-67-faster-card-cycle` AC6 asked for the cycle of three simple cards measured after the change. Its numbers were script steps replayed with agent steps carried over or estimated, and the merge figure was a CI median. Measure the real thing on the next three `p6-` code cards that close after p0f-67 merged. Operations card; the report is this card's own Measured section.

## Acceptance criteria

- [ ] AC1 — For each of three `p6-` code cards closed after `p0f-67-faster-card-cycle`, a row: card id, its review tier
  (`REVIEW` line), and the wall-clock minutes of each step read from commit and board timestamps (claim, tests first,
  implementation, `pre-review.sh --write`, the branch's CI run, review, `release.sh --merge`), and the total.
- [ ] AC2 — Each number says where it came from (a commit, a board commit, a CI run URL, a `merge-card.sh` log);
  none is estimated. A step that cannot be read is marked so, with why.
- [ ] AC3 — The total is compared with the 20-minute target of p0f-67 AC6, and the slowest step is named. If it is over,
  one follow-up card is filed for the slowest step.

## Files to load

| Path | Why |
|---|---|
| the three cards (done/) and their handoff logs | the timestamps |
| `projects/ebook-generator/board/done/p0f-67-faster-card-cycle.md` §Measured (AC6) | the earlier numbers |

## Out of scope

- Changing any script or document: that is the follow-up card's.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-plan.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-plan`
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-b97dc851 (implementer of `p0f-67-faster-card-cycle`, round 1 fix; owner-delegated 2026-12-30:
  recommended option): filed from the round 1 review. Not claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: claimed.
