---
id: p0f-26-merge-policy-for-split-code-cards.m6-gathered
title: "Split code cards, text gaps after the m5 review: exit-5 split, who files, verdict value, INDEX counts, exit-1 causes, delegated marks"
phase: 0
agent: spec-writer
reviewer: reviewer-spec
status: review
modules: [factory/standards/split-code-cards.md, factory/standards/claim-protocol.md, factory/agents/reviewer-code.md, factory/standards/INDEX.md]
depends_on: [p0f-26-merge-policy-for-split-code-cards.m5-gathered]
milestone: side
repo: knowledge-repo
severity: Medium
source: review of p0f-26-merge-policy-for-split-code-cards.m5-gathered round 1, 2026-12-30 (findings 1-9)
claimed_by: s-Prashants-MacBook-Pro-0425fc14
claimed_at: 2026-12-30T16:00:47+0530
branch: 
created: 2026-12-30
review_round: 1
review_lines: 1
---

# p0f-26-merge-policy-for-split-code-cards.m6-gathered — Split code cards: text gaps after the m5 review

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered: the Medium and Low findings of `p0f-26-merge-policy-for-split-code-cards.m5-gathered` round 1 (PASS). A
factory document card, like `.m5`. The text must describe the scripts as built (`chain.sh`, `claim.sh`, `lib.sh`,
`merge-card.sh`); a script change belongs to its own card. Finding 8 corrects a card (`.m4`), not a script. The
last criterion closes the loop: this is the last gathered card of the chain.

## Acceptance criteria

