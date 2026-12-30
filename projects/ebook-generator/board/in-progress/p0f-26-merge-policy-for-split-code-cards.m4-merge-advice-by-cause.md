---
id: p0f-26-merge-policy-for-split-code-cards.m4-merge-advice-by-cause
title: "chain_merge_advice names a reconcile card for every blocker, but rule 5 files one only for a conflict with main"
phase: 0
agent: implementer
status: in-progress
modules: [factory/scripts/lib.sh, factory/scripts/chain.sh, factory/scripts/tests/chain.sh]
depends_on: [p0f-26-merge-policy-for-split-code-cards.m3-gathered, p0f-26-merge-policy-for-split-code-cards.m5-gathered, p0f-26-merge-policy-for-split-code-cards.m6-gathered]
milestone: side
repo: knowledge-repo
severity: Low
source: p0f-26-merge-policy-for-split-code-cards.m3-gathered AC1 (m2 round 1, finding 1), 2026-12-30
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-865e0122
claimed_at: 2026-12-31T01:41:56+0530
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
- [ ] AC3 — No other file changes besides AC4's header comment; the claim.sh header and `claim-protocol.md` are already right (m3-gathered).
- [ ] AC4 — Finding 4 of `m3-gathered` round 1, header half (a comment-only change to `factory/scripts/chain.sh` lines 25-28): the header puts "a closed card with no branch on origin, branches that diverge" under exit 1 for every option, while `--check-base` exits 2 with `missing origin/card/<id>` for a closed card with no branch, does not examine divergence, and exits 1 only for no git checkout or main not found (when the root's branch is on origin). State exit 1 and exit 2 per option as `split-code-cards.md` §The chain and its tip does. No behaviour changes; `factory/scripts/tests/chain.sh` passes unchanged. Finding verbatim: "The exit-code list says 'the script's header is the reference'. The header puts 'a closed card with no branch on origin, branches that diverge' under exit 1 for every option. The new text, correctly, says `--check-base` exits 2 with `missing origin/card/<id>` and does not examine divergence. The reference it names says the opposite for that option." (the standards side is `.m5-gathered` AC4)
- [ ] AC5 — Added by `.m5-gathered` AC3 (2026-12-30; it is now a dependency): rule 5 of `split-code-cards.md` no longer has two causes but a table by `merge-card.sh` exit (a reconcile card for a conflict, or a suite that fails only on the merge; a bug card for an install or suite failure that is not the chain's; no card, a HANDOFF note and a word to the owner at once for exit 4 "git could not make the merge commit" and exit 6; for exit 7 and exit 1 "run it again", and only after the same stop twice a HANDOFF note and a word to the owner). AC1's two-cause split is widened to follow that table as `.m5-gathered` and `.m6-gathered` left it (read it from the standard, not from this line), and AC2's checks cover each branch of it that the refusal text names. The refusal cannot tell the causes apart before a merge is tried, so it may name the table ("which card to file depends on what `merge-card.sh` stopped on: split-code-cards.md rule 5") instead of listing them.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/split-code-cards.md` §Closing a chain card, rule 5 | the wording to match |
| `factory/scripts/lib.sh` `chain_merge_advice` (about line 1023) | the text to change |
| `factory/scripts/tests/chain.sh` lines 235-260 | the AC6 checks |
| `factory/scripts/chain.sh` lines 1-33 (header) | AC4 |

## Out of scope

- Changing what `claim.sh` refuses or exits with.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s factory script checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-0425fc14: seeded by `p0f-26-merge-policy-for-split-code-cards.m3-gathered` (AC1: the text change needs the advice to change; not done there). `depends_on` the m3 card so the rule 5 wording it matches has landed.
- 2026-12-30 s-Prashants-MacBook-Pro-0425fc14: modules gain `factory/scripts/chain.sh` and an AC4 (the header comment, finding 4 of `m3-gathered` round 1; coordinator's instruction).
- 2026-12-30 s-Prashants-MacBook-Pro-0425fc14: AC5 corrected by `p0f-26-merge-policy-for-split-code-cards.m6-gathered` AC8 (finding 8 of the `.m5-gathered` review): exit 7 and exit 1 are "run it again", with the note only after the same stop twice; the wording follows the table as amended, not as AC5 first named it. Board text only; not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-0425fc14: `depends_on` gains `.m6-gathered` (finding 4 of its round 1): AC5 reads the table as `.m6-gathered` leaves it, so m6 must be done first. AC5's "a suite that fails only on the merge" is now "tests that fail only on the merge, whichever module" in the table: copy the table, not that phrase. Before correction, AC5 grouped exit 7 and exit 1 with the no-card causes ("no card, a HANDOFF note and a word to the owner for exit 4 ..., exit 6, exit 7 and exit 1"); now exit 7 and exit 1 are "run it again", the note only after the same stop twice.
- 2026-12-31 s-Prashants-MacBook-Pro-865e0122: claimed.
