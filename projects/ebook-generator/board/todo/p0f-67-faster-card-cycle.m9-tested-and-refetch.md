---
id: p0f-67-faster-card-cycle.m9-tested-and-refetch
title: "merge-card.sh: a direct --tested is checked, the post-fetch re-check is tested, the no-CI commit is pinned, MAIN_ERR is shown"
phase: 0
agent: implementer
reviewer: reviewer-code
status: todo
modules: [factory/scripts/merge-card.sh, factory/scripts/tests/merge-card.sh, factory/standards/definition-of-done.md, factory/standards/split-code-cards.md]
depends_on: [p0f-67-faster-card-cycle.m5-merge-card-suite-ci, p0f-64-closers-merge-in-own-worktree.m2-gathered, p0f-68-merge-and-review-use-ci, p0f-67-faster-card-cycle.m4-merge-refusal-tests]
milestone: side
repo: knowledge-repo
severity: Medium
source: review of p0f-67-faster-card-cycle.m5-merge-card-suite-ci round 1, findings 1-5 (M1, M2, L3, L4, L5), 2026-12-31
created: 2026-12-31
claimed_by:
claimed_at:
branch:
---

# p0f-67-faster-card-cycle.m9-tested-and-refetch — a direct --tested is checked, the re-check is tested, the commit pinned

## INDEX
1. [Findings](#findings)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Overlaps](#overlaps)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Findings

Source: review of `p0f-67-faster-card-cycle.m5-merge-card-suite-ci` round 1, findings 1-5, word for word (finding 6
was folded into that card):

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | factory/scripts/merge-card.sh:39-40, 54-57, 149-152; factory/standards/definition-of-done.md:54 | `--tested <commit>` is accepted from any caller with no check at all. The refusal message tells a direct caller about `--tested` as the way past it, and the DoD says "`merge-card.sh` also takes a checked `--tested <commit>`". Nothing enforces "checked". AC1 allows a `--tested` "from a caller that checked it", so this is Medium, not High. Also, because the tree check forces merge tree = head tree, the only gap left is that no CI run exists. | Reproduced in a sandbox: `merge-card.sh x --suite 'echo NARROW-RAN' --tested card/x` with no CI run anywhere: the narrow suite ran, then `OK merged card/x into master ... and pushed`, exit 0. A chain-card closer refused for a bare `--suite` follows the message and lands a merge whose full suite never ran. |
| 2 | Medium | factory/scripts/merge-card.sh:161 (no test in factory/scripts/tests/merge-card.sh) | The re-check after the fetch ("origin's main, fetched now, does not hold card/<id> after all") has no test. A mutant that replaces it with `true` passes all 270 checks. | If origin's main was rewound after the last fetch (a force-push or a reverted merge), the stale refs pass the pre-fetch check. Without this guard, a bare `--suite` would then really merge and push on only the narrow suite. If the guard regresses, no test fails. |
| 3 | Low | factory/scripts/merge-card.sh:153-161 vs 227-228, 283 | In the no-CI `--suite` path, the check that the card is in main reads `card/<id>` by name, and `merge()` later reads the name again. The `--ci` path sets the `--tested` tree only when the head is not in main, so nothing pins the commit here. | A commit lands on the local `card/<id>` during the worktree-add window, which only happens with two sessions on one card. That commit is merged and pushed with only the narrow suite run. |
| 4 | Low | factory/scripts/merge-card.sh:154-155 | The pre-fetch refusal drops `MAIN_ERR`. When origin has both main and master and no HEAD, release.sh's `chain_main` picks main, but merge-card's `resolve_main` fails. | `release.sh X done --merge --ci <url> --suite S` on an already-merged card is refused with "needs --ci <run-url>" although `--ci` was given. The real cause (set FACTORY_APP_MAIN) is not shown. |
| 5 | Low | factory/standards/split-code-cards.md:162 | The chain closer's exit-1 row does not list the new exit-1 causes: a `--suite` with no CI run, or a `--ci` run that was refused. This file is outside the card's modules. | A chain closer whose `--ci` is refused (head lacks main) looks the cause up in the table and does not find it. |

## Acceptance criteria

- [ ] AC1 (M1) — `merge-card.sh --suite <cmd> --tested <commit>` from a direct caller is either checked (a CI run that
  shows Success for that commit) or refused; `release.sh --merge --ci --suite` still merges. The refusal message and
  `definition-of-done.md` §Merging in your own worktree say the same thing.
- [ ] AC2 (M2) — A self-test fails when the post-fetch re-check ("does not hold card/<id> after all") is replaced with
  `true`: origin's main is rewound after the last fetch, and a bare `--suite` is refused with nothing merged or pushed.
- [ ] AC3 (L3) — In the no-CI `--suite` path, the commit checked to be in main is the one `merge()` reads (pinned, not
  read again by name).
- [ ] AC4 (L4) — When `resolve_main` fails before the fetch, the refusal shows `MAIN_ERR` (for example "set
  FACTORY_APP_MAIN"), not only the "needs --ci" message.
- [ ] AC5 (L5) — `split-code-cards.md`'s exit-1 row for the chain closer lists the new causes: a `--suite` with no CI
  run, and a `--ci` run that was refused.
- [ ] AC6 — Each changed behaviour has a check that fails without the change; every file in `factory/scripts/tests/`
  exits 0 under /bin/bash 3.2; both documents stay at most 300 lines with an exact INDEX.

## Files to load

| Path | Why |
|---|---|
| `factory/scripts/merge-card.sh` (header, option parsing, the NARROW and `--ci` blocks) | M1-M2, L3-L4 |
| `factory/scripts/tests/merge-card.sh` (the m5 section) | where the tests go |
| `factory/standards/definition-of-done.md` §Merging in your own worktree | M1's wording |
| `factory/standards/split-code-cards.md` (the chain closer's exit table) | L5 |

## Overlaps

Shares `merge-card.sh` and `tests/merge-card.sh` with `p0f-64-closers-merge-in-own-worktree.m2-gathered`,
`p0f-68-merge-and-review-use-ci` and `p0f-67-faster-card-cycle.m4-merge-refusal-tests` (also
`definition-of-done.md` with the first two), so it waits for them. `p0f-67-faster-card-cycle.m7-one-ci-check` also
edits `merge-card.sh`; the claim's module check keeps the two apart.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7 (implementer of m5, at its round-1 PASS; on the coordinator's word):
  filed from round-1 findings M1, M2, L3, L4, L5. Not claimed.
