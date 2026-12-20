---
id: p0f-13-dry-run-report-stale
title: Re-run the dry run against the fixed scripts and replace the stale evidence
phase: 0
agent: janitor
status: in-progress
modules: []
depends_on: []
repo: knowledge-repo
severity: Medium
source: factory review round 2, 2026-12-19 (finding 5)
created: 2026-12-19
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T09:48:03+0530
branch: 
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

- [ ] AC1 — Every observed-behaviour quote in the report matches what the current scripts emit, verbatim.
- [ ] AC2 — The concurrent-claim race, the dependency guard, the blocked exit, the retry path and the rewind path are each re-run against the current scripts and re-recorded.
- [ ] AC3 — The report states which commit of the scripts it was produced against.
- [ ] AC4 — Any test that can no longer be reproduced is removed rather than left asserting a stale result.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/board/dry-run-report.md` | the stale evidence |
| `factory/scripts/claim.sh`, `release.sh`, `lib.sh` | current behaviour |

## Out of scope

- Re-testing anything the report already lists under "Not verified here".

## Review

- Reviewer agent: `reviewer-plan`
- Round 1: pending
- Round 2: pending

## Handoff log

- 2026-12-19 phase-0-setup: filed from the round-2 factory review. Medium/Low findings are never fixed inside the review loop (standards/review-loop.md).
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
