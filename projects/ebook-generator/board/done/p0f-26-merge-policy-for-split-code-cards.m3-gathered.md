---
id: p0f-26-merge-policy-for-split-code-cards.m3-gathered
title: "Split code cards, text gaps after the m2 review: the fallback card, exit-1 procedures, exit lists, the claim path"
phase: 0
agent: spec-writer
status: done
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
review_round: 1
review_lines: 1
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

- [x] AC1 — Finding 1: rule 5's "cannot finish the merge" fallback, `claim-protocol.md`'s copies of it, and the exit-3 row name a card to file that rule 6 does not define (rule 6 covers diverged heads only). State what the session does when the chain does not diverge and the blocker is push rights or a conflict with main: which card, its `parent:`, its job, and who resolves it; or say plainly that the chain stays held until someone with the right merges it, and where that is recorded. If the text change needs `claim.sh`/`lib.sh` advice to change, file a script card.
- [x] AC2 — Finding 2: rule 1's exit-1 procedure for `--may-merge` and held-scope steps 2-3 agree: when `chain.sh <root>` also exits 1 (a broken `parent:`, looping links), the closer is told what to do about re-pointing dependents and claiming next, in `split-code-cards.md` and `reviewer-code.md`.
- [x] AC3 — Finding 3: the exit-code list in `split-code-cards.md` gives `--tip` and `--check-base` their own exit-1 causes, as `chain.sh` has them (`--check-base`: a closed card with no branch is exit 2, `missing origin/card/<id>`, a High; divergence is not examined by it), so a reviewer knows whether to write a finding or ask for a rerun.
- [x] AC4 — Finding 5: `claim-protocol.md`'s first step and `split-code-cards.md` rule 5 give the same trigger, including `chain.sh --merged <root>` exit 2.
- [x] AC5 — Finding 6: `claim-protocol.md`'s "performs, in this order" list has the chain-refusal step, and exit-1 row 1 lists an unreadable chain (a broken `parent:`) as a cause, so a session does not retry it as transient.
- [x] AC6 — Finding 7: rule 4's re-check says what a closer does when `--may-merge` exits 2 or 1 after the release, not only on exit 0.
- [x] AC7 — The Pre-flight names the search for files that cite the changed text; edits outside this card's modules are none (`standards/INDEX.md` counts are in them).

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

- [x] Checked against `factory/agents/reviewer-spec.md`'s factory-document checklist on 2026-12-30, 0 items left to fix (read the changed files; searched the citing files; each rule has the script or role that checks it).