- [ ] AC1 — Finding 1: the owner-delegated exit-5 split is stated one way in rule 5's table, rule 6's trigger and `claim-protocol.md` §Claiming a card: say which modules count as "the chain's" (for example the union of the members' `modules:`), what wins when tests of both kinds fail, and what is filed when a test of another module fails because of an interaction with the chain (a reconcile card, since a bug card has nothing to fix in main and leaves the chain held with no one assigned).
- [ ] AC2 — Finding 2: on a board fault, who files the bug card is stated once and does not contradict `reviewer-code.md`'s read-only Never: for example the reviewer names the fault and the need for a bug card in the verdict's Notes and the author files it (as the may-merge item already says), or the coordinator does. `reviewer-code.md` and `split-code-cards.md` §The base check agree.
- [ ] AC3 — Finding 3: the verdict a reviewer records on a board fault is named, one of the values `review-loop.md` §The verdict allows, with its effect on the round count (BLOCKED gives the round back, review-loop.md:45-47; FAIL with an empty table spends it). `reviewer-code.md` and `split-code-cards.md` §The base check say the same value and drop "no review round is spent" unless that value makes it true.
- [ ] AC4 — Finding 4: `factory/standards/INDEX.md` line counts agree with the files (`split-code-cards.md` at ~225 is 268 lines; recount `claim-protocol.md` and any other row whose file this chain changed) so `cleanup.sh` reports no drift for them. (The Pre-flight line of `.m5-gathered` was corrected when its round closed.)
- [ ] AC5 — Finding 5: rules 3, 4 and 5 give the `--tip` and `--merged` exit-1 causes as the governing list does: a failed fetch is a `--tip` warning (stale refs, not exit 1), and the `--merged` causes include no git checkout and main not found (while the root's branch is on origin). Cite the list instead of repeating a shorter one.
- [ ] AC6 — Finding 6: the exit-1 row of rule 5's table names "a directory is in the way", does not promise that every message names a remedy ("no such branch" names none: say what to do), and does not send exit 1 to "as for exit 7" with a note that says exit 7; the HANDOFF note names the exit the session saw.
- [ ] AC7 — Finding 7: the sentence that the `chain.sh` header "still says" the wrong thing is reworded so it is true before and after `.m4-merge-advice-by-cause`: this list governs, and where the header comment differs, follow this list.
- [ ] AC8 — Finding 8: `p0f-26-merge-policy-for-split-code-cards.m4-merge-advice-by-cause` AC5 is corrected: exit 7 and exit 1 are "run it again; after the same stop twice, a HANDOFF note and a word to the owner", not grouped with the no-card causes of the first action; and the "taken from" wording follows the table as amended here. The m4 card file is the only file edited besides the modules.
- [ ] AC9 — Finding 9: the owner-delegated choices of `.m5-gathered` are marked in the text where they stand (rule 2's held-scope checker and the board-fault "the base check governs" rule, and the lost-branch case of rule 3, which is unmarked at :108-:121), and `board/HANDOFF.md` §Decisions gets one 2026-12-30 row for them, in the style of the rows above it, owner-delegated: recommended option, for the owner's bulk review.
- [ ] AC10 — Close the loop. This card's review takes its Mediums into the standard's own known-gaps note, not a further `.m7` card, unless a finding is High (coordinator, owner-delegated 2026-12-30: recommended option). Each round of this chain has turned up fresh edge cases in rare failure paths, and the returns are falling. So: add a short "Known gaps" note at the end of `factory/standards/split-code-cards.md` (inside the 300 lines, in its INDEX) that this card's review fills with its own Mediums and Lows; the reviewer's PASS then leaves no further card.

Findings, verbatim (review of p0f-26-merge-policy-for-split-code-cards.m5-gathered round 1):

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | factory/standards/split-code-cards.md:156-157 and :167-169; factory/standards/claim-protocol.md:27 | The owner-delegated exit-5 split is not stated one way. Row 156 files a reconcile card only for "tests of the chain's modules that the chain's tip passed alone". Row 157 files a bug card for "a test of another module" and says "main or the install is at fault, not the chain". Rule 6's trigger (:168-169) and claim-protocol.md:27 say a reconcile card for "a suite that fails only on the merge". Under that wording a failing test of another module also qualifies, because it passed on the tip alone. Nothing says which rule wins, what happens when both kinds of test fail, or which modules count as "the chain's" (the union of the members' `modules:`?). | The merged tree fails a test in a module the chain did not list, because the chain changed behaviour that module relies on. Row 157 says bug card and "main is at fault", so the chain stays held. Rule 6 and claim-protocol say reconcile card. Two sessions file different cards for one failure. A bug card whose fault is an interaction has nothing to fix in main, so the chain stays held with no one assigned. |
| 2 | Medium | factory/agents/reviewer-code.md:96-97; factory/standards/split-code-cards.md:232-233 | On a board fault the reviewer is told to "make sure a bug card ... exists (file it if not)" and to "file a bug card for the fault if none exists". Filing a card creates a file in the knowledge repo. The same agent file forbids it: "Edit any file" (:130) and "Use Bash to write, edit ... or commit anything in either repo" (:135). The same section's may-merge item (:103) says the bug card is "the author's to file". The card has no one else to file it. | The reviewer gets exit 1 from `--check-base`. It either breaks its read-only Never to file the card, or it does not file one. The card then waits in `review/` and nothing clears the fault, because the bug card is what the re-run is waiting on. |
| 3 | Medium | factory/agents/reviewer-code.md:94-98; factory/standards/split-code-cards.md:231-234 | AC1 asks which item governs and whether a PASS is possible. The text says "no PASS and no finding; no review round is spent", but it never names the verdict value to record. review-loop.md:112-128 allows only PASS, FAIL or BLOCKED. Only BLOCKED gives the round back (:45-47), and neither file says BLOCKED. | The reviewer cannot write PASS and has no finding to attach to a FAIL. A reviewer who records FAIL with an empty table spends round 1 (`release.sh` counts it), which contradicts "no review round is spent". Another reviewer writes BLOCKED. Two reviewers of the same fault leave the card in different states. |
| 4 | Medium | projects/ebook-generator/board/review/p0f-26-merge-policy-for-split-code-cards.m5-gathered.md:94 (AC9 evidence); factory/standards/INDEX.md:15,17 | The Pre-flight says "`standards/INDEX.md` not touched; no count drift". That is false. INDEX.md:15 gives split-code-cards.md as "~225" lines. The file is 268 lines (counted by grep). That is 19% over, and `~` means within 10% (:17). AC9 says drifted counts "go to a card". No card exists: `p0f-53-index-counts-leftovers` does not mention it. | The record claims a check that fails. `cleanup.sh` reports the drift and no card owns it. A later session trusts the Pre-flight and does not look. |
| 5 | Low | factory/standards/split-code-cards.md:115-118; :130-131; :143-144 | Rule 3 lists "a failed fetch" as a `--tip` exit-1 cause. `--tip` only warns on a failed fetch (chain.sh:79, lib.sh:977-982), and the standard says so itself at :70-72. Rules 4 and 5 give "no origin, a failed fetch" as the `--merged` exit-1 causes. They leave out "no git checkout" and "main not found", which the governing list at :65-67 names. | A closer who gets `--merged` exit 1 for "no main" finds that cause in neither rule. A closer whose `--tip` fetch failed sees exit 0 with a warning and does not match the "exit 1" text. |
| 6 | Low | factory/standards/split-code-cards.md:161; factory/scripts/merge-card.sh:39-41,88,111-115 | The exit-1 row says "do what the message names", but the message for "no such branch" (merge-card.sh:88) names no remedy. The row also omits "a directory is in the way", which is a real exit-1 cause. Its fallback "as for exit 7" tells the session to append `merge waits: merge-card.sh exit 7` for a stop that was exit 1. | A session stops on exit 1 twice and records "exit 7" on the HANDOFF line. The next session reads the wrong cause and the wrong remedy. |
| 7 | Low | factory/standards/split-code-cards.md:50-53; projects/ebook-generator/board/todo/p0f-26-merge-policy-for-split-code-cards.m4-merge-advice-by-cause.md:43 | The standard says the `chain.sh` header "still says" the wrong thing and that m4 corrects it. m4 AC3 forbids changing any other file, so no card removes this sentence from the standard once m4 lands. | After m4 the header is right and the standard still calls it wrong. The next reviewer reads a conflict that is not there. |
| 8 | Low | projects/ebook-generator/board/todo/p0f-26-merge-policy-for-split-code-cards.m4-merge-advice-by-cause.md:45 (AC5) vs split-code-cards.md:160-161 | AC5 groups exit 7 and exit 1 with "no card, a HANDOFF note and a word to the owner". The table's first action for those two is "run it again". The note is added only after the same stop twice. AC5 also says the wording is "taken from" the table. | An implementer copies AC5's grouping into the refusal text. The refusal then tells a session to append the note on the first exit 7. |
| 9 | Low | factory/standards/split-code-cards.md:95-104 and :230-236 | The held-scope checker (rule 2) and the board-fault "the base check governs" rule are owner-delegated choices (card handoff log, 2026-12-30). The text marks only rule 3 (:108, :121) and rule 5 (:148) as delegated. HANDOFF §Decisions has no 2026-12-30 row for these choices. | The owner's bulk review at the gate lists only the marked choices. Two delegated decisions are never shown to the owner. |

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `projects/ebook-generator/board/done/p0f-26-merge-policy-for-split-code-cards.m5-gathered.md` §Review | the findings |
| `factory/standards/split-code-cards.md` | rules 1-6, §The base check, §The held scope |
| `factory/standards/claim-protocol.md` §Claiming a card, §Exit codes | finding 1, 5 |
| `factory/agents/reviewer-code.md` §Chain card | findings 2, 3 |
| `factory/standards/review-loop.md` §The verdict (and the BLOCKED rule) | finding 3 |
| `factory/standards/INDEX.md` | finding 4 |
| `projects/ebook-generator/board/HANDOFF.md` §Decisions made since KICKOFF (its last rows) | finding 9 |
| `projects/ebook-generator/board/todo/p0f-26-merge-policy-for-split-code-cards.m4-merge-advice-by-cause.md` AC3, AC5 | finding 8 |
| `factory/scripts/merge-card.sh` header and `keep`/`after_merge` | findings 1, 6 |

## Out of scope

- Script changes (`chain.sh` header, `lib.sh` `chain_merge_advice`) → `p0f-26-merge-policy-for-split-code-cards.m4-merge-advice-by-cause`.
- A further `.m7` card for this card's own Mediums and Lows (AC10), unless a finding is High.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist (Factory document card) on 2026-12-30, 2 items fixed while checking (rule 6's trigger said "a suite", now "tests"; the claim-protocol's exit 7 / exit 1 clause now says "after the same stop twice").

| AC | Evidence | Met? |
|---|---|---|
| AC1 | `split-code-cards.md` rule 5 table rows exit 5 (module does not matter; chain's modules = union of `modules:` of `chain.sh <root>` cards; reconcile vs bug by "passes on tip alone and on main alone"), the "both kinds" sentence below the table, rule 6's trigger; `claim-protocol.md:27` | yes |
| AC2 | `split-code-cards.md` §The base check ("The reviewer files nothing: the card's author, or the coordinator ... files the bug card"); `reviewer-code.md` Chain card, base-check item, same words; Never list unchanged | yes |
| AC3 | Both name `VERDICT: BLOCKED` and "gives the round back" (`review-loop.md` §The verdict; `release.sh:237` `BLOCKED) rounds=$((rounds-1))`); "no review round is spent" is gone (`git grep` finds none) | yes |
| AC4 | `factory/standards/INDEX.md` row 8 now ~285, file is 283 lines; `claim-protocol.md` 273 vs ~270 unchanged; `cleanup.sh` INDEX drift lists only `known-issues-adr.md` and `feature-03-generation.md` (not this card's) | yes |
| AC5 | Rules 3, 4, 5 cite [the list](#the-chain-and-its-tip); rule 3 says a failed fetch is only a `--tip` warning (chain.sh:79, lib.sh:977-982) | yes |
| AC6 | Rule 5 table exit 1 row: lists "a directory is in the way", gives the remedy for "no such branch" (`merge-card.sh:88`), and writes `merge-card.sh exit 1, <the cause>` | yes |
| AC7 | The sentence at "Exit codes. This list governs." now true before and after `.m4` | yes |
| AC8 | m4 card AC5 corrected, log line added (`todo/p0f-26-...m4-merge-advice-by-cause.md`) | yes |
| AC9 | Marks added: rule 2 "Who checks", §The base check, rule 3 lost-branch clause (mark moved to its start); HANDOFF §Decisions row 2026-12-30 (HANDOFF is 297 lines) | yes |
| AC10 | `split-code-cards.md` §Known gaps, listed in its INDEX (283 lines) | yes |

No script edited. `factory/scripts/tests/chain.sh` not rerun for results (no script changed).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-0425fc14: seeded from p0f-26-merge-policy-for-split-code-cards.m5-gathered round 1 (coordinator's instruction); AC10 closes the loop (owner-delegated 2026-12-30: recommended option).
- 2026-12-30 s-Prashants-MacBook-Pro-0425fc14: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-0425fc14: modules gained `projects/ebook-generator/board/HANDOFF.md` (AC9 row) and the m4 card file (AC8), as the coordinator's brief said; both edited with this log line. Owner-delegated 2026-12-30: recommended option: exit-5 split by "passes on tip alone and on main alone" with the module immaterial; board fault records BLOCKED; exit 1 row gets a remedy and a note after the same stop twice. Known gaps note added (AC10).
- 2026-12-30 s-Prashants-MacBook-Pro-0425fc14: released to review/ (round 1). 
