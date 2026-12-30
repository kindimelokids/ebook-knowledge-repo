---
id: p0f-67-faster-card-cycle.m5-merge-card-suite-ci
title: "merge-card.sh --suite narrows the merge suite only with the branch head's passing CI run, as release.sh does"
phase: 0
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [factory/scripts/merge-card.sh, factory/scripts/tests/merge-card.sh, factory/standards/definition-of-done.md]
depends_on: [p0f-67-faster-card-cycle]
milestone: side
repo: knowledge-repo
severity: Medium
source: review of p0f-67-faster-card-cycle round 2, finding 3, 2026-12-30
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-f3ccb5d7
claimed_at: 2026-12-31T00:12:05+0530
branch: 
---

# p0f-67-faster-card-cycle.m5-merge-card-suite-ci — merge-card.sh --suite narrows the merge suite only with the branch head's passing CI run, as release.sh does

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

Source: review of `p0f-67-faster-card-cycle` round 2, finding 3 (Medium), word for word:

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 3 | Medium | factory/scripts/merge-card.sh:73; definition-of-done.md:51-53 | Only `release.sh` makes a narrower suite need a CI run. `merge-card.sh --suite '<cmd>'` still merges with any suite and no CI or `--tested` check. DoD says "Run `merge-card.sh <id>`, or `release.sh --merge`", and then that `--suite` needs `--ci`, a flag `merge-card.sh` rejects. Chain cards must use `merge-card.sh` directly. At least 6 done cards' closures record exactly `merge-card.sh --suite <narrow>`. This is Medium, not High: the head's full-suite CI run before review is now required, so what is left is only drift from main. | `merge-card.sh X --suite 'npx tsc --noEmit'` merges and pushes a merge result whose full suite never ran. A test broken by the card combined with main's newer commits is first seen when CI turns master red. |

## Goal

`release.sh --merge` takes a narrower `--suite` only with `--ci <run-url>`; `merge-card.sh`, which chain cards must call directly, still takes any `--suite`. Make the rule hold on both paths. Factory script card; reviewer `reviewer-code`.

## Acceptance criteria

- [ ] AC1 — `merge-card.sh <id> --suite '<cmd>'` is refused (nothing fetched, merged or pushed) unless it also gets the
  branch head's CI run (`--ci <run-url>`, checked as `release.sh` checks it: Success, that exact commit, the head contains
  main) or `--tested <commit>` from a caller that checked it; the check is shared, not copied (one function in `lib.sh`
  or one script both call), or the card says why not.
- [ ] AC2 — Self-tests: `merge-card.sh --suite` with no CI refused; with a run of another commit refused; with the
  head's passing run it merges; each fails without the change.
- [ ] AC3 — `definition-of-done.md` §Merging in your own worktree describes the same rule for both commands, at most 300
  lines with an exact INDEX; every file in `factory/scripts/tests/` exits 0 under /bin/bash 3.2.

## Files to load

| Path | Why |
|---|---|
| `factory/scripts/merge-card.sh` (header, option parsing) | the defect |
| `factory/scripts/release.sh` §--ci | the check to share |
| `factory/standards/definition-of-done.md` §Merging in your own worktree | the rule as written |

## Out of scope

- Rewriting closures of cards already done.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-b97dc851 (implementer of `p0f-67-faster-card-cycle`, at its round-2 split; owner-delegated 2026-12-30:
  recommended option): filed from the round 2 review. Not claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7: claimed.
