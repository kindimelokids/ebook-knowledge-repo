---
id: p0f-26-merge-policy-for-split-code-cards.m4-merge-advice-by-cause
title: "chain_merge_advice names a reconcile card for every blocker, but rule 5 files one only for a conflict with main"
phase: 0
agent: implementer
status: todo
modules: [factory/scripts/lib.sh, factory/scripts/tests/chain.sh]
depends_on: [p0f-26-merge-policy-for-split-code-cards.m3-gathered]
milestone: side
repo: knowledge-repo
severity: Low
source: p0f-26-merge-policy-for-split-code-cards.m3-gathered AC1 (m2 round 1, finding 1), 2026-12-30
created: 2026-12-30
claimed_by:
claimed_at:
branch:
---

# p0f-26-merge-policy-for-split-code-cards.m4-merge-advice-by-cause — advice text follows rule 5

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`factory/scripts/lib.sh` `chain_merge_advice` ends with "If the merge cannot be finished (no right to push
main, or a conflict that needs review), leave the chain held, file a reconcile card (rule 6), and pick a card
off the chain's modules." `split-code-cards.md` rule 5 (as of `m3-gathered`) says the card is filed only for a
conflict with main; with no right to push main nothing is filed, the HANDOFF chain line says so, and the chain
stays held until someone who may push main merges it. The refusal text must say the same. Factory script
card; reviewer `reviewer-code` (factory script checklist).

## Acceptance criteria

- [ ] AC1 — `chain_merge_advice` keeps its first sentence and its "leave the chain held ... pick a card off the chain's modules" part, and splits the rest by cause: a conflict that needs review -> "file a reconcile card (rule 6)"; no right to push main -> "file no card: add `merge waits for someone who may push main` to the HANDOFF chain line and tell the owner" (rule 5's wording).
- [ ] AC2 — `factory/scripts/tests/chain.sh` checks both causes appear in the refusal of a closed, unmerged chain, in the module refusal and in the dependency refusal; the existing AC6 checks (`reconcile card`, `leave the chain held`) still pass; the whole script passes.
- [ ] AC3 — No other file changes; the claim.sh header and `claim-protocol.md` are already right (m3-gathered).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/split-code-cards.md` §Closing a chain card, rule 5 | the wording to match |
| `factory/scripts/lib.sh` `chain_merge_advice` (about line 1023) | the text to change |
| `factory/scripts/tests/chain.sh` lines 235-260 | the AC6 checks |

## Out of scope

- Changing what `claim.sh` refuses or exits with.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s factory script checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-0425fc14: seeded by `p0f-26-merge-policy-for-split-code-cards.m3-gathered` (AC1: the text change needs the advice to change; not done there). `depends_on` the m3 card so the rule 5 wording it matches has landed.
