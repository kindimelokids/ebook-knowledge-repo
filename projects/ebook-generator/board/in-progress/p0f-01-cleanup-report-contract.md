---
id: p0f-01-cleanup-report-contract
title: Make cleanup.sh's report-only promise true, and the cleanup skill's claims accurate
phase: 0
agent: janitor
status: in-progress
modules: []
depends_on: []
repo: knowledge-repo
severity: Medium
source: factory review round 1, 2026-12-19 (findings 7, 19, 20)
created: 2026-12-19
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T09:39:11+0530
branch: card/p0f-01-cleanup-report-contract
---

# p0f-01-cleanup-report-contract — Make cleanup.sh's report-only promise true, and the cleanup skill's claims accurate

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Three claims about cleanup are false as written. `cleanup.sh` says "Reports by default. Changes nothing without --apply", but `kr_sync_report` runs `git merge --ff-only` on every invocation, so a report-only run can move card files in the working tree. `skills/cleanup/SKILL.md` claims branches are deleted "local **and remote**" and that cleanup removes untracked temp files directly — no script does either. And the worktree-branch match uses an unanchored `grep`, so `card/p1-1` matches a worktree on `card/p1-10`.

## Acceptance criteria

- [ ] AC1 — A report-only `cleanup.sh` run leaves `HEAD`, the index, and the working tree byte-identical; verified by capturing `git rev-parse HEAD` and `git status --porcelain` before and after while the checkout is behind origin.
- [ ] AC2 — The report still tells the reader when the local board is behind origin, so a report is never silently stale.
- [ ] AC3 — `skills/cleanup/SKILL.md` describes only what the scripts actually do; any remote-branch or temp-file deletion is either implemented or removed from the checklist.
- [ ] AC4 — A worktree on `card/p1-10` is not reported as blocking the deletion of merged branch `card/p1-1`; covered by a test with both branches present.

## Files to load

| Path | Why |
|---|---|
| `factory/scripts/cleanup.sh` | the false guarantee and the unanchored match |
| `factory/scripts/lib.sh` (`kr_sync_report`) | the fast-forward in report mode |
| `factory/skills/cleanup/SKILL.md` | the overstated checklist |

## Out of scope

- Changing what `--apply` removes. Only the report-mode contract and the documentation are in scope.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending
- Round 2: pending

## Handoff log

- 2026-12-19 phase-0-setup: filed from the round-1 factory review. Medium/Low findings are never fixed inside the review loop (standards/review-loop.md).
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
