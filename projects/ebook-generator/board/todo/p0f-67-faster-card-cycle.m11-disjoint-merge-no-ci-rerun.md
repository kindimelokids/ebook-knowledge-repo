---
id: p0f-67-faster-card-cycle.m11-disjoint-merge-no-ci-rerun
title: "Merge without a second CI wait when master's new commits are disjoint from the card"
phase: 0
agent: implementer
reviewer: reviewer-code
status: todo
modules: [factory/scripts/merge-card.sh, factory/scripts/tests/merge-card.sh, factory/standards/definition-of-done.md]
depends_on: [p0f-67-faster-card-cycle.m7-one-ci-check, p0f-67-faster-card-cycle.m4-merge-refusal-tests, p0f-67-faster-card-cycle.m9-tested-and-refetch, p0f-64-closers-merge-in-own-worktree.m2-gathered, p0f-68-merge-and-review-use-ci, p0f-67-faster-card-cycle.f2-round2-merge-path, p0f-55-lean-review.m3-gathered]
milestone: side
repo: knowledge-repo
severity: Medium
source: p0f-67-faster-card-cycle.m10-post-review-merge-wait §Design (option C, owner-delegated 2026-12-31: recommended option)
created: 2026-12-31
claimed_by:
claimed_at:
branch:
---

# p0f-67-faster-card-cycle.m11-disjoint-merge-no-ci-rerun — merge without a second CI wait when master's new commits are disjoint

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Today `merge-card.sh --suite … --ci/--tested` refuses (exit 1 at the `--ci` check, exit 5 at the tree check) when
origin's main moved after the branch head's CI run, so the closer merges main into `card/<id>` and waits ~7 min for a
new full CI run, sometimes twice (m10 §Measured: 7.6 / 13.7 / 6.4 min). In all four measured merge-ups no file changed
on both sides; in two, one test main brought in reached the card's change, and it alone needed to run on the merge. After this card, a disjoint merge goes straight through with the narrow suite
on the exact merged tree, and master's own CI run of the pushed merge commit is the full suite on it. Anything not
provably disjoint keeps today's refusal.

## Acceptance criteria

- [ ] AC1 — Test first: cases in `factory/scripts/tests/merge-card.sh`, committed and failing before the script change.
  Given a branch head H with a Success `--ci` run (fixture page) and `--suite`, and origin's main ahead of H's merge base by
  commits that change only files F: (a) F shares no file with the card's diff → merged and pushed, the result line says
  `disjoint`; (b) F holds a file the card changed → refused as today (exit 1 or 5, nothing pushed); (c) F holds a global
  file (`package.json`, `package-lock.json`, `tsconfig*.json`, `.github/**`, any file outside `src/` and `test/` but
  `tests/PENDING`) → refused; (d) the newest completed CI run of main's head, read from a fixture, is not Success →
  refused, naming the full path (main merged in, new CI run); (e) a test in F, or a test that reaches (`lib.sh`
  `app_tests_reaching`) both a file in F and a file the card changed, fails on the merge → exit 5, nothing pushed.
- [ ] AC2 — On the disjoint path the merge result runs `--suite`, then every runnable test in F and every test reaching
  both sides; the result line lists them. The existing refusals in `tests/merge-card.sh` pass unchanged; every file in
  `factory/scripts/tests/` exits 0 under /bin/bash 3.2.
- [ ] AC3 — `definition-of-done.md` §Merging in your own worktree and the `merge-card.sh` header state the disjoint path:
  which checks it keeps (full suite on the branch head before review; `--suite`, F's tests and the tests reaching both sides
  on the exact merged tree before push; the exact tree pushed; the full suite on that commit by master's CI after push) and the one it
  moves (full suite on the merged tree before push → after push); the closure line names master's run of the merge commit.
- [ ] AC4 — Re-measure (m10's AC3): the next three light-tier `p6-` code cards after this card's merge are measured the
  way `p0f-67-faster-card-cycle.m3-measure-the-cycle` §Measured does (or the card says why they cannot be), and their
  release → merge is stated against 15.2 / 45.3 / 12.6 min, with which of them took the disjoint path.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/board/*/p0f-67-faster-card-cycle.m10-post-review-merge-wait.md` §Finding, §Design | the rule, the measured overlap, the chosen option |
| `factory/scripts/merge-card.sh` (header, the `--ci` block, the loop at the tree check) | the two refusals to relax |
| `factory/scripts/lib.sh` `app_tests_reaching` | the reach used for (e); read only |
| `factory/scripts/tests/merge-card.sh` | fixtures for the `--ci` page and the refusals |
| `factory/standards/definition-of-done.md` §Merging in your own worktree | the rule text |

## Out of scope

- `release.sh`: after m7 it passes `--ci` to `merge-card.sh` and keeps no check of its own → none needed.
- Merging main into the branch during review (option A) and a GitHub merge queue (option B) → rejected in m10 §Design.
- Reverting a merge that master's CI later fails → the normal bug-card path (Critical), none yet.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-6ecbcbef (implementer of `p0f-67-faster-card-cycle.m10-post-review-merge-wait`): filed from m10 §Design, option C
  (owner-delegated 2026-12-31: recommended option). `depends_on` lists every open card holding one of its modules. Not claimed.
