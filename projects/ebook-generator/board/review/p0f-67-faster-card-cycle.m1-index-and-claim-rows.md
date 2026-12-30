---
id: p0f-67-faster-card-cycle.m1-index-and-claim-rows
title: "factory/INDEX.md and claim-protocol.md describe pre-review.sh --tests/--write, merge-card.sh --result, release.sh --merge and claim.sh's scope warning"
phase: 0
agent: implementer
reviewer: reviewer-spec
status: review
modules: [factory/INDEX.md, factory/standards/claim-protocol.md]
depends_on: [p0f-67-faster-card-cycle]
milestone: side
repo: knowledge-repo
severity: Medium
source: p0f-67-faster-card-cycle, found by its author (files outside its modules:), 2026-12-30
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-ab3cb2d4
claimed_at: 2026-12-31T01:42:38+0530
branch: 
review_round: 1
review_lines: 1
---

# p0f-67-faster-card-cycle.m1-index-and-claim-rows — the two files p0f-67 could not edit

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`p0f-67-faster-card-cycle` changed four scripts whose rows in `factory/INDEX.md` and lines in `claim-protocol.md` now say
less than the scripts do. Both files were outside its `modules:`, so its author left them as they were (owner-delegated
2026-12-30: recommended option). Nothing is wrong in them, only incomplete: the `pre-review.sh` row ends "Read-only",
which is true only without `--write`. Factory document card; reviewer `reviewer-spec`.

## Acceptance criteria

- [ ] AC1 — `factory/INDEX.md`'s `scripts/pre-review.sh` row names `--tests` (runs the card's tests: changed, under a
  module, or reaching one through an import, a helper or the running app; `tests/PENDING` skipped), `--runner '<command>'`, `--write` (writes the Pre-flight block and
  a handoff line into an in-progress card; read-only otherwise) and the `REVIEW` tier line; its tests row names the
  card's tests, the AC table and the tier as well as the five checks.
- [ ] AC2 — `factory/INDEX.md`'s `scripts/merge-card.sh` row names `--result <file>`, and its `release.sh` row (or the
  row that lists `release.sh`) names `done --merge [--ci <run-url> [--suite '<command>']]`: merge, closure line and release
  in one commit, exiting with `merge-card.sh`'s code on a failed merge; `--suite` only with `--ci`, the branch head's CI run;
  and `merge-card.sh --tested <commit>`.
- [ ] AC3 — `claim-protocol.md` §Exit codes, row 0, says a code card's claim may print a `WARN` naming paths outside its
  `modules:` (named in its Files to load or criteria, or tests on main that import a module it declares), and that the
  claim stands; the advice is to widen `modules:` before work starts or release for a re-cut. `factory/INDEX.md`'s
  `scripts/claim.sh` row says the same in a clause.
- [ ] AC4 — The two files keep their INDEX exact and stay at most 300 lines; `factory/scripts/tests/board-scripts.sh`
  (index drift, test 16) and `any-tool.sh` pass.

## Files to load

| Path | Why |
|---|---|
| `factory/INDEX.md` §the scripts table | the rows to complete |
| `factory/standards/claim-protocol.md` §Exit codes | row 0 |
| `factory/scripts/pre-review.sh`, `merge-card.sh`, `release.sh`, `claim.sh` (headers only) | what the rows describe |

## Out of scope

- Any change to the scripts themselves.

## Pre-flight

- AC1: `factory/INDEX.md` pre-review.sh row names `--tests`, `--runner`, `--write`, the `REVIEW` line; tests row names card tests, AC table, tier. Met.
- AC2: merge-card.sh row names `--result` and `--tested`; release.sh row names `done --merge [--ci [--suite]]`. Met.
- AC3: claim-protocol.md exit-code row 0 and the claim.sh row carry the `WARN` clause. Met.
- AC4: INDEX.md 117 lines, claim-protocol.md 273 (INDEX unchanged); any-tool.sh, chain.sh and pre-review.sh (the tests that grep these files) pass under /bin/bash 3.2; cleanup.sh shows no drift for factory/ (board-scripts.sh not run, by brief). Met.
- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-31, 0 items fixed.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-b97dc851 (implementer of `p0f-67-faster-card-cycle`; owner-delegated 2026-12-30:
  recommended option): filed. Not claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-ab3cb2d4: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-ab3cb2d4: released to review/ (round 1). round 1 ready
