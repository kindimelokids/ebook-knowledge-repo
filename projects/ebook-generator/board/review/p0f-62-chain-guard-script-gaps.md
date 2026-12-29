---
id: p0f-62-chain-guard-script-gaps
title: Close the chain guard's script gaps: unmerged chains hold their modules, one chain card at a time, a merged answer
phase: 0
agent: implementer
status: review
modules: [factory/scripts/lib.sh, factory/scripts/claim.sh, factory/scripts/chain.sh, factory/scripts/tests/chain.sh, factory/INDEX.md]
depends_on: []
repo: knowledge-repo
severity: Medium
source: review of p0f-26-merge-policy-for-split-code-cards.m1-gathered round 1, 2026-12-29 (findings 1, 2) and that card's script changes 1-3
claimed_by: s-Prashants-MacBook-Pro-b497c1a2
claimed_at: 2026-12-29T12:16:41+0530
branch: 
created: 2026-12-29
review_round: 1
review_lines: 1
---

# p0f-62-chain-guard-script-gaps — Close the chain guard's script gaps

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`claim.sh` guards split-code chains (`p0f-61`), but two cases still rest on a hand rule in
`factory/standards/split-code-cards.md`: a chain whose cards are all closed but which has not merged
frees its modules, and two cards of one chain can be in flight at once when their modules are empty
or narrowed. After this card the script holds both, and says what to do. **Test-first:** every check
below is written and seen failing before the code. Models: author Sonnet 5.5 at `high`; reviewer
Opus 5.5 at `high`.

## Acceptance criteria

- [ ] AC1 — **An unmerged chain holds its modules** (script change 1, finding 1). `claim.sh`
      refuses (exit 3) a card that holds a module of a chain that has not merged, also when every
      chain card is closed. The refusal says to merge the chain first (`split-code-cards.md` rule 5,
      `chain.sh --tip <root>`), and what to do if the merge cannot be finished (no right to push
      main, or a conflict that needs review): leave the chain held, file a reconcile card by rule 6,
      and pick a card off the chain's modules. The dependency refusal ("has not merged") says the same.
- [ ] AC2 — **One chain card at a time** (script change 2, finding 2). `claim.sh` refuses (exit 3) a
      chain card while another card of its chain is in `in-progress/` or `review/`, whatever their
      modules: `[]`, narrowed, or disjoint (`c1.f1-a` on `[a]`, `c1.f2-b` on `[b]`). The refusal names
      the card in flight. A card outside the chain is not affected by this rule.
- [ ] AC3 — **A merged answer** (script change 3). `chain.sh --merged <card-id>` exits 0 when the
      chain's root is in the app's main branch, or its branch is gone after a fetch that worked; 2
      when it is not; 1 when it cannot tell (no origin, failed fetch, main not found). It fetches with
      `--prune` first. The header documents it, and `factory/INDEX.md`'s `chain.sh` row names it.
- [ ] AC4 — Each behaviour has a check in `factory/scripts/tests/chain.sh` that failed before the code
      (recorded in the handoff log); every script test passes; bash 3.2; refusals change nothing.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Factory — a script card | the gate |
| `factory/standards/split-code-cards.md` §Closing a chain card, §Starting a chain card, §The held scope | the rules the script now enforces |
| `factory/scripts/lib.sh` chain helpers (`chain_*`, `module_holder`) | where AC1-AC2 go |
| `factory/scripts/claim.sh`, `factory/scripts/chain.sh` header | the refusals; AC3 |
| `factory/scripts/tests/chain.sh` | the test pattern |
| `projects/ebook-generator/board/done/p0f-26-merge-policy-for-split-code-cards.m1-gathered.md` §Review | the findings, verbatim |

## Out of scope

- Rewriting the standard's hand rules to describe the script → `p0f-26-merge-policy-for-split-code-cards.m2-gathered`
  (depends on this card).

