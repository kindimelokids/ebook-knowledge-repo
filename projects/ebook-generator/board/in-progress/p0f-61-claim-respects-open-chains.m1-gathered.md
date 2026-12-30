---
id: p0f-61-claim-respects-open-chains.m1-gathered
title: "chain.sh and the claim guard: main-branch typo, exit-code table, module list, test strength, dangling parent"
phase: 0
agent: implementer
status: in-progress
modules: [factory/scripts/lib.sh, factory/scripts/chain.sh, factory/scripts/tests/chain.sh, factory/standards/claim-protocol.md, factory/INDEX.md]
depends_on: [p0f-61-claim-respects-open-chains, p0f-62-chain-guard-script-gaps]
milestone: side
repo: knowledge-repo
severity: Medium
source: review of p0f-61-claim-respects-open-chains round 1, 2026-12-29
created: 2026-12-29
claimed_by: s-Prashants-MacBook-Pro-7bb55926
claimed_at: 2026-12-31T00:33:00+0530
branch: 
---

# p0f-61-claim-respects-open-chains.m1-gathered — chain.sh and the claim guard: Mediums of round 1

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered: the Mediums of `p0f-61-claim-respects-open-chains` rounds 1 and 2 that the card did not fix in
its loop (its Highs 1-2 were fixed there). Source: review of
`p0f-61-claim-respects-open-chains` round 1, findings 3-7, verbatim on that card's §Review and
below. Line numbers refer to HEAD 7ae375ed; re-find each one first.

## Acceptance criteria

- [ ] AC1 — Finding 3 (Medium): a `FACTORY_APP_MAIN` that names no branch fails closed in
      `chain.sh --check-base` (and wherever `chain_main` is used): a nonexistent main is an error,
      never "not on main". A check in `tests/chain.sh` uses a mistyped name.
- [ ] AC2 — Finding 4 (Medium): `claim-protocol.md` §Exit codes row 3 says that `HELD` is also given
      for a card on an open split-code chain's modules or one that depends on a closed card of a
      chain that has not merged, and for a chain whose merge cannot be seen (no origin, failed fetch).
