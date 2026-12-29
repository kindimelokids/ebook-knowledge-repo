---
id: p0f-61-claim-respects-open-chains
title: Read a split code card's chain from a script, and make claim.sh respect an open chain
phase: 0
agent: implementer
status: done
modules: [factory/scripts/chain.sh, factory/scripts/claim.sh, factory/scripts/lib.sh, factory/scripts/split.sh, factory/scripts/tests/chain.sh]
depends_on: []
repo: knowledge-repo
severity: High
source: p0f-26-merge-policy-for-split-code-cards round 2 (Highs 1-3, Mediums 4-5) and round 1 (High 2, High 3); seeded by the coordinator's decision, 2026-12-29
claimed_by: s-Prashants-MacBook-Pro-b497c1a2
claimed_at: 2026-12-29T10:31:36+0530
branch: 
created: 2026-12-29
review_round: 2
review_lines: 1
---

# p0f-61-claim-respects-open-chains — Read a split code card's chain from a script, and make claim.sh respect an open chain

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

This card implements `factory/standards/split-code-cards.md`. The standard's rules on a split
code card's chain (which cards belong, which is the tip, whether a branch holds every closed card,
whether the chain may merge) were written as shell snippets in prose, and hand-traced snippets
failed review twice (`p0f-26` rounds 1 and 2). After this card a script answers each question, and
`claim.sh` refuses the claims that would build on a chain's scope from main.

It must pass before any Phase 6 build card can be split. It does not block claiming the first build
cards. Models: author Sonnet 5.5 at `high`; reviewer Opus 5.5 at `high`.

## Acceptance criteria

- [x] AC1 — **Membership.** `factory/scripts/chain.sh <card-id>` finds the chain root by following
      `parent:` up from any chain card, then lists every chain card by following `parent:` down
      across all board folders. It includes `risk-` cards and their own fix cards
      (`risk-001-z.f1-a`, `parent: risk-001-z`; p0f-26 round 2 High 1). It excludes `.m<n>`
      follow-up cards (`<root>.m1-x`; round 2 Medium 4). Tests show each case.
- [x] AC2 — **State.** It prints the closed (in `done/`) and the open (any other column) chain
      cards, each labelled. A card that is not in a chain gets a clear message and a distinct exit.
- [x] AC3 — **Tip.** `chain.sh --tip <card-id>` prints the branch a new chain card starts from:
      the closed chain card's `origin/card/<id>` that contains every other closed one. A closed card
      with no new commit (same commit as another) does not make it fail (round 2 Medium 5); two
      closed branches that diverge do, naming both.
- [x] AC4 — **Base check.** `chain.sh --check-base <card-id>` exits 0 only when `HEAD` (in the
      current app checkout or worktree) contains every closed chain card's origin branch, and the
      root's branch is not in the app's main branch; otherwise it names each missing branch and
      exits non-zero (p0f-26 round 1 High 2).
- [x] AC5 — **May merge.** `chain.sh --may-merge <card-id>` exits non-zero, naming them, while any
      chain card other than the given one is open (round 2 High 2), and 0 when none is.
- [x] AC6 — **Claim guard.** `claim.sh` (with `lib.sh`) refuses a card that holds a module of an
      open chain, or whose `depends_on` names a closed chain card whose chain has not merged, and
      names the chain and its open card. A chain's own open card is not refused for holding the
      chain's modules. Refusals change nothing and exit with a documented code (round 1 High 3,
      round 2 High 3).
- [x] AC7 — **split.sh text.** The text `split.sh` writes into a `risk-` card ("It gates nothing",
      line 147) and prints ("Nothing waits on this", line 174) says instead that on a code card the
      chain's passed scope stays off main until the `risk-` card passes.
- [x] AC8 — **Docs.** `factory/INDEX.md` lists `chain.sh`; `split-code-cards.md` is not edited here
      (its fix cards `p0f-26…f1`, `…f2` replace its snippets with calls to this script).
