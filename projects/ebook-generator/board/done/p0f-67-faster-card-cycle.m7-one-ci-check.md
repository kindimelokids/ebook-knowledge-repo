---
id: p0f-67-faster-card-cycle.m7-one-ci-check
title: "One CI-run check for both merge paths: release.sh --merge --ci passes --ci to merge-card.sh and drops its copy"
phase: 0
agent: implementer
reviewer: reviewer-code
status: done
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
review_round: 1
review_lines: 1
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

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (factory script card) on 2026-12-31, 1 item fixed
  (three more `merge-card.sh` lines, header and refusal message, still said `release.sh --merge --ci` used `--tested`).

| AC | Evidence | Met |
|---|---|---|
| AC1 | `release.sh` §--merge: `[ -z "$CI" ] \|\| set -- "$@" --ci "$CI"`; the `--ci` block (curl, page, Success, head contains main) and `--tested` are gone. Checks `m7 AC1 ...` in `tests/merge-card.sh`: no `curl`/`Status Success` in `release.sh`, `--ci "$CI"` given and no `--tested`; a run of another commit is refused by `merge-card.sh` (exit 1, `merge-card.sh exited 1`, names the head, nothing pushed, board unmoved); `--ci` without `--suite` merges, reads the page once, and the closure names the full suite and the run. Failed first: 4 failures at f72aabc8 | yes |
| AC2 | The `round 1 High 2` and `m5 AC1` release.sh `--ci` checks (another commit, Failure, unreadable page, head without main, already merged) unchanged and passing. /bin/bash 3.2: `tests/merge-card.sh` 281 ok, 0 failures; `tests/chain.sh` 195 ok, 0 failures; `tests/any-tool.sh` 158 ok, exit 0; `tests/board-scripts.sh` (claim, release, split, worktree, cleanup) 942 ok, 0 failures, exit 0 | yes |
| AC3 | `merge-card.sh` header: "This is the one CI-run check: release.sh --merge --ci passes its run here as --ci and checks nothing itself"; check `m7 AC3` | yes |

## Review

- Reviewer agent: `reviewer-code`
- Round 1: PASS, 2026-12-31

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|

No findings at any severity.

Notes:
- Full tier; commits f72aabc8, e2aba93f, 97433272; diff inside the card's declared modules.
- No check lost: merge-card.sh:166-182 does every check the removed release.sh block did (head found, skip when already in main, head contains main, page readable, run of this commit, Status Success), at the same point, before anything is merged or the board moves.
- Failure paths: a refused `--ci` exits 1 and release.sh:360-367 exits before the board moves; card stays in review/, nothing pushed.
- No `--tested` left in release.sh; DoD:54 and factory/INDEX.md:88 still accurate.
- Docs: no two-place check described anywhere; merge-card.sh header and NARROW_MSG updated (AC3).
- tests/merge-card.sh 281 ok; tests/chain.sh 216 ok; both exit 0 under /bin/bash 3.2.
- Mutants caught: head-contains-main dropped (4 failures); release.sh passing --tested (20); merge-card.sh exit swallowed (2).
````

- Closure: Passed (round 1, `VERDICT: PASS`), 2026-12-31. No findings, so nothing to fold or file; a factory script card on knowledge-repo master, nothing to merge in the app.

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7 (implementer of m5): filed. Not claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7: released to review/ (round 1). release.sh --merge --ci passes --ci to merge-card.sh; one CI check. Tests: merge-card 281/0, chain 195/0, any-tool 158 exit 0, board-scripts 942/0
- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7: released to done/. round 1 PASS