Findings, verbatim (review of p0f-26-merge-policy-for-split-code-cards.m1-gathered round 1):

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | factory/standards/claim-protocol.md:26; factory/standards/split-code-cards.md:88-92, :157-159 | The old skip rule used to cover one case: every chain card closed, chain not merged. In that case `claim.sh` frees the chain's modules (lib.sh:794-795 needs an open card). The new first step, "merge it before claiming", now covers it. It says nothing about a session that cannot finish the merge: no push rights to main, or a merge into a main that has moved and that it should not resolve without review. The old text would have had that session skip. Script change 1 closes this, and it has no card yet. With the step followed, the coverage matches the old rule, because both depend on the HANDOFF line, so I did not grade it High. | Chain `c1` on `languages` is all closed and unmerged after a closer died during rule 4. Session S reads the first step and tries rule 5, but the merge into main conflicts or is refused. The text does not say what to do next, so S goes on and claims a `languages` card. `claim.sh` allows it, and the card builds from main without c1's scope. |
| 2 | Medium | factory/standards/split-code-cards.md:124-128; factory/standards/claim-protocol.md:24-43; card :170-171 | AC2's "one chain card at a time" rule has two problems. (a) Nothing reaches it before a claim. It sits in §Starting a chain card, which implementer.md step 1 opens only after `claim.sh` has run. claim-protocol and AGENTS never mention it. The text also does not say what a session should do when it finds the rule already broken. (b) It says module exclusivity "already stops this when the cards hold modules". That is false for narrowed, disjoint modules (f2 round 2 finding 1 says "empty or narrowed"). Script change 2 covers only `modules: []`. | `c1` has modules [a,b]. `c1.f1-a` is narrowed to [a] and `c1.f2-b` to [b]. Two sessions claim one each: `module_holder` finds no overlap, and the chain exempts its own cards. Both branch from `origin/card/c1` and diverge. The second closer's `--tip` exits 1, and rule 6 costs a reconcile card and its loop. Script change 2, built as listed, would not prevent this. |

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (factory script) on 2026-12-29, 0 items fixed.

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | `lib.sh` `chain_claim_refusal` (module overlap with a closed, unmerged chain -> `chain_unmerged` -> held) and `chain_merge_advice`; tests `AC6 a closed chain that has not merged holds its modules` ... `pick a card off the chain's modules`, `AC6 ... and to merge it first` (dependency refusal); `mod-cm2`/`mod-cm3` still claimable | yes |
| AC2 | `lib.sh` `chain_claim_refusal` first block; tests `AC2b` (disjoint modules `ot.f1-a` in-progress; both `[]` with `oe.f1-a` in review; card outside the chain claimed) | yes |
| AC3 | `chain.sh` `merged)` branch, header, `factory/INDEX.md` row; tests `AC3m` (0 merged, gone, pruned; 2 not merged; 1 failed fetch, no origin, no main; 3 no chain) | yes |
| AC4 | failing commit 0a03ac41 (32 failures), fix commit follows; `for t in factory/scripts/tests/*.sh; do /bin/bash $t; done` all 0 failures; no bash 4 syntax | yes |


`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-code` (Opus 5.5 at `high`)
- Round 1: pending

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: seeded from p0f-26-merge-policy-for-split-code-cards.m1-gathered round 1 (coordinator's instruction).
  Ordered before `p0f-46-quoted-markers-and-kept-copies` and `p0f-61-claim-respects-open-chains.m1-gathered`
  (both hold `lib.sh`; those two now depend on this card). `factory/INDEX.md` is in the modules
  for AC3's row; `p0f-50` and `p0f-54…m1` (todo) also hold it, and `claim.sh` serializes them.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: test-first: 0a03ac41 holds the new checks, 32 failed on it (AC1 10, AC2 9, AC3 13); fix commit after it, tests/chain.sh 0 failures. Whole suite under /bin/bash: board-scripts, chain, dry-run, gate-records, known-issues-rule, session-identity, any-tool all pass.
  Deviations: (1) the old check `AC6 a closed chain frees its modules` (mod-cm1) asserted the behaviour AC1 removes; it now asserts the hold, and mod-cm2 (merged) / mod-cm3 (branch gone) assert the release. (2) `chain_unmerged`'s fetch now uses `--prune` (so the claim guard and `--merged` agree). (3) when a card both shares modules with an in-flight sibling and is of its chain, `module_holder`'s older refusal fires first; both exit 3 and name the card. (4) `claim-protocol.md` and `split-code-cards.md` still describe the hand rules: out of scope, `p0f-26...m2-gathered`.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: released to review/ (round 1).
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: released to review/ (round 1). 
