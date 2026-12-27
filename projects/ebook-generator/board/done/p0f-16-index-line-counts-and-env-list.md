---
id: p0f-16-index-line-counts-and-env-list
title: Refresh the standards index line counts and document every environment variable
phase: 0
agent: janitor
status: done
modules: []
depends_on: []
repo: knowledge-repo
severity: Low
source: factory review round 2, 2026-12-19 (finding 8, and the env-list half of 9)
created: 2026-12-19
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T09:40:35+0530
branch: card/p0f-16-index-line-counts-and-env-list
review_round: 1
---

# p0f-16-index-line-counts-and-env-list — Refresh the standards index line counts and document every environment variable

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`standards/INDEX.md` budgets `claim-protocol.md` at ~95 lines; it is 135 after the round-1 fixes. `index-first.md` says the count exists "so a session can budget context before opening anything", so a session budgeting from this table loads 40% more than planned. Separately, `FACTORY_CLAIM_ATTEMPTS` is documented in `README.md` but missing from `factory/INDEX.md`'s environment-override list.

## Acceptance criteria

- [x] AC1 — Every line count in `standards/INDEX.md` matches the file, within a stated tolerance.
- [x] AC2 — Every `FACTORY_*` variable any script reads appears in `factory/INDEX.md`'s list; verified by grepping the scripts.
- [x] AC3 — A check that catches both kinds of drift is added to `cleanup.sh`'s drift section, or the counts are replaced by something that cannot go stale.

## Files to load

| Path | Why |
|---|---|
| `factory/standards/INDEX.md` | the counts |
| `factory/INDEX.md` | the env list |
| `factory/scripts/*.sh` | the variables actually read |

## Out of scope

- Rewriting the indexes' structure.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-plan.md`'s checklist on 2026-12-20, 0 items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

**What changed, per criterion**

| AC | Change | Checked by |
|---|---|---|
| 1 | The seven counts are right, as `~N`, meaning within 10% | `cleanup.sh`: no drift |
| 2 | `factory/INDEX.md` lists all eight variables | `cleanup.sh`, which searches the scripts |
| 3 | `cleanup.sh` checks both, for every `INDEX.md` with a line-count column | `tests/board-scripts.sh` "16 AC1" and "16 AC3" |

- Reviewer agent: `reviewer-plan`
- Round 1: 2026-12-20, independent `reviewer-plan` agent

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|---|---|---|---|
| 1 | Medium | cleanup.sh:166-175 | The line-count check never looks at the column header: any number in the last column counts, and a row with two links measures the last one | Three false alarms reproduced: a `Cards` column, a `Failures` column, a "superseded by" link |
| 2 | Low | cleanup.sh:175 | A `Lines` column that is not last is never checked | Reproduced |

Notes: five of the 05 and 16 checks fail on the earlier cleanup.sh.
```

- Round 2: pending

Medium and Low findings are carried by `p0f-32-cleanup-false-and-missed-reports`.

## Handoff log

- 2026-12-19 phase-0-setup: filed from the round-2 factory review. Medium/Low findings are never fixed inside the review loop (standards/review-loop.md).
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: closed all 3 criteria. `FACTORY_CLAIM_ATTEMPTS` had already been listed before this card was started. Next: independent review by `reviewer-plan`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 1). all criteria closed
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to done/. round 1 PASS
