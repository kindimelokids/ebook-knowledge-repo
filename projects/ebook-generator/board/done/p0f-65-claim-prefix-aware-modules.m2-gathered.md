---
id: p0f-65-claim-prefix-aware-modules.m2-gathered
title: "milestones.md and HANDOFF still say claim.sh compares exact strings"
phase: 0
agent: planner
reviewer: reviewer-plan
status: done
modules: [projects/ebook-generator/plans/milestones.md, projects/ebook-generator/board/HANDOFF.md]
depends_on: [p0f-65-claim-prefix-aware-modules, p5-reorder-milestones-b-to-e, p5-reorder-milestones-b-to-e.f2-f08-07-needs-notifications]
milestone: side
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-ab3cb2d4
claimed_at: 2026-12-30T16:16:59+0530
branch: 
created: 2026-12-29
review_round: 1
review_lines: 1
---

# p0f-65-claim-prefix-aware-modules.m2-gathered — Findings gathered from round 1

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Source: review of `p0f-65-claim-prefix-aware-modules` round 1 (FAIL on High 1, accepted as an exception), Medium 4, verbatim from its `## Review`.
Planner. Reviewer: `reviewer-plan`, Opus, medium effort. Runs after `p0f-65-claim-prefix-aware-modules`, which landed the rule.

## Acceptance criteria

- [x] AC1 — Finding 4 (Medium), verbatim. card Pre-flight; `projects/ebook-generator/plans/milestones.md:17, :256`; `board/HANDOFF.md:52`: The card also delivers a standard (claim-protocol.md), so it is a two-kind card. Under DoD §Which gate applies its pre-flight must name the document checklist as well; it names only the factory-script one. It also does not name the search for files that cite the changed rule. Files that cite it now disagree with it. These files are outside the card's modules, so this is a follow-up card, not a fix here.
  Concrete failure: milestones.md AC2 / §Claim-time check still says `claim.sh` "compares exact strings" and points at a `case " <mods> "` match that no longer exists. A planner reading it would reason from the wrong rule. HANDOFF.md:52 still says "until it lands".
