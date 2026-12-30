---
id: p0f-67-faster-card-cycle.m7-one-ci-check
title: "One CI-run check for both merge paths: release.sh --merge --ci passes --ci to merge-card.sh and drops its copy"
phase: 0
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [factory/scripts/release.sh, factory/scripts/merge-card.sh, factory/scripts/tests/merge-card.sh]
depends_on: [p0f-67-faster-card-cycle.m5-merge-card-suite-ci]
milestone: side
repo: knowledge-repo
severity: Low
source: p0f-67-faster-card-cycle.m5-merge-card-suite-ci, its AC1 ("the check is shared, not copied ... or the card says why not"), 2026-12-31
created: 2026-12-31
claimed_by: s-Prashants-MacBook-Pro-f3ccb5d7
claimed_at: 2026-12-31T02:02:11+0530
branch: 
---

# p0f-67-faster-card-cycle.m7-one-ci-check — one CI-run check for both merge paths

## INDEX
1. [Why](#why)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Pre-flight](#pre-flight)
5. [Review](#review)
6. [Handoff log](#handoff-log)

## Why

`merge-card.sh --ci <run-url>` (card m5) checks the branch head's CI run the way `release.sh --merge --ci` does:
Success, that exact commit, a head that contains main. m5 could not share the check: `release.sh` and `lib.sh` were
outside its modules. So the check exists twice, in `release.sh` §--ci and in `merge-card.sh` after the fetch, and
the two can drift.

## Acceptance criteria

- [ ] AC1 — `release.sh --merge --ci <url>` passes `--ci <url>` to `merge-card.sh` (not `--tested`) and has no CI-page
  check of its own; the closure line still names the run and the suite.
- [ ] AC2 — The checks in `tests/merge-card.sh` for `release.sh --ci` (another commit, Failure, unreadable page, head
  without main, already merged) pass unchanged; every file in `factory/scripts/tests/` exits 0 under /bin/bash 3.2.
- [ ] AC3 — The `merge-card.sh` header no longer says `release.sh` keeps a copy.

## Files to load

| Path | Why |
|---|---|
| `factory/scripts/release.sh` §--ci, §--merge | the copy to remove |
| `factory/scripts/merge-card.sh` (header, the `--ci` block) | the check to keep |

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7 (implementer of m5): filed. Not claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7: claimed.
