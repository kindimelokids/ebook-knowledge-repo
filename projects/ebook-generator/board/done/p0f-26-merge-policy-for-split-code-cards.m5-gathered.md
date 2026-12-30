---
id: p0f-26-merge-policy-for-split-code-cards.m5-gathered
title: "Split code cards, text gaps after the m3 review: reviewer-code chain items, merge blockers, rule cross-references, exit lists"
phase: 0
agent: spec-writer
reviewer: reviewer-spec
status: done
modules: [factory/standards/split-code-cards.md, factory/standards/claim-protocol.md, factory/agents/reviewer-code.md]
depends_on: [p0f-26-merge-policy-for-split-code-cards.m3-gathered]
milestone: side
repo: knowledge-repo
severity: Medium
source: review of p0f-26-merge-policy-for-split-code-cards.m3-gathered round 1, 2026-12-30 (findings 1-3, 5-8, and the standards side of 4)
claimed_by: s-Prashants-MacBook-Pro-0425fc14
claimed_at: 2026-12-30T15:49:00+0530
branch: 
created: 2026-12-30
review_round: 1
review_lines: 1
---

# p0f-26-merge-policy-for-split-code-cards.m5-gathered — Split code cards: text gaps after the m3 review

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered: the Medium and Low findings of `p0f-26-merge-policy-for-split-code-cards.m3-gathered` round 1. A factory
document card, like `.m3`. The text must describe the scripts as built (`chain.sh`, `claim.sh`, `lib.sh`, `merge-card.sh`);
a script change belongs to its own card. The header half of finding 4 (`chain.sh`'s header comment) is a script change
and is an acceptance criterion of `p0f-26-merge-policy-for-split-code-cards.m4-merge-advice-by-cause`, not of this card.

## Acceptance criteria

- [ ] AC1 — Finding 1: the Chain card section of `reviewer-code.md` no longer contradicts itself on a board fault. Both commands share one preamble, so when `--may-merge` exits 1 the base check does too; say which item governs (whether a PASS is possible then, and who clears it), and make the section's own gate ("`chain.sh <id>` exits 0") true or restate it. `split-code-cards.md` (the reviewer's items versus rule 1) agrees.
- [ ] AC2 — Finding 2: the held-scope check ("only the HANDOFF line, marked `re-point and claim pending`, invented no re-point") is moved to whoever can see it: it happens at close, after the PASS, so name its checker (for example the closer's own handoff log, or the bug card's closer) or drop the reviewer's item. `reviewer-code.md` and `split-code-cards.md` rule 2 agree.
- [ ] AC3 — Finding 3: rule 5's "cannot finish the merge" covers what `merge-card.sh` exits 4-7 do (an install or suite failure on the merged tree, a merge commit git cannot make, origin declining the push), not only a conflict and no push right: for each, say whether the session files a reconcile card, a bug card, or leaves the chain held, and who resolves it. `claim-protocol.md` (the first step and the exit-3 row) carries the same split. If the text needs `chain_merge_advice` to change, add it to `p0f-26-merge-policy-for-split-code-cards.m4-merge-advice-by-cause`.
- [ ] AC4 — Finding 4, standards side: `split-code-cards.md`'s exit-code list no longer names `chain.sh`'s header as "the reference" for exit 1 per option while the header says otherwise; reword the pointer so the standard's own per-option list governs, and note that the header is corrected by the m4 card. The header comment itself is not edited here.
- [ ] AC5 — Finding 5: the references to "rule 1" for "steps 2-3 wait" and "invent no re-point" (`split-code-cards.md` held scope, `reviewer-code.md`) name rule 2, where the wording lives.
- [ ] AC6 — Finding 6: rule 4's re-check exit 1 says to file the bug card when none exists (the closing card filed one only for its own exit 1), and rule 2's and rule 4's HANDOFF phrases are one line (or each says it is added to the other), so the closer of the bug card finds the instruction to re-run the re-check.
- [ ] AC7 — Finding 7: the `--merged` exit-1 causes in `split-code-cards.md` name "no git checkout" and say that "main not found" arises only when the root's branch is still on origin (otherwise `--merged` exits 0, as `chain.sh` does).
- [ ] AC8 — Finding 8: rule 3's "`--tip` exits 1, do not merge: ... so rule 6" sends a session to rule 6 only for divergence; the other `--tip` exit-1 causes (no git checkout, a closed card with no branch on origin, an unreadable board) say what to do instead.
- [ ] AC9 — The Pre-flight names the search for files that cite the changed text; edits outside this card's modules are none (`standards/INDEX.md` counts, if they drift, go to a card).

