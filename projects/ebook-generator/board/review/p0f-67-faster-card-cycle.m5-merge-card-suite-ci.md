---
id: p0f-67-faster-card-cycle.m5-merge-card-suite-ci
title: "merge-card.sh --suite narrows the merge suite only with the branch head's passing CI run, as release.sh does"
phase: 0
agent: implementer
reviewer: reviewer-code
status: review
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
review_round: 1
review_lines: 1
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

- [x] AC1 — `merge-card.sh <id> --suite '<cmd>'` is refused (nothing fetched, merged or pushed) unless it also gets the
  branch head's CI run (`--ci <run-url>`, checked as `release.sh` checks it: Success, that exact commit, the head contains
  main) or `--tested <commit>` from a caller that checked it; the check is shared, not copied (one function in `lib.sh`
  or one script both call), or the card says why not.
- [x] AC2 — Self-tests: `merge-card.sh --suite` with no CI refused; with a run of another commit refused; with the
  head's passing run it merges; each fails without the change.
- [x] AC3 — `definition-of-done.md` §Merging in your own worktree describes the same rule for both commands, at most 300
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

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (factory script card) on 2026-12-31, 1 item fixed
  (the header's exit 1 and exit 5 lines did not name the new refusals).

## Review

- Reviewer agent: `reviewer-code`
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-b97dc851 (implementer of `p0f-67-faster-card-cycle`, at its round-2 split; owner-delegated 2026-12-30:
  recommended option): filed from the round 2 review. Not claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7: done, to review. Tests first (ce0fcec2: on the old script 18 new
  checks fail, the 252 others pass), then the fix. `merge-card.sh` takes `--ci <run-url>` and checks it after the fetch
  as `release.sh` does (Success, that exact commit, a head that contains main); with `--suite` it then holds the head
  as `--tested` does. A `--suite` with neither `--ci` nor `--tested` is refused before the fetch (exit 1), except a card
  that origin's main already holds as last fetched: it ends "already merged" with nothing run, which keeps
  `release.sh --merge --ci --suite` on an already merged card working (it passes no `--tested` then; a check covers it).
  `--ci` with `--tested` is refused. AC1, why the check is copied, not shared: `lib.sh` and `release.sh` are outside
  this card's modules, so `release.sh` keeps its copy; filed `p0f-67-faster-card-cycle.m7-one-ci-check` (release.sh
  passes `--ci` through and drops its copy). The older checks about the merge itself now run `merge-card.sh` with its
  full suite, `npm test`, through an npm whose `test` runs the command they name (a wrapper in the test file). DoD
  §Merging in your own worktree states the rule for both commands, 300 lines, INDEX unchanged. `tests/merge-card.sh`:
  270 ok, 0 failures under /bin/bash 3.2; the full `factory/scripts/tests/` run is in the release note.
- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7: every file in `factory/scripts/tests/` under /bin/bash 3.2 at 22d6249d:
  0 failures in all but board-scripts (941 ok, 1 FAIL: `17 AC1 attempts '4x' is refused`, a 10-second timing cap in a
  claim.sh check, outside this card; 0 failures rerun alone; details in `bug-split-sh-reviewer-field`'s handoff log).
- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7: released to review/ (round 1). merge-card.sh --suite needs --ci <run-url> or --tested; DoD agrees; merge-card tests 270/0; check copied, follow-up m7 filed
