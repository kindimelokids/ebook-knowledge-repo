---
id: p0f-26-merge-policy-for-split-code-cards.m2-gathered
title: "Split code cards, text gaps after the m1 review: stale split.sh text, merge-first fallback, one card at a time on the claim path, snippet, exit 1, citing search"
phase: 0
agent: spec-writer
status: done
modules: [factory/standards/review-loop.md, factory/standards/split-code-cards.md, factory/standards/claim-protocol.md, factory/agents/reviewer-code.md, factory/standards/INDEX.md]
depends_on: [p0f-62-chain-guard-script-gaps, p0f-46-quoted-markers-and-kept-copies]
milestone: side
repo: knowledge-repo
severity: Medium
source: review of p0f-26-merge-policy-for-split-code-cards.m1-gathered round 1, 2026-12-29 (findings 1-7 and that card's AC20)
claimed_by: s-Prashants-MacBook-Pro-0425fc14
claimed_at: 2026-12-30T15:17:29+0530
branch: 
created: 2026-12-29
review_round: 1
review_lines: 1
---

# p0f-26-merge-policy-for-split-code-cards.m2-gathered — Split code cards: text gaps after the m1 review

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered: the text findings of `p0f-26-merge-policy-for-split-code-cards.m1-gathered` round 1, and its AC20, which was outside its modules. It
depends on `p0f-62-chain-guard-script-gaps` so the text describes the scripts as built, and on
`p0f-46` because both hold `claim-protocol.md`. A factory document card, like `.m1`.

## Acceptance criteria

- [ ] AC1 — `.m1` AC20: `review-loop.md` §Depth guard no longer says `split.sh` writes "It gates
      nothing" (it does not since `p0f-61`).
- [ ] AC2 — Finding 1 (text part): `claim-protocol.md`'s first step and `split-code-cards.md` rule 5
      say what a session does when it cannot finish the merge, matching `claim.sh`'s refusal as built
      by `p0f-62` AC1.
- [ ] AC3 — Finding 2 (text part): the "one chain card at a time" rule is reached before a claim (a
      line on the claim path in `claim-protocol.md`), says what to do when it is found already broken,
      no longer claims module exclusivity covers narrowed modules, and describes `claim.sh` as built
      by `p0f-62` AC2 (the hand check retires if the script covers it).
- [ ] AC4 — Finding 3: checked when this card is claimed: `p0f-62` and this card exist, so the
      findings have owners. Record it in the Pre-flight; nothing else to do.
- [ ] AC5 — Finding 4: checked: HANDOFF §Decisions has the 2026-12-29 row for "one chain card at a
      time" and the superseded hand skip rule (added when this card was seeded). Record it.
- [ ] AC6 — Finding 5: the `--tip` snippet in `split-code-cards.md` §Starting stops on a fetch warning
      too, not only on a non-zero exit (or `chain.sh` exits non-zero on one, if `p0f-62` made it so).
- [ ] AC7 — Finding 6: `reviewer-code.md`'s chain-card item and `split-code-cards.md` rule 1 agree on
      what a card does when `--may-merge` exits 1 (a stated closing procedure).
- [ ] AC8 — Finding 7: this card's Pre-flight names the search for files that cite the changed text,
      and edits outside its modules are none (`standards/INDEX.md` counts are in its modules).
- [ ] AC9 — Rule 4/5 text must not rely on `chain.sh --merged` alone (p0f-62 round 1 finding 4): check `chain.sh <root>` shows no open card first.
- [ ] AC10 — Last chain card and `--tip` (coordinator, 2026-12-29): `chain.sh --tip` run by the last chain card before its own release (DoD §Closing order merges before release) prints the previous closed card's branch, not the last card's own. Seen on the first real chain merge (p6-f02-01, 2026-12-29): `--tip` gave `origin/card/p6-f02-01-order-form`, and merging it would have left the fix off main. The closer merged its own branch instead (a superset). The standard must say the last card merges its own branch, after checking it contains `--tip`; or `--tip` must count the asking card. Coordinate with `p0f-61…m1-gathered` if a script change is chosen. `factory/scripts/chain.sh` is held by the open card `p0f-61-claim-respects-open-chains.m1-gathered`, so it is not added to this card's modules: if a script change is chosen, it belongs to that card (AC12 there carries the same text).

Findings 1-7, verbatim (review of p0f-26-merge-policy-for-split-code-cards.m1-gathered round 1):

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | factory/standards/claim-protocol.md:26; factory/standards/split-code-cards.md:88-92, :157-159 | The old skip rule used to cover one case: every chain card closed, chain not merged. In that case `claim.sh` frees the chain's modules (lib.sh:794-795 needs an open card). The new first step, "merge it before claiming", now covers it. It says nothing about a session that cannot finish the merge: no push rights to main, or a merge into a main that has moved and that it should not resolve without review. The old text would have had that session skip. Script change 1 closes this, and it has no card yet. With the step followed, the coverage matches the old rule, because both depend on the HANDOFF line, so I did not grade it High. | Chain `c1` on `languages` is all closed and unmerged after a closer died during rule 4. Session S reads the first step and tries rule 5, but the merge into main conflicts or is refused. The text does not say what to do next, so S goes on and claims a `languages` card. `claim.sh` allows it, and the card builds from main without c1's scope. |
| 2 | Medium | factory/standards/split-code-cards.md:124-128; factory/standards/claim-protocol.md:24-43; card :170-171 | AC2's "one chain card at a time" rule has two problems. (a) Nothing reaches it before a claim. It sits in §Starting a chain card, which implementer.md step 1 opens only after `claim.sh` has run. claim-protocol and AGENTS never mention it. The text also does not say what a session should do when it finds the rule already broken. (b) It says module exclusivity "already stops this when the cards hold modules". That is false for narrowed, disjoint modules (f2 round 2 finding 1 says "empty or narrowed"). Script change 2 covers only `modules: []`. | `c1` has modules [a,b]. `c1.f1-a` is narrowed to [a] and `c1.f2-b` to [b]. Two sessions claim one each: `module_holder` finds no overlap, and the chain exempts its own cards. Both branch from `origin/card/c1` and diverge. The second closer's `--tip` exits 1, and rule 6 costs a reconcile card and its loop. Script change 2, built as listed, would not prevent this. |
| 3 | Medium | card :109, :166-175; factory/standards/review-loop.md:257-260 | AC20 and script changes 1-3 are written up only as Out of scope prose. No card exists in `todo/` (I searched todo/ for "gates nothing", "keep holding", "--merged": none). Their findings are on factory standards and scripts, so review-loop §Follow-up cards needs one card per finding. Today nothing in the card makes the closer file them before `done/`. | The card closes as it stands. Line 216 of review-loop.md keeps the stale "It gates nothing" text. The hand checks for findings 1 and 2 stay in force for good, because no card owns the scripts that would retire them. |
| 4 | Medium | split-code-cards.md:124 (owner-delegated 2026-12-29); board/HANDOFF.md:213-215 | The new owner-delegated choice ("one chain card at a time") is recorded only in the standard and on the card. Its three sibling chain decisions of the same date sit in HANDOFF §Decisions, with the options weighed. So does row 215's "every session skips a card touching an open chain". The card's retirement of that skip, and the merge-first step that replaces it, are not recorded there. The DoD document gate says a superseded decision is named, with its date and source. | The owner's bulk review at the next gate reads HANDOFF §Decisions and phase-5-gate items 29-31. It never sees the new rule or the change to row 215, so a delegated choice goes unreviewed. |
| 5 | Low | split-code-cards.md:115-122 | The `&&` chain stops on a non-zero `--tip`. A fetch warning, though, comes with exit 0, and the snippet carries on. "A fetch warning is a failure too" is prose after the block, which is the pattern f1 finding 2 objected to. | This is f1 finding 3's stale-ref case. The snippet creates the worktree from an old tip. The base check catches it only if the reviewer's fetch works. |
| 6 | Low | factory/agents/reviewer-code.md:94-96 vs split-code-cards.md:68-73 | reviewer-code says any non-zero `--may-merge` sends the card to rule 1. Rule 1 is defined only for exit 2, and so are its steps: the HANDOFF line and re-pointing dependents. Exit 1, for example a broken `parent:` link, has no stated closing procedure. | An author gets exit 1, reads rule 1, finds that it applies to exit 2 only, and has no instruction to follow. |
| 7 | Low | card :179-183, :224-226 | The pre-flight names no search for the files that cite the changed text (DoD document gate, item 2). It also edited `factory/standards/INDEX.md`, which is outside the card's modules, while it left AC20 undone for that same reason. My own search found every citing file in agreement: review-loop:216, cleanup SKILL:23, severity-rubric:22, factory/INDEX:81,84, phase-5-gate:118-119, p0f-61…m1:94. All anchors resolve. | No failure scenario identified. The gate record is incomplete, and module discipline was applied two different ways. |

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `projects/ebook-generator/board/done/p0f-26-merge-policy-for-split-code-cards.m1-gathered.md` §Review | the findings |
| `factory/standards/split-code-cards.md` | the rule |
| `factory/standards/claim-protocol.md` §Claiming a card, §Exit codes | the claim path |
| `factory/standards/review-loop.md` §Depth guard | AC1 |
| `factory/agents/reviewer-code.md` §Checklist, Chain card | AC7 |
| `factory/scripts/claim.sh`, `factory/scripts/chain.sh` headers | the scripts as built |

## Out of scope

- The script changes themselves → `p0f-62-chain-guard-script-gaps`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-30, 0 items open. Author: a Sonnet 5.5 session
  taking the spec-writer role with a shell (spec-writer has none); no `AskUserQuestion` was needed.

| AC | Evidence | Met? |
|---|---|---|
| AC1 | `review-loop.md` §Depth guard: "It gates nothing" is gone; it says the `risk-` card `split.sh` writes gates the chain (split.sh:147 says so). | yes |
| AC2 | `claim-protocol.md` first step: a session that cannot finish the merge leaves the chain held, files a reconcile card (rule 6) and picks a card off the chain's modules; exit-3 row says the same. `split-code-cards.md` rule 5 has "If the session cannot finish the merge". Both match `chain_merge_advice` in `lib.sh:1025` (built by `p0f-62` AC1). | yes |
| AC3 | `claim-protocol.md` §Claiming a card: new "One chain card at a time" paragraph before the claim, including what to do when found broken (claim no third, record in Known gaps, rule 6). `split-code-cards.md` §Starting: no longer says module exclusivity covers it; describes `claim.sh`'s exit 3 naming the card in flight, whatever the modules (`p0f-62` AC2); the hand check is retired. The §The held scope "One gap is left" paragraph is replaced (stale since `p0f-62` AC1). | yes |
| AC4 | Checked at claim, 2026-12-30: `p0f-62-chain-guard-script-gaps` is in `done/` and this card is in `in-progress/`, so findings 1-2 and AC20 have owners. | yes |
| AC5 | Checked: HANDOFF §Decisions has the 2026-12-29 row "One split-code chain card at a time; the hand skip rule is superseded" (it names the superseded row above it, "every session skips a card touching an open chain"). | yes |
| AC6 | `split-code-cards.md` §Starting: the snippet begins `git -C <app> fetch -q origin &&`, so a failed fetch stops it; `chain.sh --tip` itself only warns (`lib.sh` `chain_fetch`), so the fetch is made first. No script change. | yes |
| AC7 | Rule 1 now covers `--may-merge` exit 2 and exit 1 (close unmerged, merge item unticked with the message, a bug card for the cause, rule 4's re-check after the release). `reviewer-code.md` chain-card item names exit 2 or 1 and rule 1. | yes |
| AC8 | Search for files citing the changed text: `grep -rn -i "split-code-cards\|split-code chain\|chain\.sh" --include=*.md --include=*.sh` over `factory`, `AGENTS.md`, `README.md`, `plans/` and `INDEX.md` (hits: factory/INDEX.md:81,84, implementer.md:39,53, cleanup SKILL:23,51, severity-rubric, definition-of-done:36-37, phase-5-gate items 29-31, AGENTS.md); and `grep -rn "gates nothing\|hand skip\|checked by hand\|skips a card\|One gap is left"`. Each agrees with the new text; none needs a change (phase-5-gate items are historical, "last to pass merges the chain alone" still holds). Edited files: review-loop.md, split-code-cards.md, claim-protocol.md, reviewer-code.md, standards/INDEX.md (line counts only): all in `modules:`. `cleanup.sh` reports no INDEX drift. | yes |
| AC9 | Rule 4 asks `--may-merge` exit 0 first, then `chain.sh --merged`; rule 5 requires `chain.sh <root>` to list no open card before `--merged` exit 2, and says never `--merged` alone. | yes |
| AC10 | Coordinator decision, recorded as "owner-delegated 2026-12-30: recommended option" in rule 3: the last chain card merges its own branch `card/<id>`, after `git merge-base --is-ancestor "$(chain.sh --tip <id>)" card/<id>` succeeds. `chain.sh` untouched (`p0f-61…m1-gathered` holds it). A HANDOFF §Decisions row for this choice is owed (HANDOFF is outside this card's modules): see the handoff log. | yes |

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: PASS, 2026-12-30. Verdict word for word:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | factory/standards/split-code-cards.md:109-117 (rule 5 "cannot finish the merge" -> "reconcile card (rule 6)"); factory/standards/claim-protocol.md:27, :59; factory/scripts/lib.sh:1026 | Rule 6 defines the reconcile card only for diverged heads: `parent:` is "the first head `--tip` names", and the card merges the other heads in. The cannot-finish-merge fallback of rule 5, and the claim-protocol text that copies it, send a session there. That case has no diverged heads: `--tip` exits 0 with one branch, and the blocker is push rights or a conflict with main. So the card to file is unspecified, and its job is unspecified too. Its "who resolves the conflict" question is never answered. The text agrees with the script's `chain_merge_advice`, but it is not unambiguous or testable. | A session cannot push main. It leaves the chain held and files a "reconcile card" as told. It cannot fill the card in: no "first head", no heads to merge, and a card cannot grant push rights. Cards of the chain's modules stay HELD with no card that ends the hold. |
| 2 | Medium | factory/standards/split-code-cards.md:70-77 (rule 1, exit 1) vs :187-197 (held scope steps 2-3); factory/agents/reviewer-code.md:94-97 | AC7's "stated closing procedure" for `--may-merge` exit 1 names only: push unmerged, leave the merge item unticked with the message, file a bug card, re-check in rule 4. Rule 1 step 2 then says to do the held-scope steps before release. Steps 2-3 (re-point dependents, claim an open card) need the open cards "from `chain.sh <root>`". An exit 1 caused by a `parent:` naming a card on no column, or by looping links, comes from `chain_load`. `chain.sh <root>` is the same loader and fails the same way, so it cannot list the open cards. | Closer gets exit 1 from a broken `parent:`. Rule 1 sends it to the held-scope steps. `chain.sh <root>` also exits 1, so it can name no open card to re-point dependents to. The closer either stalls or invents a re-point. Dependents of the closed card then pass `claim.sh`'s depends_on check on `done/` and are only caught if `claim.sh` reads the chain. |
| 3 | Medium | factory/standards/split-code-cards.md:54-57 vs :168-171; factory/scripts/chain.sh:120-124 | The exit-1 list says `--tip` and `--check-base` both exit 1 on "a closed card with no branch on origin" and "closed branches that diverge". For `--check-base` the script does neither. A closed card with no branch is a `missing origin/card/<id>` line and exit 2, which §The base check calls a High finding. Divergence is never examined, so it shows as exit 2 only if a closed card's commits are missing from HEAD. The same section says both things. | A closed card's branch was deleted from origin. `--check-base` exits 2 with `missing origin/card/x`. The exit-codes list says exit 1: "has not run, no PASS, not a finding". The reviewer cannot tell whether to write a High finding or to ask for a rerun. |
| 4 | Medium | factory/standards/split-code-cards.md:81-82 ("owner-delegated 2026-12-30: recommended option"); projects/ebook-generator/board/HANDOFF.md §Decisions (rows 235-238, none for it) | Not grading the choice itself. The owner-delegated 2026-12-30 AC10 rule (the last card merges its own branch after the `--tip` ancestor check) is recorded only in the standard and the card. The card's handoff log calls the HANDOFF §Decisions row "owed", but that file is outside its modules and no card in `todo/` owns it. Sibling delegated choices of 2026-12-29 each have a row (236 is the one this refines). The m1 round 1 finding 4 raised the same gap. | The owner's bulk review reads HANDOFF §Decisions and never sees this change to row 236's "last to pass merges alone". A delegated choice goes unreviewed, and nothing on the board will add the row. |
| 5 | Low | factory/standards/claim-protocol.md:27 vs factory/standards/split-code-cards.md:102-105 | The first step says merge when HANDOFF lists the chain and `chain.sh <root>` shows no open card. Rule 5 also requires `chain.sh --merged <root>` exit 2, and says never to skip it. The claim-protocol step omits that test. | The HANDOFF chain line is stale after a merge. A session following only claim-protocol "merges" an already-merged chain. This is harmless ("Already up to date"), but the two texts disagree on the trigger. |
| 6 | Low | factory/standards/claim-protocol.md:31-44, :57 | The "performs, in this order" list has no chain-refusal step (the check `claim.sh` runs after the module check and before the HEAD record). Exit-1 row 1 does not list an unreadable chain: `claim.sh` line 56 `*) exit 1`, from `chain_claim_refusal` returning 2. The new paragraph on :29 and the exit-3 row do cover the refusal itself. | A session sees exit 1 caused by a broken `parent:` link, finds no matching cause in row 1, and may retry as if it were transient. |
| 7 | Low | factory/standards/split-code-cards.md:89-101 (rule 4) | The re-check says what to do on `--may-merge` exit 0 but not on exit 2 or 1. Rule 1 sends an exit-1 closer to the re-check "after the release". | A closer whose re-check exits 1 (the same board fault) has no instruction, so the chain may never get a merger. Rule 5 catches it later only if a session reads HANDOFF or hits a HELD refusal. |

Notes:
- Read as they stand: all five changed files, the card, `chain.sh` (whole), `claim.sh` header and flow, `lib.sh` `chain_claim_refusal` and `chain_merge_advice`, `split.sh:147`, and the citers (implementer.md:38-57, factory/INDEX.md:81-84, definition-of-done.md, severity-rubric.md:21-22, review-loop.md).
- AC1-AC10 are met as written: "gates nothing" is gone (review-loop.md:218, matches `split.sh:147`); rules 4-5 gate `--merged` behind `--may-merge` exit 0 or `chain.sh <root>`; the claim path names "one chain card at a time" (claim-protocol.md:29), consistent with `claim.sh`'s `held` for in-progress/review cards of one chain; the snippet starts with `fetch &&`; reviewer-code and rule 1 agree on exit 2 or 1; Pre-flight names the search. No citing file still carries the hand skip rule.
- Line counts (`^` count): claim-protocol 271, definition-of-done 300, review-loop 300, severity-rubric 66, task-sizing 70, index-first 60, design-principles 83, split-code-cards 200. Every INDEX.md figure is true within its stated "within 10%". All files are at most 300 lines; review-loop.md has no room left. Each opens with an INDEX; the anchors I checked resolve.
- Not verified: I ran no scripts or tests (read-only, no shell). The card's "cleanup.sh reports no INDEX drift" is taken from the counts above, not from a run. AC10's text-only choice is not graded, per the brief.
````

Closure: Passed. Findings 1-3 and 5-7 to `p0f-26-merge-policy-for-split-code-cards.m3-gathered`; finding 4 (the HANDOFF §Decisions row) is added by the coordinator.

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: seeded from p0f-26-merge-policy-for-split-code-cards.m1-gathered round 1 (coordinator's instruction).
  Modules overlap `p0f-50`, `p0f-54…m1`, `p0f-55…m1` (`review-loop.md`) and `p0f-56…m1`,
  `p0f-61…m1` (`claim-protocol.md`); `claim.sh` serializes them at claim time.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: AC10 appended (coordinator's instruction; first real chain merge, p6-f02-01). `chain.sh` stays out of the modules: `p0f-61…m1-gathered` holds it.
- 2026-12-30 s-Prashants-MacBook-Pro-0425fc14: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-0425fc14: done: AC1-AC10 in the four documents and standards/INDEX.md counts; pre-flight filled. Next: reviewer-spec. AC10 recorded as owner-delegated 2026-12-30, recommended option (weighed: the script counting the asking card, which belongs to `p0f-61…m1-gathered`; the text fix taken). Owed outside this card's modules: a HANDOFF §Decisions row for AC10 ("the last chain card merges its own branch after checking it holds `--tip`"; source `p0f-26…m2-gathered` AC10).
- 2026-12-30 s-Prashants-MacBook-Pro-0425fc14: released to review/ (round 1). 
- 2026-12-30 s-Prashants-MacBook-Pro-0425fc14: released to done/. round 1 PASS; mediums+lows to .m3-gathered