Findings, verbatim (review of p0f-26-merge-policy-for-split-code-cards.m3-gathered round 1):

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | factory/agents/reviewer-code.md:88-98 (also factory/standards/split-code-cards.md:194-195 vs :70-82) | The Chain card section contradicts itself on a board fault. The base-check item says exit 1 means "no PASS until it exits 0". The May-merge item says `--may-merge` exit 1 is "not a finding" and the author closes unmerged. Both commands share one preamble (`chain.sh:50-52`: `chain_load`, then `chain_root_of`, which dies on a broken or looping `parent:`), so when the second exits 1 the first does too. The section's own gate, "`chain.sh <id>` exits 0", is also false in that case. | A closing card's `parent:` names a card on no column. The reviewer gets exit 1 from `--check-base` and from `--may-merge`. One item bars a PASS and the other says to proceed. A reviewer who follows the second PASSes without the base check. One who follows the first can never PASS, and the card stalls until the bug card clears. |
| 2 | Medium | factory/agents/reviewer-code.md:99-100 (rule 2 at split-code-cards.md:83-89) | The reviewer is told to "check that the author did only the HANDOFF line ... marked `re-point and claim pending`, and invented no re-point". The author does that at close, after the PASS and before `release.sh done` (rule 2, "Do the held scope steps before release.sh"). It does not exist while the reviewer is grading. Nobody else is named as checking it, so the rule has no checker (reviewer-spec: "a rule is enforced by a script, or says who checks it"). | At review time there is no HANDOFF line and no re-point. The reviewer cannot tick the item. The author can then guess a re-point, since `chain.sh <root>` names no open card, and nothing catches it. |
| 3 | Medium | factory/standards/split-code-cards.md:125-133 (and claim-protocol.md:27, :61) | "Cannot finish the merge" is split into only two causes: a conflict with main, and no right to push. `merge-card.sh` (header, exit codes 4-7) has other ways to stop. Exit 5 is an install or suite failure on the merged tree. Exit 4 is a merge commit git cannot make (signing, a hook), which is not a conflict. Exit 6 is origin declining the push, which the text equates with "no right". No bullet covers a suite that fails after the merge with main. | The chain merges without conflict and the suite fails (`merge-card.sh` exit 5, worktree kept, nothing pushed). Rule 5 says to "leave it held" and offers two causes, neither of which fits. The session can choose a reconcile card or the "merge waits for someone who may push main" line. Both are wrong. A reconcile card may be right, but the text does not say so. |
| 4 | Low | factory/standards/split-code-cards.md:50 vs factory/scripts/chain.sh:25-28 | The exit-code list says "the script's header is the reference". The header puts "a closed card with no branch on origin, branches that diverge" under exit 1 for every option. The new text, correctly, says `--check-base` exits 2 with `missing origin/card/<id>` and does not examine divergence. The reference it names says the opposite for that option. | A reviewer who checks the header after reading the standard finds a conflict. They cannot tell whether a deleted branch behind a `--check-base` run is a High finding or a rerun. This needs either a script-header card or a reworded pointer. m4 covers only `lib.sh`. |
| 5 | Low | factory/standards/split-code-cards.md:223 and factory/agents/reviewer-code.md:100 | Both cite "rule 1" for "steps 2-3 wait" and "invent no re-point". That wording lives in rule 2 (lines 83-89). Rule 1 says only to file a bug card and leave the merge item unticked. | A reader opens rule 1 and does not find the instruction. |
| 6 | Low | factory/standards/split-code-cards.md:111-114 (rule 4, re-check exit 1) | The re-check can exit 1 even when the card closed with `--may-merge` exit 2, because a board fault can appear between the two. The text says "the board fault of rule 1: ... make sure the HANDOFF line says `merge waits on bug card <id>`". It never says to file the bug card when none exists, since rule 1 files one only for the closing card's own exit 1. Rule 2's HANDOFF phrase (`re-point and claim pending: ...`) and rule 4's (`merge waits on bug card ...`) are two separate lines. | The line names a "bug card <id>" nobody filed. The closer of the bug card has no instruction to re-run the re-check unless that phrase is on the line. |
| 7 | Low | factory/standards/split-code-cards.md:62 | The `--merged` exit-1 causes omit "no git checkout" (`chain_require_repo`, `chain.sh:150`). They also omit that "main not found" arises only when the root's branch is still on origin. Otherwise `--merged` exits 0 at `chain.sh:157-160`. | A session in a non-git app path gets exit 1 with a cause the list does not name. |
| 8 | Low | factory/standards/split-code-cards.md:98-99 (rule 3) | "`--tip` exits 1, do not merge: the branch was not started from the tip, so rule 6." `--tip` exits 1 also for a failed git checkout, a closed card with no branch on origin, or an unreadable board (the new list, lines 56-58). Only divergence belongs to rule 6. This probably predates m3. | A closer whose `--tip` fails for lack of a checkout files a divergence reconcile card that cannot be filled in. |

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `projects/ebook-generator/board/done/p0f-26-merge-policy-for-split-code-cards.m3-gathered.md` §Review | the findings |
| `factory/standards/split-code-cards.md` | rules 1-6; §The chain and its tip; §The held scope |
| `factory/standards/claim-protocol.md` §Claiming a card, §Exit codes | the claim path |
| `factory/agents/reviewer-code.md` §Chain card | findings 1, 2, 5 |
| `factory/scripts/chain.sh`, `factory/scripts/merge-card.sh` headers | the scripts as built |

