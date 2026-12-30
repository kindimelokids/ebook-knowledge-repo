---
id: p0f-61-claim-respects-open-chains.m3-isolate-fetch-tests
title: "tests/chain.sh: kill mutants mB and mH; separate fetch flags for chain_fetch and chain_fetch_or_die"
phase: 0
agent: implementer
status: done
modules: [factory/scripts/lib.sh, factory/scripts/tests/chain.sh]
depends_on: [p0f-61-claim-respects-open-chains.m1-gathered]
milestone: side
repo: knowledge-repo
severity: Medium
source: review of p0f-61-claim-respects-open-chains.m1-gathered round 1, 2026-12-31
created: 2026-12-31
claimed_by: s-Prashants-MacBook-Pro-865e0122
claimed_at: 2026-12-31T03:08:31+0530
branch: 
review_round: 1
review_lines: 1
---

# p0f-61-claim-respects-open-chains.m3-isolate-fetch-tests — the chain guard's fetch and merge-base checks, isolated

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered: findings 2-4 of the review of `p0f-61-claim-respects-open-chains.m1-gathered` round 1
(PASS), verbatim below. Line numbers refer to HEAD 1dd7d8d1; re-find each one first.

## Acceptance criteria

- [x] AC1 — Finding 2 (Medium): a check in `tests/chain.sh` fails under mutant mB (`chain_in` reads any
      non-zero `merge-base` exit as "not in main"), e.g. a dangling `origin/HEAD` (origin's main renamed,
      `FACTORY_APP_MAIN` unset) makes `--check-base` exit 1, never "ok".