- [x] AC2 — `milestones.md` (index line 17 and §Claim-time check) and HANDOFF (the note that a new card names exact files, never the folder) state the prefix rule as landed: a folder entry holds every path under it, compared on whole path segments, a trailing `/` changes nothing. A search for other files in `projects/` and `factory/` that cite the exact-string rule is recorded in the handoff log.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/plans/milestones.md` | §Claim-time check, index line 17 |
| `projects/ebook-generator/board/HANDOFF.md` | §Milestone order |
| `factory/standards/claim-protocol.md` §Module exclusivity | the rule as landed |

## Out of scope

- Any other file. If the search finds a citing file outside the two modules, name it in the handoff log and file a card.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-plan.md`'s checklist (for `plans/milestones.md`) and `factory/agents/reviewer-spec.md`'s (for `board/HANDOFF.md`, a board record; walked on 2026-12-30 after round 1, which named it; the card edits two documents and no factory standard, script or agent, so `reviewer-code`'s script checklist does not apply and `pre-review.sh` is app-only) on 2026-12-30, 3 items fixed (a stale "in review" for `f02-17` and `.f1`, a stale B 10 in HANDOFF, the old "names exact files" wording). The card's own planning duties are met: collision check on its modules (both files held by this card only; `p0f-55…m2` holds HANDOFF but is behind this card by `claim.sh`), one follow-up card filed with a real `depends_on`.

| AC | Evidence | Met? |
|---|---|---|
| AC1 | The search ran and its result is in the handoff log; this card's pre-flight now names the document checklist and states why the script checklist does not apply. `grep -rnE "exact string\|exact-string\|compares exact\|until it lands\|never the folder" projects factory` (done/ excluded) | yes |
| AC2, milestones | `plans/milestones.md:47-49` §Picking cards: prefix rule as landed (folder holds every path under it, whole path segments, trailing `/` changes nothing, `claim-protocol.md` §Module exclusivity). Index line 17 and §Claim-time check no longer exist (removed by `p5-replan-milestones-a-f`; index now has 14 entries); `grep -n "exact string\|until it lands" plans/milestones.md` returns nothing | yes |
| AC2, HANDOFF | `board/HANDOFF.md` §Next action (the line after "In flight, not A") and §How to start a session "Speed rules" state the same; "until it lands" is gone (`grep -n "until it lands" board/HANDOFF.md` returns nothing). 297 lines | yes |
| AC2, search | Handoff log below; follow-up card `p0f-65-claim-prefix-aware-modules.m3-citing-files` | yes |
| Folded counts | `plans/milestones.md` table and §Decisions Method re-measured from the board with a script over `depends_on` (todo, in-progress, review): 147 open (A 0, B 16, C 45 with `f03-08a`, D 13, E 21, F 2, side 50); chains B 9, C 33, D 38, E 51; own cards on the chain 9, 24, 5, 13. 298 lines | yes |

`release.sh <id> review` refuses without this: `factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-plan`
- Round 1: PASS, 2026-12-30

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | projects/ebook-generator/board/HANDOFF.md:64-65 (also :59-60) | The card's pre-flight says it fixed the stale "in review" for `f02-17` and `.f1`. HANDOFF still says the `p6-f03-01…m1-gathered` chain has "`.f1` in review" and "`p6-f03-08` (C): finish its review round". `.f1` is in `board/in-progress/` (milestones.md now says so). `p6-f03-08` is in `done/`. Line 59-60 still calls `p6-f03-04` "in progress" (it is in `done/`) and `p6-f03-17a` "in progress". These are in the same "Next action" block the diff edited. | A session reads HANDOFF, sees `.f1` "in review", and spends a slot looking for a card to review. It also looks for a `p6-f03-08` review round that closed long ago. HANDOFF and milestones.md contradict each other on `.f1`. |
| 2 | Medium | projects/ebook-generator/plans/milestones.md:66 vs :75 | The §A critical-path table still says step 1 `f03-04-compose-course-book` is "(in progress)". The same card's diff rewrote line 75 to "All five steps are done and merged". `f03-04` is in `done/`. The card re-measured A as 0 open and rewrote this section, so the table row is a contradiction the card left behind. | A reader of §A sees one row "in progress" and a line saying all five steps are done. They cannot tell whether A has an open card. The A row of the counts table says 0. |
| 3 | Low | board/todo/p0f-65-claim-prefix-aware-modules.m3-citing-files.md:8,10 | `depends_on: [...m2-gathered]` is not a real dependency. m3 edits `module-map-choices.md` and `feature-02-order.md`, and m2 holds neither. m3 can be written and tested without m2. No open card holds either file in `modules:`. | A free slot cannot claim m3 until m2 closes, for no technical reason. The delay is small. |
| 4 | Low | board/todo/p0f-65-claim-prefix-aware-modules.m3-citing-files.md:56 (Pre-flight) | The card edits an architecture document (A22) and a plan document (`feature-02-order.md`). `reviewer-architecture` is correct for the larger part. Under DoD §Which gate applies, the pre-flight must name every checklist walked, and it names only `reviewer-architecture`. | The author ticks one checklist, and the plan checklist (module exclusivity, field completeness) is never walked on the plan file. |
| 5 | Low | board/review/p0f-65-claim-prefix-aware-modules.m2-gathered.md (Pre-flight) | The card edits HANDOFF.md (a board record, so the Factory document gate and `reviewer-spec`) and milestones.md (a plan). The pre-flight line names only `reviewer-plan`. The text "the document checklist" does not name a file. | The two-kind rule asks for every checklist walked, by file. The record cannot show that the spec checklist was walked on HANDOFF. |

Notes:
- Scope: the card's ACs against commit 47d5878d (HANDOFF.md hunks at lines 1, 49-64 and 290; milestones.md hunks), the m3 card, and claim-protocol.md §Module exclusivity. The diff is grade-able and all of it is in scope.
- AC1 (the Medium 4 finding as gathered): the card's pre-flight now names the checklist walked and records the search for citing files. The search result is in the handoff log, and m3 was filed for the two live citing files.
- AC2: milestones.md §Picking cards (:47-48) and HANDOFF §Next action (:64-65) and §Speed rules (:293) state the prefix rule as landed. Both say that a folder entry holds every path under it, that the comparison is on whole path segments, and that a trailing `/` changes nothing. `grep "until it lands|exact string|compares exact|never the folder"` over both files finds nothing. milestones.md no longer has index line 17 or a Claim-time check section, which the card explains.
- Counts, re-derived myself with a script over every card in todo, in-progress and review (147: 120, 18 and 9). I took open cards by `milestone:` and chain depth by `depends_on` with done cards excluded. The result matches the card's table exactly. Open: A 0, B 16, C 45, D 13, E 21, F 2, side 50, total 147. Chains: B 9, C 33, D 38, E 51, F 1. Own cards on the chain: B 9, C 24, D 5, E 13, F 1. There are no missing dependency targets. The counts were taken at HEAD f6563666, after other sessions' commits. They still match, so they did not drift.
- Line counts: HANDOFF.md is 297 lines and milestones.md is 298, both at most 300. HANDOFF has 103 table rows before and after. The diff touches no row of §Decisions, so no decision row was dropped.
- m3 card: it has the required fields (id, agent architect, reviewer-architecture, two named files, depends_on, milestone side) and 2 acceptance criteria, which are testable. It has exact `Files to load` with no directories, an Out of scope list, and a handoff log. The line citations check out: A22 at module-map-choices.md:55-58 and feature-02-order.md:83 both contain the old wording. No open card holds either file in `modules:`. Findings 3 and 4 are its only defects.
- Not verified: `p0f-55…m2` and `p5-a22` also hold milestones.md or HANDOFF.md. I did not re-run `claim.sh` exclusivity.
````

- Fix: none required (no Critical or High). Coordinator exception to rule 6, owner-delegated 2026-12-30: recommended option: all five Medium and Low findings folded now, because stale status words in HANDOFF and milestones.md mislead every session that reads them. M1: HANDOFF §Next action status words re-checked against the board folders (`.f1` in progress, `p6-f03-08`, `p6-f03-04`, `p6-f03-17a` done; ADR 0011 accepted, ADR 0013 pending). M2: `milestones.md` §A row 1 `f03-04` is done. L3: m3's `depends_on` emptied. L4: m3's Pre-flight names `reviewer-architecture` and the `reviewer-plan` checklist. L5: this card's Pre-flight names `reviewer-plan.md` and `reviewer-spec.md`.
- Round 2: not needed

## Closure

Closure: passed (round 1, `VERDICT: PASS`). Findings 1-5 (Medium 1-2, Low 3-5) folded in this card and in `p0f-65-claim-prefix-aware-modules.m3-citing-files`; no app repo, so no merge.

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: gathered from round 1 of `p0f-65-claim-prefix-aware-modules`: Medium 4.
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-replan-milestones-a-f`): `milestone: side`. `plans/milestones.md` was rewritten for A-F and no longer has §Claim-time check; it states the prefix rule as landed (§Picking cards), and HANDOFF §Next action no longer says "until it lands". AC2's search of other files that cite the exact-string rule remains.
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-replan-milestones-a-f` round 1): `depends_on` adds `p5-reorder-milestones-b-to-e`, which also holds `plans/milestones.md`; the side card follows B's first card there.
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73 (coordinator): depends on `p5-reorder-milestones-b-to-e.f2-f08-07-needs-notifications` (which follows `.f1`): both fix cards edit `plans/milestones.md` and `plans/known-issues-plans.md`, which this card holds too.
- 2026-12-30 s-Prashants-MacBook-Pro-ab3cb2d4: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-ab3cb2d4 (planner): AC2 done. `plans/milestones.md` §Picking cards and HANDOFF §Next action and §Speed rules state the prefix rule as landed. Folded the stale counts, re-measured from the board (`depends_on` only; todo, in-progress, review; script run today): B 17 -> 16 open with chain 9 (own 9); C 45 open, which includes the new `p6-f03-08a` (added to C's "Beside" list), chain 33, own 24; D 14 -> 13; E 22 -> 21; side 53 -> 50; A 1 -> 0 (`f02-17` merged, app master `c969741`); total 154 -> 147; the §Method snapshot rewritten with these. Also corrected "in review" for `f02-17` and `.f1` (now merged, in progress) in §Milestones, §A and §In-flight, and B's chain 10 -> 9 and the done `.f1`/`.f2` fix cards in HANDOFF §Next action. Not touched, still stale: §Side track's "18 `p0f-` cards" and "22 `.mN-gathered`" (now 17 and 33 of the 50 side cards), and the §Known-issues accounting.
- 2026-12-30 s-Prashants-MacBook-Pro-ab3cb2d4 (planner): search of `projects/` and `factory/` (done/ excluded) for the exact-string rule: `grep -rnE "exact string|exact-string|compares exact|case \" ?<mods>|until it lands|never the folder|exact match|as exact|entries as"`. Citing files: outside the card's modules and still describing the old rule as current: `architecture/module-map-choices.md:57-58` (A22) and `plans/feature-02-order.md:83` -> filed `p0f-65-claim-prefix-aware-modules.m3-citing-files` (side; no other card holds either file). Left alone with a reason: `adr/0011-app-route-split.md:56, :125` (accepted ADR, dated wording "until then", "compared"), `plans/phase-5-gate.md:153` (gate packet's record of a run before `p0f-65`), `architecture/known-issues-architecture-part2.md:279` (a finding quoted), `board/todo/*` handoff-log lines of `p5-speedup-milestones` (history). Correct already: `architecture/module-map.md:76`, `factory/standards/claim-protocol.md` §Module exclusivity, `adr/0013` E4. `factory/` has no citing file.
- 2026-12-30 s-Prashants-MacBook-Pro-ab3cb2d4: owner-delegated 2026-12-30: recommended option: the follow-up is a card, not a known-issues entry, because the card's Out of scope says "file a card" and the two files are not product-document findings of a review; and the other cited files are left, not edited (an accepted ADR is superseded, never edited).
- 2026-12-30 s-Prashants-MacBook-Pro-ab3cb2d4: released to review/ (round 1). 
- 2026-12-30 s-Prashants-MacBook-Pro-ab3cb2d4: round 1 PASS (coordinator). Findings 1-5 folded as a recorded coordinator exception to rule 6 (owner-delegated 2026-12-30: recommended option), see Review. Closure: passed (round 1, `VERDICT: PASS`). No app repo, so no merge. Nothing left open.
- 2026-12-30 s-Prashants-MacBook-Pro-ab3cb2d4: released to done/. round 1 PASS; findings folded
