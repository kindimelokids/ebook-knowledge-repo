---
id: p0f-67-faster-card-cycle.m4-merge-refusal-tests
title: "tests/merge-card.sh: the chain refusal fails on its own, and the root-of-chain and split/accepted --merge refusals have tests"
phase: 0
agent: implementer
reviewer: reviewer-code
status: done
modules: [factory/scripts/tests/merge-card.sh]
depends_on: [p0f-67-faster-card-cycle]
milestone: side
repo: knowledge-repo
severity: Low
source: review of p0f-67-faster-card-cycle round 1, finding 6, 2026-12-30
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-7bb55926
claimed_at: 2026-12-31T07:10:39+0530
branch: 
review_round: 1
review_lines: 1
---

# p0f-67-faster-card-cycle.m4-merge-refusal-tests — tests/merge-card.sh: the chain refusal fails on its own, and the root-of-chain and split/accepted --merge refusals have tests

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

Source: review of `p0f-67-faster-card-cycle` round 1, finding 6 (Low), word for word:

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 6 | Low | factory/scripts/tests/merge-card.sh:401 | The chain-card refusal check passes on its exit code even with the refusal removed: `rc-chain` has no card branch, so `merge-card.sh` exits 1 anyway. Only the message check catches the mutation. The root-of-chain branch (`CHAIN_IDX $2 == id`) and `--merge` on a SPLIT or ACCEPTED closure have no self-test. | I mutated `release.sh` so the parent check was disabled. `tests/merge-card.sh` then failed only on "it points to the chain's own rules". |

## Goal

Three refusals of `release.sh --merge` are not pinned by a test that fails without them. Factory script card; reviewer `reviewer-code`.

## Acceptance criteria

- [x] AC1 — The chain-card refusal check fails when the refusal is removed from `release.sh`: its card has a branch
  `card/<id>`, so `merge-card.sh` would otherwise merge it, and the check asserts the suite never ran and nothing was pushed.
- [x] AC2 — A root of a split-code chain (`CHAIN_IDX` field 2 equals the id) is refused by `release.sh --merge`, with
  the same assertions; the check fails when that branch of the refusal is removed.
- [x] AC3 — `--merge` on a card closing by `round 2 outcome: SPLIT` and on one closing by `ACCEPTED LIMITATION` is refused,
  each with the same assertions, and each check fails when the refusal is removed.
- [x] AC4 — Every file in `factory/scripts/tests/` exits 0 under /bin/bash 3.2.

## Files to load

| Path | Why |
|---|---|
| `factory/scripts/tests/merge-card.sh` §p0f-67 AC3 | the checks to tighten |
| `factory/scripts/release.sh` §--merge refusals | what they pin |

## Out of scope

- Any change to `release.sh` itself.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (factory script card) on 2026-12-31, 0 items fixed. Only `factory/scripts/tests/merge-card.sh` changed (commit `3f409cfe`); `release.sh` is untouched. The refusals are old behaviour, so the tests pass at once; "fails first" is shown by mutating `release.sh` (restored after, `git diff` empty) and running the new checks on their own (the file up to the last new check):

| AC | Evidence | Met |
|---|---|---|
| AC1 chain card with a branch | `refused_merge rc-chain`: the card has `card/rc-chain` on origin, a passing CI page, a passing `--suite`; asserts exit 1, "split-code-cards.md", suite runs 0, origin master unmoved, board unmoved. Mutant `chain_parent_of` test replaced by `false`: the check FAILs (exit 0, merged) | yes |
| AC2 root of a chain | `rc-croot` (review, PASS) with `rc-kid` (todo, `parent: rc-croot`), so only the `CHAIN_IDX` field 2 branch can refuse it; same five assertions. Mutant with the awk branch replaced by `false`: the check FAILs | yes |
| AC3 split and accepted | `rc-split` and `rc-acc`: round-2 outcome heading below the Handoff log, as `split.sh` writes it; same five assertions each. Mutant `case "$closing" in ACCEPTED)` fails only the split check; mutant `in SPLIT)` fails only the accepted check | yes |
| AC4 tests/ under /bin/bash 3.2 | every file exits 0: merge-card.sh 405 ok 0 FAIL; any-tool.sh 158; board-scripts.sh 957; chain.sh 230; dry-run.sh (0 unexpected steps); fold-scope.sh 34; gate-records.sh 1; known-issues-rule.sh 24; pending-rule.sh 35; pre-review.sh 573; session-identity.sh 67; worktree-base.sh 26; sandbox.sh (sourced helper, exits 0) | yes |

p0f-68's tests did not cover these refusals: its checks in `tests/merge-card.sh` exercise the CI gate and the pre-check, and the old `rc-chain` check was the only one near them. All four ACs still apply.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: PASS, 2026-12-31

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| - | - | - | No Critical or High findings. | - |

Notes:
- Scope: commit 2a97dfe5, factory/scripts/tests/merge-card.sh only; full tier. Full merge-card.sh under /bin/bash 3.2 in a scratch copy: 0 failures.
- Mutants on a scratch release.sh: chain_parent_of -> false plus case narrowed to ACCEPTED fails AC1 and the split check; awk root branch matching nothing fails AC2 on message, suite, push and board checks. Cascades through carried state are noise, not vacuity.
- Fixtures match split.sh (lines 310, 189) and lib.sh's readers; each has a branch on origin, passing CI page and suite, so exit 1 cannot come from a missing branch.
- No vacuous check: suite counter, ORIGIN0 reset per card, board head and clean tree.
````

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-b97dc851 (implementer of `p0f-67-faster-card-cycle`, round 1 fix; owner-delegated 2026-12-30:
  recommended option): filed from the round 1 review. Not claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: tests in `3f409cfe`: 4 refusal checks (chain card with a branch, root of a chain, split, accepted), 5 assertions each, replacing the 4 old ones; the `rc-chain` fixture now has a branch, so it fails when the refusal goes. Each refusal mutated in `release.sh` and shown to fail its check. Released to review/.
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: released to review/ (round 1). 
- 2026-12-31 coordinator: round 1 PASS recorded; closed by the coordinator (test-only factory card, no merge step).
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: released to done/. round 1 PASS