## Out of scope

- Script changes (`chain.sh`'s header comment, `lib.sh` `chain_merge_advice`) → `p0f-26-merge-policy-for-split-code-cards.m4-merge-advice-by-cause`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist (Factory document card) on 2026-12-30, 3 items fixed while checking (rule-2 wording on the undone re-point, rule 6's trigger, the table's exit-5 row).

| AC | Evidence | Met? |
|---|---|---|
| AC1 | `reviewer-code.md` §Chain card: the base-check item says a board fault gives exit 1 for both commands, that item governs (no PASS, no finding, bug card made sure of, re-run after it closes); the may-merge item covers exit 2, and exit 1 only after a passed base check. The gate line is restated (`chain.sh <id>` exits 0, or exits 1 on a board fault and the card has a `parent:` or is named as one). `split-code-cards.md` §The base check "A board fault" and rule 1's parenthesis say the same. Read against `chain.sh:50-52` (shared preamble). | yes |
| AC2 | Held-scope item dropped from the reviewer's list (names rule 2 instead). Rule 2 now names who checks: the closer's handoff log (the `chain.sh` output, step 1 only) and the closer of the bug card, before steps 2-3. | yes |
| AC3 | Rule 5 has a table by `merge-card.sh` exit (4 conflict, 5 suite/install, 4 merge commit, 6, 7, 1), each with reconcile card, bug card or none, and who resolves it; checked against the header of `merge-card.sh` and `keep`/`after_merge`. `claim-protocol.md` §Claiming a card first step and the exit-3 row carry the split. `chain_merge_advice` change added to the m4 card as AC5, and `.m5` is now m4's dependency. | yes |
| AC4 | `split-code-cards.md` §The chain and its tip: "This list governs", the header is named as wrong for `--check-base` and as corrected by the m4 card. `chain.sh` not edited. | yes |
| AC5 | Held scope's last paragraph and `reviewer-code.md` now cite rule 2. `grep -n "rule 1)"` finds neither file. | yes |
| AC6 | Rule 4's exit 1 says to file the bug card when none exists; rules 2 and 4 describe one HANDOFF line carrying both phrases, each rule appending to it, and the bug card's closer acts on each and deletes it. | yes |
| AC7 | `--merged` exit-1 list names no git checkout, and that main-not-found arises only while the root's branch is on origin (else exit 0), matching `chain.sh` `merged)`. | yes |
| AC8 | Rule 3 sends only divergence or a failed ancestry check to rule 6; no checkout or fetch, an unreadable board, and a closed card with no branch on origin each say what to do. Rule 6's trigger lists the ancestry check. | yes |
| AC9 | Search `grep -rn "split-code-cards\|reviewer-code\|re-point and claim pending\|merge waits\|cannot finish"` over `factory/` and `HANDOFF.md`: no file quotes the changed text; anchors unchanged, so the links in `definition-of-done.md`, `review-loop.md`, `claim-protocol.md` hold. Files edited: the three modules, this card, and the m4 card (AC5 and its `depends_on`, as AC3 directs). Lengths: split-code-cards.md 268, claim-protocol.md 273, reviewer-code.md 136 lines; INDEX entries match the headings. `tests/any-tool.sh` ok. `standards/INDEX.md` not touched. **Corrected after round 1 (finding 4):** the count drift is real: INDEX.md gives `split-code-cards.md` as ~225 lines and the file now has 268, so the drift goes to `.m6-gathered` (AC4). My earlier "no count drift" was wrong: I did not compare the INDEX count with the new length. | yes |

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: PASS, 2026-12-30. Verdict word for word:

````
VERDICT: PASS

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

Notes:
- Read-only tools only (Read, Grep, Glob). I could not run `tests/any-tool.sh`, the `tests/chain.sh` suite or `cleanup.sh`, and I counted lines with grep. I read chain.sh, merge-card.sh, claim.sh and lib.sh (`chain_*`, `chain_claim_refusal`, `chain_merge_advice`) in full.
- Verified against the scripts: every exit-code and cause statement in the standard's per-option list (:50-68) matches chain.sh and lib.sh; the claim-protocol exit-1 and exit-3 rows match `chain_claim_refusal`; rule 5's table covers every merge-card.sh exit (1, 4 both kinds, 5, 6, 7) with the right message strings. The `--check-base` exit 2 for `missing origin/card/<id>` is correct, and the header-wrong claim is true (chain.sh:25-28).
- Both INDEXes are true, and all anchors resolve (split-code-cards 268 lines, claim-protocol 273, reviewer-code 136). Citers agree: implementer.md, definition-of-done.md, review-loop.md, split.sh and cleanup/SKILL.md. The "rule 1" citations that should say rule 2 are fixed (reviewer-code.md:104-105, split-code-cards.md:264). m4's new `depends_on` is acyclic and AC5 is consistent with the table, apart from finding 8.
- AC1-AC8 are met in substance. Findings 1-3 are about how clearly the delegated choices are worded, not about the choices themselves, and none is Critical or High. Under review-loop.md §Follow-up cards, the Mediums and Lows on this factory document card become new cards in `todo/`.
````

Closure: Passed. Findings 1-9 to `p0f-26-merge-policy-for-split-code-cards.m6-gathered`; no finding is Critical or High.

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-0425fc14: seeded from p0f-26-merge-policy-for-split-code-cards.m3-gathered round 1 (coordinator's instruction). `depends_on` the m3 card so the text it changed has landed; modules overlap other `todo/` cards on `claim-protocol.md`, none in flight, and `claim.sh` serializes them.
- 2026-12-30 s-Prashants-MacBook-Pro-0425fc14: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-0425fc14: done under owner-delegated 2026-12-30: recommended option (board fault: the base check governs; held-scope checker: the closer's log and the bug card's closer; exit 5 split by whose tests fail; the lost-branch case of rule 3 restores from the local branch or files a bug card). Released to review.
- 2026-12-30 s-Prashants-MacBook-Pro-0425fc14: released to review/ (round 1). text gaps closed; see Pre-flight
- 2026-12-30 s-Prashants-MacBook-Pro-0425fc14: round 1 PASS recorded; findings 1-9 to .m6-gathered. AC9 Pre-flight line corrected (finding 4).
- 2026-12-30 s-Prashants-MacBook-Pro-0425fc14: released to done/. round 1 PASS; findings to .m6-gathered
