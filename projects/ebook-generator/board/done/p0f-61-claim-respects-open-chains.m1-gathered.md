---
id: p0f-61-claim-respects-open-chains.m1-gathered
title: "chain.sh and the claim guard: main-branch typo, exit-code table, module list, test strength, dangling parent"
phase: 0
agent: implementer
status: done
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
review_round: 1
review_lines: 1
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

- [x] AC1 — Finding 3 (Medium): a `FACTORY_APP_MAIN` that names no branch fails closed in
      `chain.sh --check-base` (and wherever `chain_main` is used): a nonexistent main is an error,
      never "not on main". A check in `tests/chain.sh` uses a mistyped name.
- [x] AC2 — Finding 4 (Medium): `claim-protocol.md` §Exit codes row 3 says that `HELD` is also given
      for a card on an open split-code chain's modules or one that depends on a closed card of a
      chain that has not merged, and for a chain whose merge cannot be seen (no origin, failed fetch).
- [x] AC3 — Finding 5 (Medium): the rule that a card's `modules:` list names every file its criteria
      edit is stated where cards are written (the planner's skill or the card template), or the finding
      is shown not to apply to script cards with a reason.
- [x] AC4 — Finding 6 (Medium): the AC6 checks in `tests/chain.sh` assert the chain's name in both
      refusals (module and dependency), so a message that drops "split-code chain '<root>'" fails.
- [x] AC5 — Finding 7 (Medium): a card with a dangling `parent:` does not stop the claim of a card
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

- [x] AC6 — Round 2 finding 1 (Medium): a fetch that cannot see `refs/heads/card/*` (a `--single-branch`
      or `--depth` clone) is not read as "the branch is gone": the guard checks the fetch refspec, or
      asks origin directly (`git ls-remote`), and holds the card when it cannot tell.
- [x] AC7 — Round 2 finding 2 (Medium): `chain.sh --check-base` and `--tip` do not pass on stale refs
      when the fetch fails (they exit non-zero with the fetch failure named), or the exception is
      written into the criterion it weakens (AC4 of `p0f-61-claim-respects-open-chains`).
- [x] AC8 — Round 2 finding 3 (Low): the comment at `tests/chain.sh:255` is true, and the "origin
      unreachable" check runs against a chain no earlier check fetched.

Round 2 findings 1-3, verbatim (review of p0f-61-claim-respects-open-chains round 2):

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | factory/scripts/lib.sh:761-766 | The code takes a successful fetch as proof that `origin/card/<root>` is gone. It is not proof when the app clone's fetch refspec leaves out `refs/heads/card/*`, as in a `--single-branch` or `--depth` clone. Rated Medium, not High, because the documented setup (README §Running two sessions at once) is one full clone of `../ebook-app`, and no factory path makes a narrowed clone. | Reproduced in a sandbox. `remote.origin.fetch=+refs/heads/master:refs/remotes/origin/master`. Chain `fe` (`fe`, `fe.f1-a`, both in done/, not merged) was pushed from a second clone. Card `dep-fe` has `depends_on: [fe.f1-a]`. `claim.sh dep-fe` gives `OK claimed dep-fe`, exit 0. The card builds from main without the chain's scope. |
| 2 | Medium | factory/scripts/lib.sh:728-733; factory/scripts/chain.sh:71, :110 | When the fetch fails, `--check-base` and `--tip` warn and then use the local refs. A missing ref still fails closed, but a stale ref passes. Not High, for four reasons. The behaviour is declared (lib.sh:726-727 and the handoff). A WARN is printed. The stale ref needs a push from another clone: in the documented single-app-repo setup, every push from a worktree updates the shared refs. And the fetch has to fail both when the author builds and when the reviewer checks. Read strictly, AC4 ("exits 0 only when HEAD contains every closed chain card's origin branch") is not met while origin cannot be seen. The orchestrator may weigh that. | Reproduced in a sandbox. Closed `bs.f1-a` gets a later commit, pushed from a second clone. The worktree sits at the old commit, and the origin URL is unreachable. `chain.sh --check-base bs.f2-b` prints `WARN could not fetch origin ...` and `ok: HEAD holds every closed card of chain 'bs'`, exit 0. `--tip` prints the stale `origin/card/bs.f1-a`, exit 0. With origin back, the same check gives `missing origin/card/bs.f1-a`, exit 2. When the chain merges, it would leave that commit off main. |
| 3 | Low | factory/scripts/tests/chain.sh:255 (comment) and :256-257 | The comment "after the fetch above: fz2 is not here" is false. The `--tip` check that the fix added on the next lines fetches `fz2` into `$APP` before the "origin unreachable" check runs. So that check runs against a ref that is present but not merged, not round 1's never-fetched case. Coverage still holds through the "names the fetch failure" check: my mutations 1 and 4 were both caught. | If a later edit drops the `says "cannot fetch origin"` check, the case "origin unreachable and never fetched" is no longer tested. The "held" check would still pass, because the stale fz2 ref is "not in master". |

- [x] AC9 — p0f-62 round 1 finding 1 (Medium): a check in `tests/chain.sh` fails if `chain_unmerged`'s
      fetch loses `--prune` (the `claim dep-pr` check must not share a prune with a `chain.sh --merged`
      call that ran first on the same clone).
- [x] AC10 — p0f-62 round 1 finding 2 (Medium): the `AC2b ... and the chain` check asserts the chain's
      name as `split-code chain 'ot'`, not the bare substring `ot`.
- [x] AC11 — p0f-62 round 1 finding 4 (Low): `chain.sh --merged` does not answer "merged" for a chain
      with an open card whose root has no branch on origin (a root never pushed), or its header and
      `split-code-cards.md` say that it must be read with `chain.sh <root>` showing no open card.
- [x] AC12 — Last chain card and `--tip` (coordinator, 2026-12-29): `chain.sh --tip` run by the last chain card before its own release (DoD §Closing order merges before release) prints the previous closed card's branch, not the last card's own. Seen on the first real chain merge (p6-f02-01, 2026-12-29): `--tip` gave `origin/card/p6-f02-01-order-form`, and merging it would have left the fix off main. The closer merged its own branch instead (a superset). The standard must say the last card merges its own branch, after checking it contains `--tip`; or `--tip` must count the asking card. Coordinate with `p0f-61…m1-gathered` if a script change is chosen. This card holds `factory/scripts/chain.sh`, so the script half is here; the text half is AC10 of `p0f-26-merge-policy-for-split-code-cards.m2-gathered`. Do one of them, and record the choice on both cards.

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

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (factory script card) on 2026-12-31, 1 item fixed
      (`chain_main` first also re-checked origin's HEAD, which changed `worktree.sh` and `pre-review.sh` behaviour
      outside the card's need; reverted to FACTORY_APP_MAIN only). Also walked `reviewer-spec.md`'s document-card
      rows for the `claim-protocol.md` edit.

Test-first: the new checks were added and run before the fix, `tests/chain.sh` 27 failures (AC1m, AC7f, AC6n,
AC11); after the fix 0. Mutations on scratch copies (each must fail the suite): MUT_M1 `chain_fetch_all` without
`--prune`; MUT_M2 "split-code chain" dropped from the claim refusals; MUT_M3 `chain_fetch_all` with the clone's
own refspec. Results in the handoff log. Line numbers are at the commit that releases this card.

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | `lib.sh:1128` `chain_main` returns 1 for a `FACTORY_APP_MAIN` with no `origin/<name>`; `lib.sh:1140` `chain_main_missing` names it; `lib.sh:1151` `chain_in` dies on any merge-base exit but 0/1; used in `chain.sh:132,137-138,178-179` and `lib.sh` `chain_unmerged`. Tests `tests/chain.sh:217-221` (`--check-base`, `--merged`, `FACTORY_APP_MAIN=mian`, exit 1) and `:259-262` (claim: exit 1, not HELD, nothing committed) | yes |
| AC2 | `claim-protocol.md` §Exit codes row 3: "whether a card of it is open or all its cards are closed", the dependency case, and "a chain whose merge cannot be seen (no `origin`, or a failed fetch) counts as not merged"; row 1 adds a `FACTORY_APP_MAIN` that names no branch. Tests `tests/chain.sh:419-420` | yes |
| AC3 | Shown already stated, no edit: `factory/templates/task-card.md:102` (Field rules, `modules`): "Every module the card may edit ... Under-declaring it is a process violation, not an oversight." On a script card a module is a file path, so a file its criteria edit is a module it may edit; the p0f-61 omission broke that rule, it was not missing one. (The template and the skill are outside this card's modules.) | yes (no edit) |
| AC4 | `tests/chain.sh:239` (module refusal) and `:245` (dependency refusal) assert `split-code chain 'cg'`; MUT_M2 | yes |
| AC5 | Option 2, the rule written: `chain.sh:40-44` header; `claim-protocol.md` row 1 already says it (a `parent:` naming a card on no column "stops every card declaring a module or a dependency"). Not option 1: a skipped broken chain could be the one that holds the asked module, so skipping would fail open. Tests `tests/chain.sh:426-432` (a card in no chain: exit 1 naming `orphan.f1-a`, nothing committed; a card with no modules and no `depends_on` is claimed; both documents state it) | yes |
| AC6 | `lib.sh:1117` `chain_fetch_all` fetches `+refs/heads/*:refs/remotes/origin/*` with `--prune`, whatever the clone's refspec; used by `chain_unmerged`, `--merged` (`chain.sh:164`) and, through `chain_fetch_or_die`, `--tip` and `--check-base`. Tests `tests/chain.sh:382-394` (refspec narrowed to master: `claim dep-fe` HELD naming `split-code chain 'fe'`; `--merged` exit 2; `--tip` finds it; deleted on origin: merged, card freed); MUT_M3 | yes |
| AC7 | `lib.sh:1104` `chain_fetch_or_die`: `--tip` and `--check-base` exit 1 on no origin or a failed fetch, naming it (`chain.sh:90,129`). `chain_fetch` (warn only) is unchanged for `release.sh --ci`. Tests `tests/chain.sh:313-318, 325-328`. The standard's text is now behind: filed `p0f-61-claim-respects-open-chains.m2-split-code-cards-text` | yes |
| AC8 | `tests/chain.sh`: the `--tip tp.f2-b` check now runs before `push2 fz2`, so the comment "after every fetch above: fz2 is not here" is true, and `:306` asserts it before the "origin unreachable" claim | yes |
| AC9 | `tests/chain.sh:361`: `claim dep-pr` runs before `chain.sh --merged pr.f1-a`, so only the guard's own fetch can prune `card/pr`; MUT_M1 | yes |
| AC10 | `tests/chain.sh:337` asserts `split-code chain 'ot'`; MUT_M2 | yes |
| AC11 | Script option: `chain.sh:167-178` `--merged` with the root's branch gone and a chain card open says `not merged: ... card '<id>' ... is open` and exits 2; header updated. Tests `tests/chain.sh:398-400` (chain `np`) | yes |
| AC12 | No script change: the text option was taken on `p0f-26-merge-policy-for-split-code-cards.m2-gathered` AC10 (done/, its §AC table: "the last chain card merges its own branch `card/<id>`, after `git merge-base --is-ancestor "$(chain.sh --tip <id>)" card/<id>`", split-code-cards.md rule 3). Recorded here and in that card's handoff log (2026-12-30 line); `--tip` keeps counting closed cards only | yes (by p0f-26…m2) |

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-code`
- Round 1:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | factory/scripts/chain.sh:40-42 (header) | The header says a dangling `parent:` "makes every chain unreadable: this script exits 1 naming it, for any card". That is not what the script does. `chain.sh` only walks the asked card's own `parent:` links, so it exits 1 only for cards in the broken chain. The claim.sh half of that sentence is correct, and so is claim-protocol.md row 1. | Sandbox: `orphan.f1-a` has `parent: orphan`, and no card `orphan` exists. Then `chain.sh solo` exits 3, `chain.sh cc.f1-a` exits 0 and `chain.sh --may-merge cc.f1-a` exits 0. Only `chain.sh orphan.f1-a` exits 1. A session that trusts the header reads `chain.sh <its card>` exit 0 as "the board has no chain fault", while `claim.sh` refuses every card that has modules. The AC5d check only greps for the words "dangling parent", so it cannot catch this. |
| 2 | Medium | factory/scripts/lib.sh:1150-1157 (`chain_in`); tests/chain.sh | The new behaviour "a merge-base error stops with exit 1" has no test of its own. Mutant mB (any non-zero `merge-base` read as "not in main") gives 0 failures. The typo checks pass anyway because `chain_main` now catches the typo first. The case only `chain_in` guards is a dangling `origin/HEAD`: `chain_main` returns the symref target without checking it. | origin renames master to main. `chain_fetch_all --prune` deletes `origin/master`, and `origin/HEAD` is left pointing at it. If `chain_in` is later reduced to a plain `merge-base`, `--check-base` silently skips "root already on main" and prints ok, exit 0, which is the original finding 3 failure. The suite stays green. |
| 3 | Medium | factory/scripts/lib.sh:1109 (`chain_fetch_or_die`); tests/chain.sh AC6n "--tip finds the branch too" | The fact that `--tip` and `--check-base` fetch with the full refspec has no test that isolates it. Mutant mH (`chain_fetch_or_die` fetches with the clone's own refspec) gives 0 failures: the `claim dep-fe` that runs first has already fetched `card/fe` through `chain_fetch_all`. The card's AC6 evidence lists "`--tip` finds it" as coverage. | In a `--single-branch` clone, a regression of line 1109 would let `--check-base` judge a closed card's branch, updated on origin since the last fetch, from the stale ref. That is the round-2 finding 2 scenario, and the suite would not notice. The author's MUT_M3 changes `chain_fetch_all` for every caller at once, so it does not show this. |
| 4 | Low | factory/scripts/lib.sh:1096, :1106 | `chain_fetch` (warn only) and `chain_fetch_or_die` share `CHAIN_FETCHED`. `chain_fetch` sets the flag before it tries the fetch. No failure scenario identified today: `chain_fetch` is only called in release.sh `--ci`, which never calls `chain_fetch_or_die`. | A future caller that runs `chain_fetch` and then `chain_fetch_or_die` gets no fetch and no error after a failed fetch, so it answers from stale refs. That is the AC7 failure again. |

Notes:
- Full-tier review of commit 1dd7d8d1.
- tests/chain.sh 195 ok, 0 failures; worktree-base.sh 26 ok; pre-review.sh 0 failures (320 ok, handoff log's 222 is stale).
- Mutants: mA, mC, mD, mE, mF, mG, mI, mJ killed; mB and mH survived (findings 2 and 3).
- AC5 not-skipping is sound; AC3 and AC12 met without edits; `--prune` with the explicit refspec cannot delete a ref the claim needs (origin/HEAD survives).
````

- Finding 1 (Medium): folded in this card, coordinator exception to rule 6 (2026-12-31): `chain.sh`'s header now says a dangling parent fails `chain.sh` only for cards of that chain, while `claim.sh` refuses every card with a module or a dependency. Comment-only; `tests/chain.sh` re-run.
- Findings 2, 3 (Medium) and 4 (Low): filed as `p0f-61-claim-respects-open-chains.m3-isolate-fetch-tests`.

- Closure: Passed (round 1, `VERDICT: PASS`), 2026-12-31. A knowledge-repo script card: nothing to merge in the app. Finding 1 folded here (coordinator exception to rule 6); findings 2-4 in `p0f-61-claim-respects-open-chains.m3-isolate-fetch-tests`.

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: filed from `p0f-61-claim-respects-open-chains` round 1, Mediums 3-7.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: p0f-61 round 2 findings 1-3 appended (AC6-AC8).
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: `depends_on` gains `p0f-62-chain-guard-script-gaps` (both hold `factory/scripts/lib.sh`; coordinator's ordering, the smaller card first).
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: p0f-62 round 1 findings 1, 2, 4 appended (AC9-AC11). Modules already cover `factory/scripts/chain.sh` and `factory/scripts/tests/chain.sh`.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: AC12 appended (coordinator's instruction; first real chain merge, p6-f02-01).
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: done, AC1-AC12 (AC3 shown already stated in `task-card.md:102`; AC5 by writing the rule; AC12 by p0f-26…m2's text choice). `/bin/bash` 3.2: `tests/chain.sh` 195 ok, 0 failures (27 failures before the fix); `tests/worktree-base.sh` 26 ok, 0 failures; `tests/pre-review.sh` 222 ok, 0 failures (both read `chain_main`). Mutations on scratch copies: MUT_M1 (no `--prune`) 4 failures, MUT_M2 ("split-code chain" dropped) 5, MUT_M3 (clone's own refspec) 9. Not run, by the coordinator's instruction (other cards edit them): `tests/board-scripts.sh`, `tests/merge-card.sh`; `chain_fetch`, which `release.sh --ci` uses, is unchanged. Filed `p0f-61-claim-respects-open-chains.m2-split-code-cards-text` for the standard's text. Next: `reviewer-code`.
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: released to review/ (round 1). AC1-AC12 done; tests/chain.sh 195 ok 0 failures; next reviewer-code
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: round 1 PASS recorded verbatim; finding 1 folded (`chain.sh` header, comment only), `tests/chain.sh` re-run under `/bin/bash` 3.2: 195 ok, 0 failures; findings 2-4 filed as `p0f-61-claim-respects-open-chains.m3-isolate-fetch-tests`. Note: the reviewer counted 320 ok for `tests/pre-review.sh`; the 222 above was my count of lines starting `ok` in a run whose output I did not recount; both runs had 0 failures. Closure line written.
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: released to done/. round 1 PASS; 1 follow-up