| AC | Evidence | Met? |
|---|---|---|
| AC1 | `split-code-cards.md` rule 5 (cannot-finish split by cause, marked owner-delegated 2026-12-30) and rule 6 (now also a conflict with main: `parent:` the tip, author merges main in, in its own worktree); `claim-protocol.md` first step and exit-3 row. A conflict gets a reconcile card; no push right gets no card (a card cannot grant it), HANDOFF chain line carries `merge waits for someone who may push main`. `lib.sh` `chain_merge_advice` (line 1026) still says "file a reconcile card" for both causes, so a script card was seeded: `p0f-26-merge-policy-for-split-code-cards.m4-merge-advice-by-cause` in `todo/` (not changed here) | yes |
| AC2 | `split-code-cards.md` rule 1 step 2 (when `chain.sh <id>` also exits 1: HANDOFF line only, `re-point and claim pending`, no guessed re-point, the bug card's closer does steps 2-3; `claim.sh` exits 1 for every card with a module or dependency meanwhile, from `chain_claim_refusal` reading `chain_roots`) and held-scope closing line; `reviewer-code.md` chain-card May merge item | yes |
| AC3 | `split-code-cards.md` exit-code list, per option, against `chain.sh` lines 78-83 (`--tip`), 117-131 (`--check-base`: `missing` -> exit 2, no divergence test, exit 1 only no repo / no main), 150-163 (`--merged`); `reviewer-code.md` base-check item | yes |
| AC4 | `claim-protocol.md` first step and exit-3 row now require `chain.sh --merged <root>` exit 2, as rule 5 does (rule 5 also says what exit 0 and 1 mean) | yes |
| AC5 | `claim-protocol.md` list step 5 (chain refusal, after the module check, before the HEAD record; later steps renumbered to 10, the "step 5" reference in Losing the race now says 6); exit-1 row lists an unreadable chain and how to clear it | yes |
| AC6 | `split-code-cards.md` rule 4: re-check exit 2 leaves the merge to the open card's closer; exit 1 is the rule-1 board fault: merge nothing, HANDOFF line `merge waits on bug card <id>`, the bug card's closer re-runs the re-check | yes |
| AC7 | Search: `grep -rn 'reconcile card\|cannot finish\|re-point\|may-merge\|chain.sh' factory projects/ebook-generator/board/HANDOFF.md` outside the board columns: citing files `factory/standards/review-loop.md`, `definition-of-done.md`, `agents/implementer.md`, `INDEX.md` cite the chain commands only, not the changed text; `factory/scripts/lib.sh` and `scripts/tests/chain.sh` hold the old advice (script card above); HANDOFF.md lines 237-238 are dated decisions, left. Edits: `split-code-cards.md`, `claim-protocol.md`, `reviewer-code.md`, `standards/INDEX.md` (split-code-cards count ~200 -> ~225; `cleanup.sh` reports no INDEX drift) only | yes |

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: PASS, 2026-12-30. Verdict word for word:

````
VERDICT: PASS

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

Notes:
- Scope: all seven ACs. AC1 (the split by cause is owner-delegated) and AC3-AC7 are met as written. AC2 is met in `split-code-cards.md`, but its `reviewer-code.md` half has findings 1, 2 and 5.
- Script claims I checked against `chain.sh`, `claim.sh` and `lib.sh`:
  - `--tip` and `--check-base` exit-1 and exit-2 causes. `--check-base` exits 2 with `missing origin/card/<id>`, never examines divergence, and exits 1 for main-not-found only when the root's branch is on origin.
  - Claim-protocol steps 1-10, in the order `claim.sh` runs them.
  - Exit 1 for any card that declares a module or a dependency, because `chain_roots` reads every `parent:` link.
  - Exit 3 for a chain that has not merged, and for a chain card while another card of its chain is in flight.
- Citing files: `claim-protocol.md`, `review-loop.md`, `definition-of-done.md`, `implementer.md`, `factory/INDEX.md` and `standards/INDEX.md` agree with the changed text, apart from findings 1-8. The renumbered "step 6" cross-reference in Losing the race is correct.
- Length and INDEX: `split-code-cards.md` is 226 lines (INDEX says ~225), `claim-protocol.md` 273 (~270), `reviewer-code.md` 131. All are within 300, and each INDEX lists the real headings in order.
- m4 card: it carries the `lib.sh:1026` `chain_merge_advice` change. The text it quotes matches the file. Its test targets, `tests/chain.sh:245` and `:252` ("reconcile card") and `:251` and `:253`, exist and cover both the module refusal and the dependency refusal. Until m4 lands, `claim.sh` still tells a no-push-right session to file a reconcile card, which contradicts rule 5. That is known and carded, so it is not a finding. I did not run any test script, only read them.
````

Closure: Passed. Findings 1-3 and 5-8 to `p0f-26-merge-policy-for-split-code-cards.m5-gathered`; the header half of finding 4 (`chain.sh`'s header comment) to `p0f-26-merge-policy-for-split-code-cards.m4-merge-advice-by-cause`, its standards half to `.m5-gathered`.

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-0425fc14: seeded from p0f-26-merge-policy-for-split-code-cards.m2-gathered round 1 (coordinator's instruction).
  Modules overlap `p0f-46…m2-gathered` (`claim-protocol.md`, `standards/INDEX.md`), `p0f-56…m1-gathered` and
  `p0f-61…m1-gathered` (`claim-protocol.md`), all in `todo/` and none in flight, so `depends_on` is empty; `claim.sh` serializes them at claim time.
- 2026-12-30 s-Prashants-MacBook-Pro-0425fc14: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-0425fc14: done AC1-AC7 in the four modules; seeded `p0f-26-merge-policy-for-split-code-cards.m4-merge-advice-by-cause` (script card) for `chain_merge_advice`. Decisions marked owner-delegated 2026-12-30: recommended option (rule 5: conflict -> reconcile card; no push right -> no card, chain held, HANDOFF line). Next: reviewer-spec round 1.
- 2026-12-30 s-Prashants-MacBook-Pro-0425fc14: released to review/ (round 1). 
- 2026-12-30 s-Prashants-MacBook-Pro-0425fc14: released to done/. round 1 PASS; findings to .m5-gathered and .m4
