---
id: p0f-26-merge-policy-for-split-code-cards.m4-merge-advice-by-cause
title: "chain_merge_advice names a reconcile card for every blocker, but rule 5 files one only for a conflict with main"
phase: 0
agent: implementer
status: done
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
review_round: 1
review_lines: 1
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

- [x] AC1 — `chain_merge_advice` keeps its first sentence and its "leave the chain held ... pick a card off the chain's modules" part, and splits the rest by cause: a conflict that needs review -> "file a reconcile card (rule 6)"; no right to push main -> "file no card: add `merge waits for someone who may push main` to the HANDOFF chain line and tell the owner" (rule 5's wording).
- [x] AC2 — `factory/scripts/tests/chain.sh` checks both causes appear in the refusal of a closed, unmerged chain, in the module refusal and in the dependency refusal; the existing AC6 checks (`reconcile card`, `leave the chain held`) still pass; the whole script passes.
- [x] AC3 — No other file changes besides AC4's header comment; the claim.sh header and `claim-protocol.md` are already right (m3-gathered).
- [x] AC4 — Finding 4 of `m3-gathered` round 1, header half (a comment-only change to `factory/scripts/chain.sh` lines 25-28): the header puts "a closed card with no branch on origin, branches that diverge" under exit 1 for every option, while `--check-base` exits 2 with `missing origin/card/<id>` for a closed card with no branch, does not examine divergence, and exits 1 only for no git checkout or main not found (when the root's branch is on origin). State exit 1 and exit 2 per option as `split-code-cards.md` §The chain and its tip does. No behaviour changes; `factory/scripts/tests/chain.sh` passes unchanged. Finding verbatim: "The exit-code list says 'the script's header is the reference'. The header puts 'a closed card with no branch on origin, branches that diverge' under exit 1 for every option. The new text, correctly, says `--check-base` exits 2 with `missing origin/card/<id>` and does not examine divergence. The reference it names says the opposite for that option." (the standards side is `.m5-gathered` AC4)
- [x] AC5 — Added by `.m5-gathered` AC3 (2026-12-30; it is now a dependency): rule 5 of `split-code-cards.md` no longer has two causes but a table by `merge-card.sh` exit (a reconcile card for a conflict, or a suite that fails only on the merge; a bug card for an install or suite failure that is not the chain's; no card, a HANDOFF note and a word to the owner at once for exit 4 "git could not make the merge commit" and exit 6; for exit 7 and exit 1 "run it again", and only after the same stop twice a HANDOFF note and a word to the owner). AC1's two-cause split is widened to follow that table as `.m5-gathered` and `.m6-gathered` left it (read it from the standard, not from this line), and AC2's checks cover each branch of it that the refusal text names. The refusal cannot tell the causes apart before a merge is tried, so it may name the table ("which card to file depends on what `merge-card.sh` stopped on: split-code-cards.md rule 5") instead of listing them.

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

- [x] Checked against `factory/agents/reviewer-code.md`'s factory script checklist on 2026-12-31, 1 item fixed (the AC4 header first dropped "no origin, a failed fetch" for `--tip` and `--check-base`; the code, `chain_fetch_or_die`, exits 1 on both, so they stay).

| AC | Evidence | Met |
|---|---|---|
| AC1 | `lib.sh` `chain_merge_advice`: first sentence kept; "leave the chain held and pick a card off the chain's modules" kept; then one line per row of rule 5's table: conflict / merge-only test failure -> reconcile card (rule 6); install or suite failure not the chain's -> bug card; exit 4 "git could not make the merge commit" and exit 6 -> no card, the table's HANDOFF phrase, tell the owner; exit 7 / exit 1 -> run it again, note only after the same stop twice | yes |
| AC2 | `tests/chain.sh`: 8 new checks after the dependency refusal (`dep-cm1`) and 8 after the module refusal (`mod-cm1`), one per table row plus the table reference and the old text gone; the 16 failed at the test commit bb2a51e2 ("16 failure(s)"), and pass after 386412e2; the AC6 `reconcile card` / `leave the chain held` checks unchanged and passing; whole script 211 ok, 0 failures | yes |
| AC3 | `git diff bb2a51e2~1 386412e2 --stat`: only `factory/scripts/lib.sh`, `factory/scripts/chain.sh` (header comment), `factory/scripts/tests/chain.sh` | yes |
| AC4 | `chain.sh` header: exit 1 stated per option (`--tip`, `--check-base`, `--merged`); `--check-base` names a closed card with no branch on origin as exit 2 (`missing origin/card/<id>`) and says divergence is not examined; comment only (`bash -n` ok); `tests/chain.sh` passes | yes |
| AC5 | the advice names rule 5's table as `.m5`/`.m6-gathered` left it (read from `split-code-cards.md` §Closing a chain card, rule 5), each row covered by a check in both refusals | yes |

Test runs (/bin/bash 3.2, after 386412e2): `tests/chain.sh` 211 ok, 0 failures; `tests/worktree-base.sh` 26 ok, 0 failures; `tests/pre-review.sh` 361 ok, 0 failures; `tests/merge-card.sh` 270 ok, 0 failures; `tests/board-scripts.sh` (claim.sh uses `chain_merge_advice`) 942 ok, 0 failures.

Note for the reviewer, not fixed (out of this card's modules): `split-code-cards.md` §The chain and its tip says that for `--tip` and `--check-base` a failed fetch is only a warning, and its exit-1 list for `--check-base` omits no origin / a failed fetch; `chain.sh` calls `chain_fetch_or_die` for both, so both exit 1. The header now follows the code.

## Review

- Reviewer agent: `reviewer-code`
- Round 1:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | `factory/scripts/lib.sh:1193` | The advice leaves out four details of rule 5's table. (a) Exit 5 "merge-only" row: the reconcile card must name the failing tests. (b) Exit 7 / exit 1 row: the exact HANDOFF phrases `merge waits: merge-card.sh exit 7` and `merge waits: merge-card.sh exit 1, <the cause>`. (c) Exit 1: "fix it, then run it again". The advice says only "file nothing, run it again". (d) "When both kinds of test fail, file both cards". The card allows naming the table instead of listing it, and the line points to it. | A session whose `merge-card.sh` stops with exit 1 on "no such branch" is told "file nothing, run it again". It gets the same stop and has no cue to run `git fetch origin card/<id>:card/<id>`. A session that writes the second-stop note picks its own wording, not the table's phrase. Both are recoverable, because the refusal names the table. |
| 2 | Low | `factory/scripts/tests/chain.sh:258-290` | The retained clause "leave the chain held and pick a card off the chain's modules" is asserted only in the module refusal (the AC6 checks), not in the dependency refusal. Both refusals call the same `chain_merge_advice`. | A mutant that drops the clause is caught by the module-refusal AC6 check, not by any dependency-refusal check. I found no way for the two paths to diverge. |

Notes:
- Table check: `claim.sh` run on a closed, unmerged chain in a scratch sandbox at 520ef0b0, for both refusals; each line matches its row of rule 5's table, apart from the omissions in finding 1.
- Author's fetch-failure note is stale: p0f-61.m2 (24eadff1) already aligned split-code-cards.md with chain.sh (exit 1 on a failed fetch). No card needed.
- tests/chain.sh 0 failures; tests/merge-card.sh 270 ok, 0 failures; board-scripts.sh skipped as instructed.
- Test-first order holds (bb2a51e2 before 386412e2).
- 11 advice-text mutants: 10 caught by m4 checks, the 11th only by the module-refusal AC6 check (finding 2).
- Scope: only the three declared modules; claim.sh exit codes unchanged.
````

Lows folded (coordinator exception to rule 6, 2026-12-31), test-first: tests c4ffb4bf (8 failed), fix 101bbb59. L1: the advice now names the failing tests for the reconcile card, "file both" when both kinds fail, "fix the cause, then run it again" for exit 1, and the table's exact HANDOFF phrases for exit 7 and exit 1. L2: the dependency refusal now asserts the retained clause too. After the fix: tests/chain.sh 216 ok, 0 failures; tests/merge-card.sh 270 ok, 0 failures (/bin/bash 3.2).

Closure: Passed. Lows 1-2 folded on this card (coordinator exception, 2026-12-31); no follow-up cards.

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-0425fc14: seeded by `p0f-26-merge-policy-for-split-code-cards.m3-gathered` (AC1: the text change needs the advice to change; not done there). `depends_on` the m3 card so the rule 5 wording it matches has landed.
- 2026-12-30 s-Prashants-MacBook-Pro-0425fc14: modules gain `factory/scripts/chain.sh` and an AC4 (the header comment, finding 4 of `m3-gathered` round 1; coordinator's instruction).
- 2026-12-30 s-Prashants-MacBook-Pro-0425fc14: AC5 corrected by `p0f-26-merge-policy-for-split-code-cards.m6-gathered` AC8 (finding 8 of the `.m5-gathered` review): exit 7 and exit 1 are "run it again", with the note only after the same stop twice; the wording follows the table as amended, not as AC5 first named it. Board text only; not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-0425fc14: `depends_on` gains `.m6-gathered` (finding 4 of its round 1): AC5 reads the table as `.m6-gathered` leaves it, so m6 must be done first. AC5's "a suite that fails only on the merge" is now "tests that fail only on the merge, whichever module" in the table: copy the table, not that phrase. Before correction, AC5 grouped exit 7 and exit 1 with the no-card causes ("no card, a HANDOFF note and a word to the owner for exit 4 ..., exit 6, exit 7 and exit 1"); now exit 7 and exit 1 are "run it again", the note only after the same stop twice.
- 2026-12-31 s-Prashants-MacBook-Pro-865e0122: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-865e0122: tests bb2a51e2 (16 fail), fix 386412e2; all five test scripts green; released to review/.
- 2026-12-31 s-Prashants-MacBook-Pro-865e0122: round 1 PASS recorded, Lows folded (c4ffb4bf, 101bbb59), closure line.
- 2026-12-31 s-Prashants-MacBook-Pro-865e0122: released to review/ (round 1). 
- 2026-12-31 s-Prashants-MacBook-Pro-865e0122: released to done/. round 1 PASS; Lows folded
