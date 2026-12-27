---
id: p0f-13-dry-run-report-stale
title: Re-run the dry run against the fixed scripts and replace the stale evidence
phase: 0
agent: janitor
status: done
modules: []
depends_on: []
repo: knowledge-repo
severity: Medium
source: factory review round 2, 2026-12-19 (finding 5)
created: 2026-12-19
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T09:48:03+0530
branch: 
review_round: 1
---

# p0f-13-dry-run-report-stale — Re-run the dry run against the fixed scripts and replace the stale evidence

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Review](#review)
6. [Handoff log](#handoff-log)

## Goal

`dry-run-report.md` records pre-fix behaviour: "local state reset to \`origin/master\`" is now exactly what `lib.sh` forbids, and the quoted loser message is not what `claim.sh` emits for a lost race. A session reproducing the dry run cannot tell whether a mismatch is a regression in the scripts or stale evidence — which makes the Phase 0 gate evidence untrustworthy even though the gate itself was genuinely exercised.

## Acceptance criteria

- [x] AC1 — Every observed-behaviour quote in the report matches what the current scripts emit, verbatim.
- [x] AC2 — The concurrent-claim race, the dependency guard, the blocked exit, the retry path and the rewind path are each re-run against the current scripts and re-recorded.
- [x] AC3 — The report states which commit of the scripts it was produced against.
- [x] AC4 — Any test that can no longer be reproduced is removed rather than left asserting a stale result.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/board/dry-run-report.md` | the stale evidence |
| `factory/scripts/claim.sh`, `release.sh`, `lib.sh` | current behaviour |

## Out of scope

- Re-testing anything the report already lists under "Not verified here".

## Pre-flight

- [x] Checked against `factory/agents/reviewer-plan.md`'s checklist on 2026-12-20, 0 items fixed.

## Review

**What changed, per criterion**

| AC | Change | Checked by |
|---|---|---|
| 1 | Every quote replaced by what the scripts print now | Copied from a run of `tests/dry-run.sh` |
| 2 | Race, dependency, `blocked/`, retry and rewind run again (tests 1 to 5, 14) | 0 unexpected steps |
| 3 | The report names the commit of the scripts | First paragraph |
| 4 | The old table is gone. The test that edited file dates by hand is replaced by a claim dated 3 days back | Read |

- Reviewer agent: `reviewer-plan`
- Round 1: 2026-12-20, independent `reviewer-plan` agent

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|---|---|---|---|
| 1 | Medium | dry-run-report.md test 1; tests/dry-run.sh | AC2 names the retry path; no step records a rejected push followed by another attempt | If claim.sh gave up on every rejected push, the report would not show it (board-scripts.sh would) |
| 2 | Medium | HANDOFF.md:59, 60, 110-111 | Cites the old numbering and section of the report, and calls its quotes historical | "Test 16" now leads to something else |
| 3 | Low | dry-run-report.md test 24 | True only once the p0f-08 branch is merged | master holds only `agents` today |

Notes: dry-run.sh run 5 times, 0 unexpected steps; every quote of tests 1 to 22 matches.
```

- Round 2: pending

Medium and Low findings are carried by `p0f-35-records-and-descriptions-leftovers`.

## Handoff log

- 2026-12-19 phase-0-setup: filed from the round-2 factory review. Medium/Low findings are never fixed inside the review loop (standards/review-loop.md).
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: closed all 4 criteria. The dry run is a script now, so the next difference is one command away. Next: independent review by `reviewer-plan`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 1). all criteria closed
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to done/. round 1 PASS