- [ ] AC3 — Finding 5 (Medium): the rule that a card's `modules:` list names every file its criteria
      edit is stated where cards are written (the planner's skill or the card template), or the finding
      is shown not to apply to script cards with a reason.
- [ ] AC4 — Finding 6 (Medium): the AC6 checks in `tests/chain.sh` assert the chain's name in both
      refusals (module and dependency), so a message that drops "split-code chain '<root>'" fails.
- [ ] AC5 — Finding 7 (Medium): a card with a dangling `parent:` does not stop the claim of a card
      that is in no chain (it is skipped with a warning naming it), or the rule that it stops every
      claim that has modules or `depends_on` is written in `chain.sh`'s header and `claim-protocol.md`.

Findings 3-7, verbatim (review of p0f-61-claim-respects-open-chains round 1):

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 3 | Medium | factory/scripts/lib.sh:739; factory/scripts/chain.sh:120 | `FACTORY_APP_MAIN` is used without checking that the branch exists. A merge-base error (exit 128) inside `if` is read as "not on main". In `--check-base` that silently skips the "root already on main" fault. | Root `rm` is merged to main, run in a worktree at `origin/card/rm.f1-a`. Unset: exit 2 "root already on main". With `FACTORY_APP_MAIN=mian`: it prints `fatal: Not a valid object name origin/mian`, then `ok: HEAD holds every closed card of chain 'rm'`, exit 0. The reviewer's base check passes a High. (In the claim path the same typo fails closed.) |
| 4 | Medium | factory/standards/claim-protocol.md:56 | Deviation 1 is outside this card's modules, which is accepted. But no card owns it: the handoff says "left for a docs card" and none was filed. `p0f-26…m1-gathered` AC9 covers only removing the hand skip line, not the exit-code row. | A session that gets `HELD` for a dependency on an unmerged chain looks up exit 3. The table says "a card in flight holds one of its modules", which is not what happened. The documented exit codes no longer match the script (factory-script checklist). |
| 5 | Medium | projects/ebook-generator/board/review/p0f-61-claim-respects-open-chains.md:7 | The card's `modules:` list leaves out `factory/INDEX.md`, yet AC8 requires the diff to edit it, and it does. This is a fault in how the card was written, not the author's. It did no harm this time: the only other card holding that file is `p0f-54-cost-levers.m1-gathered`, which is in todo/. | `claim.sh`'s module check could not have kept a concurrent card off `factory/INDEX.md` while this card was in flight. |
| 6 | Medium | factory/scripts/tests/chain.sh:199 | "AC6 ... names the chain" checks `says "cg"`. Any message containing the open card `cg.f2-b` satisfies that. The dependency refusal never checks the chain name at all. I rated this below the Critical default because the messages do name the chain today (seen in my probe: "split-code chain 'fz'"). Only the guard against regression is weak. | A later edit that drops "split-code chain '<root>'" from either refusal still passes the suite, although AC6 requires the chain to be named. |
| 7 | Medium | factory/scripts/lib.sh:680-683 | One card with a dangling `parent:` anywhere on the board makes `chain_roots` fail. Every claim of a card that has modules or depends_on then exits 1. It fails closed and the message is clear. There are no dangling parents on the current board, so I found no realistic trigger. | Sandbox: `orphan.f1-a` has `parent: orphan`, and no card `orphan` exists. `claim.sh unrelated` (different modules, no dependencies) gives `FAIL card 'orphan.f1-a' names parent 'orphan'...`, exit 1. |

- [ ] AC6 — Round 2 finding 1 (Medium): a fetch that cannot see `refs/heads/card/*` (a `--single-branch`
      or `--depth` clone) is not read as "the branch is gone": the guard checks the fetch refspec, or
      asks origin directly (`git ls-remote`), and holds the card when it cannot tell.
- [ ] AC7 — Round 2 finding 2 (Medium): `chain.sh --check-base` and `--tip` do not pass on stale refs
      when the fetch fails (they exit non-zero with the fetch failure named), or the exception is
      written into the criterion it weakens (AC4 of `p0f-61-claim-respects-open-chains`).
- [ ] AC8 — Round 2 finding 3 (Low): the comment at `tests/chain.sh:255` is true, and the "origin
      unreachable" check runs against a chain no earlier check fetched.

Round 2 findings 1-3, verbatim (review of p0f-61-claim-respects-open-chains round 2):

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | factory/scripts/lib.sh:761-766 | The code takes a successful fetch as proof that `origin/card/<root>` is gone. It is not proof when the app clone's fetch refspec leaves out `refs/heads/card/*`, as in a `--single-branch` or `--depth` clone. Rated Medium, not High, because the documented setup (README §Running two sessions at once) is one full clone of `../ebook-app`, and no factory path makes a narrowed clone. | Reproduced in a sandbox. `remote.origin.fetch=+refs/heads/master:refs/remotes/origin/master`. Chain `fe` (`fe`, `fe.f1-a`, both in done/, not merged) was pushed from a second clone. Card `dep-fe` has `depends_on: [fe.f1-a]`. `claim.sh dep-fe` gives `OK claimed dep-fe`, exit 0. The card builds from main without the chain's scope. |
| 2 | Medium | factory/scripts/lib.sh:728-733; factory/scripts/chain.sh:71, :110 | When the fetch fails, `--check-base` and `--tip` warn and then use the local refs. A missing ref still fails closed, but a stale ref passes. Not High, for four reasons. The behaviour is declared (lib.sh:726-727 and the handoff). A WARN is printed. The stale ref needs a push from another clone: in the documented single-app-repo setup, every push from a worktree updates the shared refs. And the fetch has to fail both when the author builds and when the reviewer checks. Read strictly, AC4 ("exits 0 only when HEAD contains every closed chain card's origin branch") is not met while origin cannot be seen. The orchestrator may weigh that. | Reproduced in a sandbox. Closed `bs.f1-a` gets a later commit, pushed from a second clone. The worktree sits at the old commit, and the origin URL is unreachable. `chain.sh --check-base bs.f2-b` prints `WARN could not fetch origin ...` and `ok: HEAD holds every closed card of chain 'bs'`, exit 0. `--tip` prints the stale `origin/card/bs.f1-a`, exit 0. With origin back, the same check gives `missing origin/card/bs.f1-a`, exit 2. When the chain merges, it would leave that commit off main. |
| 3 | Low | factory/scripts/tests/chain.sh:255 (comment) and :256-257 | The comment "after the fetch above: fz2 is not here" is false. The `--tip` check that the fix added on the next lines fetches `fz2` into `$APP` before the "origin unreachable" check runs. So that check runs against a ref that is present but not merged, not round 1's never-fetched case. Coverage still holds through the "names the fetch failure" check: my mutations 1 and 4 were both caught. | If a later edit drops the `says "cannot fetch origin"` check, the case "origin unreachable and never fetched" is no longer tested. The "held" check would still pass, because the stale fz2 ref is "not in master". |

- [ ] AC9 — p0f-62 round 1 finding 1 (Medium): a check in `tests/chain.sh` fails if `chain_unmerged`'s
      fetch loses `--prune` (the `claim dep-pr` check must not share a prune with a `chain.sh --merged`
      call that ran first on the same clone).
- [ ] AC10 — p0f-62 round 1 finding 2 (Medium): the `AC2b ... and the chain` check asserts the chain's
      name as `split-code chain 'ot'`, not the bare substring `ot`.
- [ ] AC11 — p0f-62 round 1 finding 4 (Low): `chain.sh --merged` does not answer "merged" for a chain
      with an open card whose root has no branch on origin (a root never pushed), or its header and
      `split-code-cards.md` say that it must be read with `chain.sh <root>` showing no open card.
- [ ] AC12 — Last chain card and `--tip` (coordinator, 2026-12-29): `chain.sh --tip` run by the last chain card before its own release (DoD §Closing order merges before release) prints the previous closed card's branch, not the last card's own. Seen on the first real chain merge (p6-f02-01, 2026-12-29): `--tip` gave `origin/card/p6-f02-01-order-form`, and merging it would have left the fix off main. The closer merged its own branch instead (a superset). The standard must say the last card merges its own branch, after checking it contains `--tip`; or `--tip` must count the asking card. Coordinate with `p0f-61…m1-gathered` if a script change is chosen. This card holds `factory/scripts/chain.sh`, so the script half is here; the text half is AC10 of `p0f-26-merge-policy-for-split-code-cards.m2-gathered`. Do one of them, and record the choice on both cards.

p0f-62 round 1 findings 1, 2 and 4, verbatim (review of p0f-62-chain-guard-script-gaps round 1; line
numbers refer to HEAD 814dc2dc):

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | factory/scripts/tests/chain.sh:328-329 | The check "AC3m ... and the claim guard prunes too" passes even without the claim guard's `--prune` (deviation 2, lib.sh:761). The `chain.sh --merged pr.f1-a` call on :328 runs first, does its own `fetch --prune` on the same app clone, and deletes `origin/card/pr` before `claim dep-pr` runs. It "failed before the code" only because `--merged` did not exist yet. No check covers deviation 2. Rated below the Critical default: if `--prune` is lost again, the result is a card held that should be free, never a card let through. The factory merges with a real merge, so a merged root is in main either way. | Mutation on a scratch copy: lib.sh:761 `fetch -q --prune origin` changed to `fetch -q origin` gives tests/chain.sh 0 failures. With :328 skipped, the same mutant fails "and the claim guard prunes too"; unmutated, the skipped suite passes. Once lost, a clone that had fetched a root branch later deleted on origin, and not in main, holds dependent and module cards. `chain.sh --merged` would say merged for the same chain, so the two disagree, which is the disagreement deviation 2 was made to remove. |
| 2 | Medium | factory/scripts/tests/chain.sh:305 | `"AC2b ... and the chain" says "ot"` asserts nothing. The substring "ot" is in the card in flight `ot.f1-a` and in "not". This is the same pattern as p0f-61 round 1 finding 6, which was rated Medium. | A later edit that drops "split-code chain 'ot'" from the AC2 refusal still passes the suite. |
| 4 | Low | factory/scripts/chain.sh:156-159 | `--merged` answers "merged" whenever the root's branch is missing from origin, even while chain cards are open. Example: a root closed by split whose session died before pushing `card/<root>` (rule 1). The header says so ("whether a card is still open is not asked"), and the claim guard is unaffected because it checks for open cards first. | If `p0f-26...m2-gathered` writes rule 4 or 5 around `--merged` alone, a session finds an open chain with an unpushed root, gets exit 0 "merged: ... deleted when the chain merged", and skips a merge it owes. |

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/board/done/p0f-61-claim-respects-open-chains.md` | §Review: the findings verbatim |
| `factory/scripts/lib.sh` (the chain section) | AC1, AC5 |
| `factory/scripts/chain.sh` | AC1 |
| `factory/scripts/tests/chain.sh` | AC1, AC4 |
| `factory/standards/claim-protocol.md` §Exit codes | AC2 |
| `factory/skills/plan-feature/SKILL.md` or `factory/templates/` card template | AC3 |

## Out of scope

- The fetch and "merged only with positive evidence" rule: fixed in `p0f-61-claim-respects-open-chains`.
- Removing the hand skip rule: `p0f-26-merge-policy-for-split-code-cards.m1-gathered` AC9.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: filed from `p0f-61-claim-respects-open-chains` round 1, Mediums 3-7.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: p0f-61 round 2 findings 1-3 appended (AC6-AC8).
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: `depends_on` gains `p0f-62-chain-guard-script-gaps` (both hold `factory/scripts/lib.sh`; coordinator's ordering, the smaller card first).
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: p0f-62 round 1 findings 1, 2, 4 appended (AC9-AC11). Modules already cover `factory/scripts/chain.sh` and `factory/scripts/tests/chain.sh`.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: AC12 appended (coordinator's instruction; first real chain merge, p6-f02-01).
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: claimed.
