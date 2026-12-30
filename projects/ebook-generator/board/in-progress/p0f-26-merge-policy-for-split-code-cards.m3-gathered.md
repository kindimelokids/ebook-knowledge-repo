---
id: p0f-26-merge-policy-for-split-code-cards.m3-gathered
title: "Split code cards, text gaps after the m2 review: the fallback card, exit-1 procedures, exit lists, the claim path"
phase: 0
agent: spec-writer
status: in-progress
modules: [factory/standards/split-code-cards.md, factory/standards/claim-protocol.md, factory/agents/reviewer-code.md, factory/standards/INDEX.md]
depends_on: []
milestone: side
repo: knowledge-repo
severity: Medium
source: review of p0f-26-merge-policy-for-split-code-cards.m2-gathered round 1, 2026-12-30 (findings 1-3, 5-7)
claimed_by: s-Prashants-MacBook-Pro-0425fc14
claimed_at: 2026-12-30T15:33:49+0530
branch: 
created: 2026-12-30
---

# p0f-26-merge-policy-for-split-code-cards.m3-gathered — Split code cards: text gaps after the m2 review

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered: the Medium and Low findings of `p0f-26-merge-policy-for-split-code-cards.m2-gathered` round 1, except
finding 4 (the HANDOFF §Decisions row for the 2026-12-30 "last card merges its own branch" choice), which the
coordinator adds. A factory document card, like `.m2`. The text must describe the scripts as built (`chain.sh`,
`claim.sh`, `lib.sh`); a script change belongs to its own card.

## Acceptance criteria

- [ ] AC1 — Finding 1: rule 5's "cannot finish the merge" fallback, `claim-protocol.md`'s copies of it, and the exit-3 row name a card to file that rule 6 does not define (rule 6 covers diverged heads only). State what the session does when the chain does not diverge and the blocker is push rights or a conflict with main: which card, its `parent:`, its job, and who resolves it; or say plainly that the chain stays held until someone with the right merges it, and where that is recorded. If the text change needs `claim.sh`/`lib.sh` advice to change, file a script card.
- [ ] AC2 — Finding 2: rule 1's exit-1 procedure for `--may-merge` and held-scope steps 2-3 agree: when `chain.sh <root>` also exits 1 (a broken `parent:`, looping links), the closer is told what to do about re-pointing dependents and claiming next, in `split-code-cards.md` and `reviewer-code.md`.
- [ ] AC3 — Finding 3: the exit-code list in `split-code-cards.md` gives `--tip` and `--check-base` their own exit-1 causes, as `chain.sh` has them (`--check-base`: a closed card with no branch is exit 2, `missing origin/card/<id>`, a High; divergence is not examined by it), so a reviewer knows whether to write a finding or ask for a rerun.
- [ ] AC4 — Finding 5: `claim-protocol.md`'s first step and `split-code-cards.md` rule 5 give the same trigger, including `chain.sh --merged <root>` exit 2.
- [ ] AC5 — Finding 6: `claim-protocol.md`'s "performs, in this order" list has the chain-refusal step, and exit-1 row 1 lists an unreadable chain (a broken `parent:`) as a cause, so a session does not retry it as transient.
- [ ] AC6 — Finding 7: rule 4's re-check says what a closer does when `--may-merge` exits 2 or 1 after the release, not only on exit 0.
- [ ] AC7 — The Pre-flight names the search for files that cite the changed text; edits outside this card's modules are none (`standards/INDEX.md` counts are in them).