- [x] AC2 — Finding 3 (Medium): a check in `tests/chain.sh` fails under mutant mH (`chain_fetch_or_die`
      fetches with the clone's own refspec): `--tip` and `--check-base` are asked, in a clone whose refspec
      leaves out `refs/heads/card/*`, about a branch no earlier call fetched (or updated on origin since).
- [x] AC3 — Finding 4 (Low): `chain_fetch` and `chain_fetch_or_die` each have their own "fetched" flag, so a
      failed lenient fetch never stops the strict one from fetching (and failing loudly).

Findings 2-4, verbatim (review of p0f-61-claim-respects-open-chains.m1-gathered round 1):

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 2 | Medium | factory/scripts/lib.sh:1150-1157 (`chain_in`); tests/chain.sh | The new behaviour "a merge-base error stops with exit 1" has no test of its own. Mutant mB (any non-zero `merge-base` read as "not in main") gives 0 failures. The typo checks pass anyway because `chain_main` now catches the typo first. The case only `chain_in` guards is a dangling `origin/HEAD`: `chain_main` returns the symref target without checking it. | origin renames master to main. `chain_fetch_all --prune` deletes `origin/master`, and `origin/HEAD` is left pointing at it. If `chain_in` is later reduced to a plain `merge-base`, `--check-base` silently skips "root already on main" and prints ok, exit 0, which is the original finding 3 failure. The suite stays green. |
| 3 | Medium | factory/scripts/lib.sh:1109 (`chain_fetch_or_die`); tests/chain.sh AC6n "--tip finds the branch too" | The fact that `--tip` and `--check-base` fetch with the full refspec has no test that isolates it. Mutant mH (`chain_fetch_or_die` fetches with the clone's own refspec) gives 0 failures: the `claim dep-fe` that runs first has already fetched `card/fe` through `chain_fetch_all`. The card's AC6 evidence lists "`--tip` finds it" as coverage. | In a `--single-branch` clone, a regression of line 1109 would let `--check-base` judge a closed card's branch, updated on origin since the last fetch, from the stale ref. That is the round-2 finding 2 scenario, and the suite would not notice. The author's MUT_M3 changes `chain_fetch_all` for every caller at once, so it does not show this. |
| 4 | Low | factory/scripts/lib.sh:1096, :1106 | `chain_fetch` (warn only) and `chain_fetch_or_die` share `CHAIN_FETCHED`. `chain_fetch` sets the flag before it tries the fetch. No failure scenario identified today: `chain_fetch` has no live caller (the finding said release.sh `--ci` calls it; corrected in round 1 of this card: release.sh only calls `chain_load`). | A future caller that runs `chain_fetch` and then `chain_fetch_or_die` gets no fetch and no error after a failed fetch, so it answers from stale refs. That is the AC7 failure again. |

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/board/done/p0f-61-claim-respects-open-chains.m1-gathered.md` | §Review: the findings verbatim |
| `factory/scripts/lib.sh` (the chain section: `chain_fetch`, `chain_fetch_or_die`, `chain_fetch_all`, `chain_main`, `chain_in`) | AC1-AC3 |
| `factory/scripts/tests/chain.sh` | AC1, AC2 |

## Out of scope

- `split-code-cards.md`'s text: `p0f-61-claim-respects-open-chains.m2-split-code-cards-text`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (factory script card) on 2026-12-31, 0 items fixed
      (the 3 checks each fail without their fix: below).

Test-first: the new checks were committed before the fix (`40b3c8d6`) and run: `tests/chain.sh` 3 failures (AC3f; AC2m's
"has not seen mt" was a test-order slip, fixed in the same commit). After the fix: `tests/chain.sh` 230 ok, 0 failures;
`tests/merge-card.sh` 281 ok, 0 failures; `tests/pre-review.sh` 502 ok, 0 failures (all under `/bin/bash` 3.2).
`board-scripts.sh` not run: the change is two variables in `chain_fetch` and `chain_fetch_or_die`, which `claim.sh` does not call.
Mutations on the in-place `lib.sh` (restored after, `git diff` shows only the fix): mB (`chain_in` returns 1 on any
non-0 `merge-base` exit) fails 5 AC1b checks; mH (`chain_fetch_or_die` fetches with the clone's own refspec) fails
5 AC2m checks; the shared flag (before the fix) fails 2 AC3f checks.

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | `tests/chain.sh:448-457` (AC1b): origin/HEAD made dangling (`refs/remotes/origin/renamed-away`), then `--check-base t1.f3-c` exits 1 naming "git cannot tell whether origin/card/t1 is in origin/renamed-away" and never prints "ok: HEAD holds"; `--merged cm1.f1-a` exits 1 the same way. mB fails all 5 | yes |
| AC2 | `tests/chain.sh:430-446` (AC2m): refspec narrowed to master; `--tip mt.f2-b` finds `origin/card/mt.f1-a`, a branch pushed after every earlier fetch; `--check-base ib.f2-b` from a worktree at the old `origin/card/ib.f1-a` exits 2 naming `missing origin/card/ib.f1-a`, after origin gained a commit. mH fails 5 | yes |
| AC3 | `lib.sh:994,1107,1112`: `chain_fetch_or_die` has its own `CHAIN_FETCHED_STRICT`; `chain_fetch` keeps `CHAIN_FETCHED`. Test `tests/chain.sh:459-469` (AC3f): `chain_fetch` then `chain_fetch_or_die` in one shell, origin unreachable: exit 1, WARN from the first, FAIL "cannot fetch origin in <app>" from the second. Fails before the fix | yes |

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-code`
- Round 1:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | factory/scripts/lib.sh:1096-1101 (`chain_fetch`), card Pre-flight and finding 4 text | `chain_fetch` has no caller anywhere in `factory/` or the board scripts. The card and the m1 finding say `release.sh --ci` calls it. It does not: release.sh only calls `chain_load` (line 276). The CHAIN_FETCHED flag is therefore only ever set by dead code. | No failure scenario identified. The new AC3f test is the only user, through a hand-built `bash -c`. The next session reads "release.sh --ci uses chain_fetch" and believes a live path depends on it. |

Notes:
- Tier full; commits 41f5e5ee (tests) and fb7c9363 (fix).
- /bin/bash 3.2: tests/chain.sh 0 failures; tests/merge-card.sh 281 ok; tests/pre-review.sh 502 ok.
- Mutants confirmed: mB 5 failures (AC1b); mH 5 (AC2m); shared flag 2 (AC3f).
- Tests-first by log order. No caller relied on chain_fetch_or_die setting CHAIN_FETCHED; it is called only from chain.sh:102 and :141, once per process.
- board-scripts.sh skip justified: claim.sh reaches chain_fetch_all directly, never chain_fetch or chain_fetch_or_die.
- Only the two declared files plus the card changed. Not verified: a real network remote.
````

- Finding 1 (Low): folded in this card, coordinator exception to rule 6 (2026-12-31): the finding table's text above is corrected, and `lib.sh` `chain_fetch` has a comment saying it has no live caller today. The function is kept.

- Closure: Passed (round 1, `VERDICT: PASS`), 2026-12-31. A knowledge-repo script card: nothing to merge in the app. The Low folded here.

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: filed from `p0f-61-claim-respects-open-chains.m1-gathered` round 1, findings 2-4 (coordinator's instruction).
- 2026-12-31 s-Prashants-MacBook-Pro-865e0122: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-865e0122: tests `40b3c8d6`, fix next commit; released to review.
- 2026-12-31 s-Prashants-MacBook-Pro-865e0122: released to review/ (round 1). 
- 2026-12-31 s-Prashants-MacBook-Pro-865e0122: released to done/. round 1 PASS; Low folded