- [x] AC9 — Every behaviour above has a check in `factory/scripts/tests/chain.sh` (or the existing
      board tests) that fails without it; every script test passes; bash 3.2.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/split-code-cards.md` | the rule this script implements |
| `factory/standards/definition-of-done.md` §Factory — a script card | the gate |
| `factory/scripts/lib.sh` (`card_path`, `card_column`, `module_holder`, `fm_get`, `fm_list`) | helpers and the module check |
| `factory/scripts/claim.sh` | where AC6 goes |
| `factory/scripts/split.sh` lines 30-50, 80-210 | ids, `parent:`, `depth:`, the AC7 texts |
| `factory/scripts/tests/sandbox.sh` and one existing test | how tests build a board and repos |
| `projects/ebook-generator/board/done/p0f-26-merge-policy-for-split-code-cards.md` §Review | the findings, verbatim |

## Out of scope

- Editing `split-code-cards.md`, `claim-protocol.md` or `review-loop.md` → fix cards
  `p0f-26-merge-policy-for-split-code-cards.f1-chain-includes-risk-fixes`, `.f2-merge-only-when-none-open`,
  `.f3-claim-path-reads-skip-rule`.
- Round 1 Mediums 5-7, Low 9 and round 2 Medium 6 → `p0f-26-merge-policy-for-split-code-cards.m1-gathered`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-29, 3 items fixed
      (a `case` pattern that missed the last member because `$(...)` strips the trailing newline; `die`
      inside `$(...)` and `if` was not reaching the caller, so each step passes failure up by hand;
      `FACTORY_APP_MAIN` was missing from `factory/INDEX.md`, caught by `cleanup.sh`'s drift check).

Evidence, all in `factory/scripts/tests/chain.sh` (written first: 77 failures before any code, 0 after):

| AC | Check names in `tests/chain.sh` | Result |
|---|---|---|
| AC1 membership | `AC1 a root lists its chain` ... `AC1 from a risk card the root is found`: root, fix, fix of fix, `risk-` card and its fix card are in; `.m1-later` is out (not listed, not named); same chain from root, leaf and risk card | pass |
| AC2 state | `closed <id>` / `open <id> <column>` lines; `AC2` checks: no-parent card, root with no children, `.m` card, document-card chain: exit 3 with a message; unknown card, no argument, unknown flag: exit 1 | pass |
| AC3 tip | `AC3` checks: two closed cards on one commit print one branch, exit 0; the card holding the others is printed as `origin/card/<id>`; diverging branches exit 1 naming both; a closed card with no branch exits 1 naming it | pass |
| AC4 base check | `AC4` checks: tip base exits 0; base short of one card exits 2 naming only that one; master names root and both fixes; root already on main exits 2; not a checkout exits 1 | pass |
| AC5 may merge | `AC5` checks: last open card exits 0; another open card exits 2 naming it (risk and fix cards included), not the asker | pass |
| AC6 claim guard (round 1 High 1: fails closed) | `AC6` checks: module of an open chain, dependency on a closed chain card (fix and root), unmerged all-closed chain: each exit 3 `HELD`, naming chain, open card, module or dependency, card still in `todo/`, HEAD unchanged; own chain's open card and unrelated cards claim; merged and branch-gone chains free their dependents; closed chain frees its modules; unmet dependency still exits 1. Round 1 fix: `FETCH` checks, with branches pushed from a second app clone: origin reachable, origin unreachable and no origin each give HELD (naming "cannot fetch origin" or "no origin"), a chain-free card still claims with origin down, and `--tip` finds a branch only origin had | pass |
| AC7 split.sh text | `AC7` checks: neither "gates nothing" nor "Nothing waits on this" is written; both say the scope stays off main; a fix card is unchanged | pass |
| AC8 docs | `AC8 factory/INDEX.md lists chain.sh`; `split-code-cards.md` not edited; `cleanup.sh` drift check reports 0 | pass |
| Round 1 High 2 (fetch untested) | Mutation on a scratch copy: the claim path's `git fetch` replaced by `true` gives 9 failures (all `FETCH` checks); the `chain_fetch` line (tip, base) replaced by `return 0` gives 2 failures; both 0 before the mutation. Tests committed (`test(...)` commit) before the fix | pass |
| AC9 | all seven scripts in `tests/` pass under `/bin/bash` 3.2.57: chain, board-scripts (0 failures), session-identity, known-issues-rule, dry-run, gate-records, any-tool | pass |

`release.sh <id> review` refuses without this. A review round is expensive and
there are only two — see `standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-code` (Opus 5.5 at `high`)
- Round 1: FAIL — fresh `reviewer-code`, Opus 5.5 high, 2026-12-29. Verdict word for word:

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | factory/scripts/lib.sh:755, :731-732 | `chain_unmerged` reads "no local `origin/card/<root>`" as "merged" (`return 3`). It does this even when the fetch just failed (only a WARN) or the app repo has no `origin` (silent). The code cannot tell "gone from origin" apart from "never fetched here". So the claim guard opens up exactly when it cannot see origin. This breaks AC6 ("refuses a card whose depends_on names a closed chain card whose chain has not merged"). | Reproduced in a sandbox. Chain `fz` (`fz`, `fz.f1-a` both in done/) has its branches pushed from another app clone, and this app clone never fetched them. Card `dep-fz` has `depends_on: [fz.f1-a]`. (a) Origin reachable: `claim.sh dep-fz3` gives exit 3 HELD "has not merged". This is correct. (b) App origin URL unreachable: `claim.sh dep-fz` prints `WARN could not fetch origin ...`, then `OK claimed dep-fz on branch card/dep-fz`, exit 0. (c) App repo has no `origin` remote: `OK claimed dep-fz2`, exit 0, no warning. In (b) and (c) the card is built from main without the chain's scope. Realistic trigger: the app remote needs credentials the knowledge-repo pull does not (expired token, SSH agent not loaded, sandboxed network), on a clone or machine that never fetched the root's branch. |
| 2 | High | factory/scripts/tests/chain.sh:222 (and the AC6 block :190-226) | No check covers the fetch: a branch pushed after this clone last fetched, or a failed fetch. Every branch in the suite is pushed from `$APP` itself, so its refs are always local. The `dep-cm3` check ("branches are gone frees them") locks in "no local ref = merged" and cannot tell gone from never-fetched. AC9 says every behaviour has a check that fails without it. | Mutation on a scratch copy: I replaced the `git fetch` line in `chain_fetch` with `return 0`. `tests/chain.sh` still reports `0 failure(s)`. Finding 1 sits on this untested path. |
| 3 | Medium | factory/scripts/lib.sh:739; factory/scripts/chain.sh:120 | `FACTORY_APP_MAIN` is used without checking that the branch exists. A merge-base error (exit 128) inside `if` is read as "not on main". In `--check-base` that silently skips the "root already on main" fault. | Root `rm` is merged to main, run in a worktree at `origin/card/rm.f1-a`. Unset: exit 2 "root already on main". With `FACTORY_APP_MAIN=mian`: it prints `fatal: Not a valid object name origin/mian`, then `ok: HEAD holds every closed card of chain 'rm'`, exit 0. The reviewer's base check passes a High. (In the claim path the same typo fails closed.) |
| 4 | Medium | factory/standards/claim-protocol.md:56 | Deviation 1 is outside this card's modules, which is accepted. But no card owns it: the handoff says "left for a docs card" and none was filed. `p0f-26…m1-gathered` AC9 covers only removing the hand skip line, not the exit-code row. | A session that gets `HELD` for a dependency on an unmerged chain looks up exit 3. The table says "a card in flight holds one of its modules", which is not what happened. The documented exit codes no longer match the script (factory-script checklist). |
| 5 | Medium | projects/ebook-generator/board/review/p0f-61-claim-respects-open-chains.md:7 | The card's `modules:` list leaves out `factory/INDEX.md`, yet AC8 requires the diff to edit it, and it does. This is a fault in how the card was written, not the author's. It did no harm this time: the only other card holding that file is `p0f-54-cost-levers.m1-gathered`, which is in todo/. | `claim.sh`'s module check could not have kept a concurrent card off `factory/INDEX.md` while this card was in flight. |
| 6 | Medium | factory/scripts/tests/chain.sh:199 | "AC6 ... names the chain" checks `says "cg"`. Any message containing the open card `cg.f2-b` satisfies that. The dependency refusal never checks the chain name at all. I rated this below the Critical default because the messages do name the chain today (seen in my probe: "split-code chain 'fz'"). Only the guard against regression is weak. | A later edit that drops "split-code chain '<root>'" from either refusal still passes the suite, although AC6 requires the chain to be named. |
| 7 | Medium | factory/scripts/lib.sh:680-683 | One card with a dangling `parent:` anywhere on the board makes `chain_roots` fail. Every claim of a card that has modules or depends_on then exits 1. It fails closed and the message is clear. There are no dangling parents on the current board, so I found no realistic trigger. | Sandbox: `orphan.f1-a` has `parent: orphan`, and no card `orphan` exists. `claim.sh unrelated` (different modules, no dependencies) gives `FAIL card 'orphan.f1-a' names parent 'orphan'...`, exit 1. |

Notes: All 7 suites pass at 7ae375ed under /bin/bash 3.2.57; no bash 4+ constructs. Test-first real: bed0e816 precedes e1547405, tests/chain.sh identical in both; 79 failures on bed0e816 (card says 77). Checked and correct: AC1 membership, AC3 --tip, AC4 --check-base, AC5 --may-merge, chain's own open card claims, other cards on the chain's modules or depending on its closed cards HELD exit 3, refusal moves no card and makes no commit, AC7, exit codes match script headers. Deviations: (1) accepted, unowned (row 4); (2) accepted (row 3); (3) sound; (4) only three listed. Merge check assumes merge commits (DoD step 2); squash not used. Not verified against a real network remote. Guard on a copy of the real board ~3 s.
````

- Round 2: PASS — fresh `reviewer-code`, Opus 5.5 high, 2026-12-29. Verdict word for word:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | factory/scripts/lib.sh:761-766 | The code takes a successful fetch as proof that `origin/card/<root>` is gone. It is not proof when the app clone's fetch refspec leaves out `refs/heads/card/*`, as in a `--single-branch` or `--depth` clone. Rated Medium, not High, because the documented setup (README §Running two sessions at once) is one full clone of `../ebook-app`, and no factory path makes a narrowed clone. | Reproduced in a sandbox. `remote.origin.fetch=+refs/heads/master:refs/remotes/origin/master`. Chain `fe` (`fe`, `fe.f1-a`, both in done/, not merged) was pushed from a second clone. Card `dep-fe` has `depends_on: [fe.f1-a]`. `claim.sh dep-fe` gives `OK claimed dep-fe`, exit 0. The card builds from main without the chain's scope. |
| 2 | Medium | factory/scripts/lib.sh:728-733; factory/scripts/chain.sh:71, :110 | When the fetch fails, `--check-base` and `--tip` warn and then use the local refs. A missing ref still fails closed, but a stale ref passes. Not High, for four reasons. The behaviour is declared (lib.sh:726-727 and the handoff). A WARN is printed. The stale ref needs a push from another clone: in the documented single-app-repo setup, every push from a worktree updates the shared refs. And the fetch has to fail both when the author builds and when the reviewer checks. Read strictly, AC4 ("exits 0 only when HEAD contains every closed chain card's origin branch") is not met while origin cannot be seen. The orchestrator may weigh that. | Reproduced in a sandbox. Closed `bs.f1-a` gets a later commit, pushed from a second clone. The worktree sits at the old commit, and the origin URL is unreachable. `chain.sh --check-base bs.f2-b` prints `WARN could not fetch origin ...` and `ok: HEAD holds every closed card of chain 'bs'`, exit 0. `--tip` prints the stale `origin/card/bs.f1-a`, exit 0. With origin back, the same check gives `missing origin/card/bs.f1-a`, exit 2. When the chain merges, it would leave that commit off main. |
| 3 | Low | factory/scripts/tests/chain.sh:255 (comment) and :256-257 | The comment "after the fetch above: fz2 is not here" is false. The `--tip` check that the fix added on the next lines fetches `fz2` into `$APP` before the "origin unreachable" check runs. So that check runs against a ref that is present but not merged, not round 1's never-fetched case. Coverage still holds through the "names the fetch failure" check: my mutations 1 and 4 were both caught. | If a later edit drops the `says "cannot fetch origin"` check, the case "origin unreachable and never fetched" is no longer tested. The "held" check would still pass, because the stale fz2 ref is "not in master". |

Notes: All 7 suites pass at 60143120 under /bin/bash 3.2.57 (throwaway worktree, removed). Round 1 High 1 fixed: (b) unreachable → HELD exit 3 "cannot fetch origin"; (c) no origin → HELD exit 3 "has no origin"; chain-free claim exit 0 with origin down; ref of a branch deleted unmerged → HELD; merged-then-deleted claims; main fresh after a successful fetch. High 2 fixed: fbc4f988 against old code gives 9 failures; mutations each caught (claim-path fetch→true 6; chain_fetch fetch→true 2; no-origin→return 3 4; failed-fetch→return 3 5). .m1-gathered rows 3-7 byte-identical to round 1. Not graded (pre-existing, accepted as deviation 3): only the root's branch checked against main (lib.sh:769). Not verified against a real network remote.
````

Closure: Passed. Findings 1-3 to `.m1-gathered`.

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: seeded from the coordinator's decision after
  `p0f-26` round 2 (owner-delegated 2026-12-29: recommended option): chain state comes from a
  script, not prose.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: done: `chain.sh`, the chain helpers in `lib.sh`, the guard in `claim.sh` (exit 3 `HELD`), the two `split.sh` texts, `factory/INDEX.md`, `tests/chain.sh`. Deviations: (1) `claim-protocol.md` §Exit codes still says 3 means only "a card in flight holds one of its modules"; it is outside this card's modules, so left for a docs card. (2) New setting `FACTORY_APP_MAIN` (listed in `factory/INDEX.md`). (3) A chain whose cards are all closed holds no modules; only its dependents wait, until `origin/card/<root>` is in main or gone. next: review.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: released to review/ (round 1). AC1-AC9 done; chain.sh + claim guard + split.sh text; tests pass
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: released to in-progress/. round 1 FAIL: fix Highs 1-2
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: round 1 FAIL, Highs 1-2 fixed. High 1: `chain_unmerged` (lib.sh) now treats a chain as merged only on positive evidence: root's branch in main, or a fetch that succeeded in this run shows `origin/card/<root>` gone. No `origin`, or a failed fetch, is HELD (exit 3) with the reason in the message. High 2: `FETCH` checks in `tests/chain.sh` (written first, 9 failures against the old code), mutation shown. Mediums 3-7 filed verbatim as `p0f-61-claim-respects-open-chains.m1-gathered` (todo/). Not changed: `chain_fetch` still warns and continues for `--tip` and `--check-base`.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: released to review/ (round 2). round 1 Highs 1-2 fixed; Mediums 3-7 filed as .m1-gathered
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: released to done/. Passed: round 2 VERDICT: PASS