Findings 1-3 and 5-7, verbatim (review of p0f-26-merge-policy-for-split-code-cards.m2-gathered round 1):

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | factory/standards/split-code-cards.md:109-117 (rule 5 "cannot finish the merge" -> "reconcile card (rule 6)"); factory/standards/claim-protocol.md:27, :59; factory/scripts/lib.sh:1026 | Rule 6 defines the reconcile card only for diverged heads: `parent:` is "the first head `--tip` names", and the card merges the other heads in. The cannot-finish-merge fallback of rule 5, and the claim-protocol text that copies it, send a session there. That case has no diverged heads: `--tip` exits 0 with one branch, and the blocker is push rights or a conflict with main. So the card to file is unspecified, and its job is unspecified too. Its "who resolves the conflict" question is never answered. The text agrees with the script's `chain_merge_advice`, but it is not unambiguous or testable. | A session cannot push main. It leaves the chain held and files a "reconcile card" as told. It cannot fill the card in: no "first head", no heads to merge, and a card cannot grant push rights. Cards of the chain's modules stay HELD with no card that ends the hold. |
| 2 | Medium | factory/standards/split-code-cards.md:70-77 (rule 1, exit 1) vs :187-197 (held scope steps 2-3); factory/agents/reviewer-code.md:94-97 | AC7's "stated closing procedure" for `--may-merge` exit 1 names only: push unmerged, leave the merge item unticked with the message, file a bug card, re-check in rule 4. Rule 1 step 2 then says to do the held-scope steps before release. Steps 2-3 (re-point dependents, claim an open card) need the open cards "from `chain.sh <root>`". An exit 1 caused by a `parent:` naming a card on no column, or by looping links, comes from `chain_load`. `chain.sh <root>` is the same loader and fails the same way, so it cannot list the open cards. | Closer gets exit 1 from a broken `parent:`. Rule 1 sends it to the held-scope steps. `chain.sh <root>` also exits 1, so it can name no open card to re-point dependents to. The closer either stalls or invents a re-point. Dependents of the closed card then pass `claim.sh`'s depends_on check on `done/` and are only caught if `claim.sh` reads the chain. |
| 3 | Medium | factory/standards/split-code-cards.md:54-57 vs :168-171; factory/scripts/chain.sh:120-124 | The exit-1 list says `--tip` and `--check-base` both exit 1 on "a closed card with no branch on origin" and "closed branches that diverge". For `--check-base` the script does neither. A closed card with no branch is a `missing origin/card/<id>` line and exit 2, which §The base check calls a High finding. Divergence is never examined, so it shows as exit 2 only if a closed card's commits are missing from HEAD. The same section says both things. | A closed card's branch was deleted from origin. `--check-base` exits 2 with `missing origin/card/x`. The exit-codes list says exit 1: "has not run, no PASS, not a finding". The reviewer cannot tell whether to write a High finding or to ask for a rerun. |
| 5 | Low | factory/standards/claim-protocol.md:27 vs factory/standards/split-code-cards.md:102-105 | The first step says merge when HANDOFF lists the chain and `chain.sh <root>` shows no open card. Rule 5 also requires `chain.sh --merged <root>` exit 2, and says never to skip it. The claim-protocol step omits that test. | The HANDOFF chain line is stale after a merge. A session following only claim-protocol "merges" an already-merged chain. This is harmless ("Already up to date"), but the two texts disagree on the trigger. |
| 6 | Low | factory/standards/claim-protocol.md:31-44, :57 | The "performs, in this order" list has no chain-refusal step (the check `claim.sh` runs after the module check and before the HEAD record). Exit-1 row 1 does not list an unreadable chain: `claim.sh` line 56 `*) exit 1`, from `chain_claim_refusal` returning 2. The new paragraph on :29 and the exit-3 row do cover the refusal itself. | A session sees exit 1 caused by a broken `parent:` link, finds no matching cause in row 1, and may retry as if it were transient. |
| 7 | Low | factory/standards/split-code-cards.md:89-101 (rule 4) | The re-check says what to do on `--may-merge` exit 0 but not on exit 2 or 1. Rule 1 sends an exit-1 closer to the re-check "after the release". | A closer whose re-check exits 1 (the same board fault) has no instruction, so the chain may never get a merger. Rule 5 catches it later only if a session reads HANDOFF or hits a HELD refusal. |

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `projects/ebook-generator/board/done/p0f-26-merge-policy-for-split-code-cards.m2-gathered.md` §Review | the findings |
| `factory/standards/split-code-cards.md` | rules 1, 4, 5, 6; §The chain and its tip |
| `factory/standards/claim-protocol.md` §Claiming a card, §Exit codes | the claim path |
| `factory/agents/reviewer-code.md` §Chain card | finding 2 |
| `factory/scripts/chain.sh` header, `factory/scripts/claim.sh` header, `factory/scripts/lib.sh` `chain_merge_advice` | the scripts as built |

## Out of scope

- Script changes: a text that needs one files its own card.
- Finding 4 (HANDOFF §Decisions row) → the coordinator.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-spec.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-0425fc14: seeded from p0f-26-merge-policy-for-split-code-cards.m2-gathered round 1 (coordinator's instruction).
  Modules overlap `p0f-46…m2-gathered` (`claim-protocol.md`, `standards/INDEX.md`), `p0f-56…m1-gathered` and
  `p0f-61…m1-gathered` (`claim-protocol.md`), all in `todo/` and none in flight, so `depends_on` is empty; `claim.sh` serializes them at claim time.
- 2026-12-30 s-Prashants-MacBook-Pro-0425fc14: claimed.
