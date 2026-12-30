---
id: p0f-67-faster-card-cycle.m5-merge-card-suite-ci
title: "merge-card.sh --suite narrows the merge suite only with the branch head's passing CI run, as release.sh does"
phase: 0
agent: implementer
reviewer: reviewer-code
status: done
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
- Round 1: PASS, 2026-12-31

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | factory/scripts/merge-card.sh:39-40, 54-57, 149-152; factory/standards/definition-of-done.md:54 | `--tested <commit>` is accepted from any caller with no check at all. The refusal message tells a direct caller about `--tested` as the way past it, and the DoD says "`merge-card.sh` also takes a checked `--tested <commit>`". Nothing enforces "checked". AC1 allows a `--tested` "from a caller that checked it", so this is Medium, not High. Also, because the tree check forces merge tree = head tree, the only gap left is that no CI run exists. | Reproduced in a sandbox: `merge-card.sh x --suite 'echo NARROW-RAN' --tested card/x` with no CI run anywhere: the narrow suite ran, then `OK merged card/x into master ... and pushed`, exit 0. A chain-card closer refused for a bare `--suite` follows the message and lands a merge whose full suite never ran. |
| 2 | Medium | factory/scripts/merge-card.sh:161 (no test in factory/scripts/tests/merge-card.sh) | The re-check after the fetch ("origin's main, fetched now, does not hold card/<id> after all") has no test. A mutant that replaces it with `true` passes all 270 checks. | If origin's main was rewound after the last fetch (a force-push or a reverted merge), the stale refs pass the pre-fetch check. Without this guard, a bare `--suite` would then really merge and push on only the narrow suite. If the guard regresses, no test fails. |
| 3 | Low | factory/scripts/merge-card.sh:153-161 vs 227-228, 283 | In the no-CI `--suite` path, the check that the card is in main reads `card/<id>` by name, and `merge()` later reads the name again. The `--ci` path sets the `--tested` tree only when the head is not in main, so nothing pins the commit here. | A commit lands on the local `card/<id>` during the worktree-add window, which only happens with two sessions on one card. That commit is merged and pushed with only the narrow suite run. |
| 4 | Low | factory/scripts/merge-card.sh:154-155 | The pre-fetch refusal drops `MAIN_ERR`. When origin has both main and master and no HEAD, release.sh's `chain_main` picks main, but merge-card's `resolve_main` fails. | `release.sh X done --merge --ci <url> --suite S` on an already-merged card is refused with "needs --ci <run-url>" although `--ci` was given. The real cause (set FACTORY_APP_MAIN) is not shown. |
| 5 | Low | factory/standards/split-code-cards.md:162 | The chain closer's exit-1 row does not list the new exit-1 causes: a `--suite` with no CI run, or a `--ci` run that was refused. This file is outside the card's modules. | A chain closer whose `--ci` is refused (head lacks main) looks the cause up in the table and does not find it. |
| 6 | Low | board/review/p0f-67-faster-card-cycle.m5-merge-card-suite-ci.md, Handoff log | The handoff log names the tests-first commit as `ce0fcec2`, which does not exist in the repo; the brief's `1d6f15b4` does not exist either. The commits that exist are 9195ff59 (tests) and 3072447e (fix). | An auditor following the log to check failing-first gets "unknown revision". |

Notes:
- tests/merge-card.sh 270 ok, 0 FAIL; other self-tests green (pending-rule's 1 FAIL is the clone's missing sibling ebook-app).
- Mutants: 7 of 8 killed; only the post-fetch re-check survived (finding 2).
- Copied CI check acceptable per AC1's own words; follow-up m7-one-ci-check filed.
- release.sh paths into merge-card.sh all still work; tests first; DoD 300 lines, INDEX unchanged.
````

- Closure: Passed (round 1, `VERDICT: PASS`), 2026-12-31. L6 folded now (coordinator exception to rule 6, 2026-12-31):
  the handoff log's shas corrected. M1, M2, L3, L4 and L5 filed as one card in `todo/`:
  `p0f-67-faster-card-cycle.m9-tested-and-refetch`. Earlier follow-up: `p0f-67-faster-card-cycle.m7-one-ci-check`.

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-b97dc851 (implementer of `p0f-67-faster-card-cycle`, at its round-2 split; owner-delegated 2026-12-30:
  recommended option): filed from the round 2 review. Not claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7: done, to review. Tests first (9195ff59: on the old script 18 new
  checks fail, the 252 others pass), then the fix (3072447e). `merge-card.sh` takes `--ci <run-url>` and checks it after the fetch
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
- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7: every file in `factory/scripts/tests/` under /bin/bash 3.2 at d3d71924:
  0 failures in all but board-scripts (941 ok, 1 FAIL: `17 AC1 attempts '4x' is refused`, a 10-second timing cap in a
  claim.sh check, outside this card; 0 failures rerun alone; details in `bug-split-sh-reviewer-field`'s handoff log).
- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7: released to review/ (round 1). merge-card.sh --suite needs --ci <run-url> or --tested; DoD agrees; merge-card tests 270/0; check copied, follow-up m7 filed
- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7: round 1 PASS (2 Medium, 4 Low). L6 folded on the coordinator's word: the
  shas above were from before a rebase (ce0fcec2, 1d6f15b4, 22d6249d) and now name the commits on master (9195ff59,
  3072447e, d3d71924). M1, M2, L3-L5 filed as `p0f-67-faster-card-cycle.m9-tested-and-refetch`.
- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7: released to done/. round 1 PASS; 1 follow-up
