---
id: p0f-61-claim-respects-open-chains
title: Read a split code card's chain from a script, and make claim.sh respect an open chain
phase: 0
agent: implementer
status: review
modules: [factory/scripts/chain.sh, factory/scripts/claim.sh, factory/scripts/lib.sh, factory/scripts/split.sh, factory/scripts/tests/chain.sh]
depends_on: []
repo: knowledge-repo
severity: High
source: p0f-26-merge-policy-for-split-code-cards round 2 (Highs 1-3, Mediums 4-5) and round 1 (High 2, High 3); seeded by the coordinator's decision, 2026-12-29
claimed_by: s-Prashants-MacBook-Pro-b497c1a2
claimed_at: 2026-12-29T10:31:36+0530
branch: 
created: 2026-12-29
review_round: 1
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
| AC6 claim guard | `AC6` checks: module of an open chain, dependency on a closed chain card (fix and root), unmerged all-closed chain: each exit 3 `HELD`, naming chain, open card, module or dependency, card still in `todo/`, HEAD unchanged; own chain's open card and unrelated cards claim; merged and branch-gone chains free their dependents; closed chain frees its modules; unmet dependency still exits 1 | pass |
| AC7 split.sh text | `AC7` checks: neither "gates nothing" nor "Nothing waits on this" is written; both say the scope stays off main; a fix card is unchanged | pass |
| AC8 docs | `AC8 factory/INDEX.md lists chain.sh`; `split-code-cards.md` not edited; `cleanup.sh` drift check reports 0 | pass |
| AC9 | all seven scripts in `tests/` pass under `/bin/bash` 3.2.57: chain, board-scripts (0 failures), session-identity, known-issues-rule, dry-run, gate-records, any-tool | pass |

`release.sh <id> review` refuses without this. A review round is expensive and
there are only two — see `standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-code` (Opus 5.5 at `high`)
- Round 1: pending

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: seeded from the coordinator's decision after
  `p0f-26` round 2 (owner-delegated 2026-12-29: recommended option): chain state comes from a
  script, not prose.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: done: `chain.sh`, the chain helpers in `lib.sh`, the guard in `claim.sh` (exit 3 `HELD`), the two `split.sh` texts, `factory/INDEX.md`, `tests/chain.sh`. Deviations: (1) `claim-protocol.md` §Exit codes still says 3 means only "a card in flight holds one of its modules"; it is outside this card's modules, so left for a docs card. (2) New setting `FACTORY_APP_MAIN` (listed in `factory/INDEX.md`). (3) A chain whose cards are all closed holds no modules; only its dependents wait, until `origin/card/<root>` is in main or gone. next: review.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: released to review/ (round 1). AC1-AC9 done; chain.sh + claim guard + split.sh text; tests pass
