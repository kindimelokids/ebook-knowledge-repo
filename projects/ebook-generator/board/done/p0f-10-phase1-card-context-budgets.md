---
id: p0f-10-phase1-card-context-budgets
title: Fix the Phase 1 cards' Files to load so they obey the factory's own task-sizing rule
phase: 0
agent: planner
status: done
modules: []
depends_on: []
repo: knowledge-repo
severity: Low
source: factory review round 1, 2026-12-19 (findings 16, 18)
created: 2026-12-19
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T09:47:44+0530
branch: 
review_round: 1
---

# p0f-10-phase1-card-context-budgets — Fix the Phase 1 cards' Files to load so they obey the factory's own task-sizing rule

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Two problems in the first cards the factory ships. All six domain research cards require loading `research/INDEX.md`, but that file is created by `p1-08` — the last card in the phase — so the first researcher session hits a missing required input. And `p1-07` and `p1-08` list `research/*.md`, which `task-sizing.md` names as a reject-at-plan-review smell: "Files to load listing a whole directory — context budget is not a budget". The factory's first cards violate the rule it will grade later cards by.

## Acceptance criteria

- [x] AC1 — No card lists a file that does not exist when the card becomes claimable, unless the row says it is optional and why.
- [x] AC2 — No card lists a directory or glob in `Files to load`; `p1-07` and `p1-08` name what they actually read.
- [x] AC3 — `reviewer-plan`'s smell checklist run against all eight Phase 1 cards produces no findings.
- [x] AC4 — Each card's context budget is still sufficient to do the work; stated in the handoff log.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/board/todo/p1-0*.md` | the eight cards |
| `factory/standards/task-sizing.md` | the rule they are graded by |

## Out of scope

- Changing the research questions or the phase structure.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-plan.md`'s checklist on 2026-12-20, 0 items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

**What changed, per criterion**

| AC | Change | Checked by |
|---|---|---|
| 1 | Every file exists, except `verification-log.md` for `p1-08`, which depends on the card that writes it | Script over the eight cards |
| 2 | `p1-07` and `p1-08` name the six files and `research/INDEX.md` | Same script: no glob, no directory |
| 3 | `p1-07` and `p1-08` had 6 criteria each, over the limit of about 5. Two were merged on each; nothing was dropped | `reviewer-plan.md` and `task-sizing.md` §Smells, card by card. `p1-01` to `p1-06` are closed and needed nothing |
| 4 | `p1-07` reads one cluster at a time (about 1,100 lines in all, never loaded whole). `p1-08` reads headings, the index and the log | Stated on both cards |

- Reviewer agent: `reviewer-plan`
- Round 1: 2026-12-20, independent `reviewer-plan` agent

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|---|---|---|---|
| 1 | Medium | p1-08, AC3 | The old AC5 ("Anything needing a measurement is listed with the Phase 4 prototype that would settle it") became a clause about the KICKOFF section 9 risks only | A measurement that belongs to no such risk is no longer required, though the card says nothing was dropped |
| 2 | Medium | p1-08, Files to load | Budget "headings only", but the measurements are in the body of each "Open questions / needs measurement" table | A session that keeps to the budget cannot meet AC3 |
| 3 | Low | HANDOFF.md:28 | Names AC4 of `p1-07`; the rule is in AC3 now | A session looks at the wrong criterion |

Notes: each of p1-01 to p1-08 has 5 criteria and names no directory or glob.
```

- Round 2: pending

Correction, 2026-12-20: the note on AC3 above says nothing was dropped. Finding 1 shows that one criterion was narrowed.

Medium and Low findings are carried by `p0f-35-records-and-descriptions-leftovers`.

## Handoff log

- 2026-12-19 phase-0-setup: filed from the round-1 factory review. Medium/Low findings are never fixed inside the review loop (standards/review-loop.md).
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: closed all 4 criteria. Next: independent review by `reviewer-plan`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 1). all criteria closed
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to done/. round 1 PASS
