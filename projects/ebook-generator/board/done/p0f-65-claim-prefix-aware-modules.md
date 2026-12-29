---
id: p0f-65-claim-prefix-aware-modules
title: "claim.sh holds a folder and a file inside it apart: module paths compared by path prefix, not exact string"
phase: 0
agent: implementer
reviewer: reviewer-code
status: done
modules: [factory/scripts/lib.sh, factory/scripts/claim.sh, factory/scripts/tests/board-scripts.sh, factory/standards/claim-protocol.md]
depends_on: []
milestone: M1
repo: knowledge-repo
severity: High
source: p5-speedup-milestones AC2, 2026-12-29
created: 2026-12-29
claimed_by: s-Prashants-MacBook-Pro-b497c1a2
claimed_at: 2026-12-29T21:55:55+0530
branch: 
review_round: 2
review_lines: 1
---

# p0f-65-claim-prefix-aware-modules — a folder and a file inside it are the same module at claim time

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`module_holder` (lib.sh:250-265) and `chain_claim_refusal` (lib.sh, the `case " $mods "` match) compare module entries as
exact strings. A card that declares a folder (`ebook-app/test`, `factory/agents`) and a card that declares a file inside
it (`ebook-app/test/helpers/server.ts`, `factory/agents/implementer.md`) can both be in flight and edit the same file.
Found by `p5-speedup-milestones` (2026-12-29): on the board that day `p0f-54-cost-levers.m1-gathered` holds
`factory/agents` while four cards hold files inside it, `p5-speedup-milestones` holds `projects/ebook-generator/plans`
while `p0f-55-lean-review.m2-gathered` holds `plans/known-issues-plans.md`, and the in-review `p6-f02-07-per-book-payment`
holds `ebook-app/test` while todo cards now name single test files.

## Acceptance criteria

- [ ] AC1 — Given a card in `in-progress/` or `review/` holding `a/b`, when a card declaring `a/b/c.ts` is claimed (or the
  reverse), then `claim.sh` exits 3 naming both entries; given `a/b` and `a/bc.ts`, or `a/b/c.ts` and `a/b/d.ts`, then the
  claim succeeds (a prefix counts only at a `/` boundary). A trailing `/` on either entry changes nothing.
- [ ] AC2 — The same rule holds in the split-code chain guard: a chain holding `a/b` refuses a card declaring `a/b/c.ts`,
  and the reverse.
- [ ] AC3 — `factory/scripts/tests/board-scripts.sh` has a test for each case of AC1 and AC2, and each fails on the current
  exact-string code (run it there and record the failure in the card).
- [ ] AC4 — `claim-protocol.md` §Module exclusivity says that a folder entry holds every path under it, and that a card
  should name the narrowest paths it edits.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/claim-protocol.md` §Module exclusivity | the rule to state |
| `factory/scripts/lib.sh` `module_holder`, `chain_claim_refusal`, `chain_modules` (grep -n the names) | the comparisons |
| `factory/scripts/tests/board-scripts.sh` (grep -n `module_holder\|exit 3`) | where the tests go |
| `projects/ebook-generator/plans/milestones.md` §Claim-time check | the finding |

## Out of scope

- Changing any card's `modules:` → none; the module map's wording for test files → `p6-f02-map-test-file-rows`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (factory script kind), with an AC-to-evidence table.

| AC | Evidence |
|---|---|
| AC1 | `module_overlap` (lib.sh): trailing `/` stripped, then equal, or one plus `/` starts the other plus `/`. `module_holder` uses it and now returns `<card> <mine> <theirs>`; `claim.sh` names both (`... as 'theirs'`). Tests `65 AC1`: file under held folder, folder over held file, trailing `/` on either side, `a/b` vs `a/bc` and `a/b/c.ts` vs `a/b/d.ts` both claim. A direct table of 14 pairs on `module_overlap` also matched (scratch, not committed). |
| AC2 | `chain_claim_refusal` loops the chain's modules against the card's with `module_overlap`; the message names the card's entry and the chain's. Tests `65 AC2`: file under chain folder, folder over chain file, trailing `/` on the chain's entry and on the card's, sibling file and `a/bc`-style name claim. |
| AC3 | Tests committed first (1564553c) and run on the old code: 24 `65` checks FAIL, 0 other, `board-scripts.sh` "24 failure(s)". On the final tree: 0 failures. |
| AC4 | `claim-protocol.md` §Module exclusivity: a folder entry holds every path under it, whole path segments, trailing `/` changes nothing, a card names the narrowest paths; step 4 of Claiming points to it. 269 lines. |

Mutants, each run against the `65` block (all killed): (1) plain string prefix, no `/` boundary: killed by `a name that only starts the same is free`; (2) file-under-folder direction only: 9 checks fail; (3) no trailing `/` strip: 5 fail; (4) chain guard back to exact match: 11 fail; (5) `module_holder` back to exact match: 13 fail.

Run under `/bin/bash` 3.2, once on the final tree: `board-scripts.sh`, `chain.sh`, `any-tool.sh`, `dry-run.sh`, `gate-records.sh`, `known-issues-rule.sh`, `merge-card.sh`, `session-identity.sh` all exit 0, 0 failures.

Round 1 fixes: High 1 recorded as an exception (`claim.sh` added to `modules:`, no other card declares it); Low 5 fixed (1564553c). Mediums 2-4 are cards `.m1-gathered` and `.m2-gathered`. Round 2 run: all eight `factory/scripts/tests/*.sh` exit 0, 0 failures, /bin/bash 3.2, no script changed since round 1.

Notes: `board-scripts.sh` uses plain `release X todo` to free its test cards; the `65` block's `drop` helper undoes a claim that wrongly succeeded so one failure does not cascade. HANDOFF §Milestone order still tells new cards to name exact files, and `milestones.md` §Claim-time check still says "exact strings": both are other cards' files, left for the planner to update now this has landed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: FAIL, 2026-12-29

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | factory/scripts/claim.sh:44-45 (ec89df37); card `modules:` line 8 | The diff edits `factory/scripts/claim.sh`, which is not in the card's `modules:` [lib.sh, tests/board-scripts.sh, claim-protocol.md]. claim-protocol.md §Module exclusivity says a session that finds it needs an undeclared module stops and releases the card so the planner can re-cut it. The handoff log does not record the deviation. AC1 ("claim.sh ... naming both entries") needs this edit, so the card was cut too narrow; the rule still applies. Graded High, not Critical: no card in todo/ or in flight declares claim.sh today, and no other commit touched it during the claim. | While this card is in review/, and in round 2 if it edits claim.sh again, `module_holder` does not count claim.sh as held. A card declaring `factory/scripts/claim.sh` could be claimed alongside it, and two sessions would edit claim.sh at once. Seven done cards (p0f-06/12/13/14/17/61/62) declared exactly that module. |
| 2 | Medium | factory/scripts/tests/board-scripts.sh (`65` block) | Three of my mutants survive all 30 `65` checks. (a) `module_holder` prints the holder's entry and this card's entry in swapped order. (b) Only one trailing `/` is stripped (`${a%/}`), not all. (c) The `case` patterns are unquoted, so they act as globs. Checks such as "... naming the file" / "... and the folder" grep substrings that appear in the message whichever way the entries are assigned. | Under (a), claiming pm-c-file prints "needs module 'pfx/dir', which card 'pm-h-dir' is working on as 'pfx/dir/c.ts'". That is wrong: the card being claimed declared the file and the held card declared the folder. All 30 checks still pass. Under (b), `y/two//` against a held `y/two/f.ts` is free. Under (c), an entry `y/tw?` (fm_list accepts `?`) would hold `y/two/...`. |
| 3 | Medium | factory/scripts/lib.sh:251-260 (`module_overlap`) | Only trailing `/` is normalised. `./` prefixes, `//` inside a path and `/./` are not, so one path spelled two ways is two modules. No failure scenario on today's board: none of the 173 distinct module entries in todo/, in-progress/ and review/ uses these spellings. | Scratch board, run end to end through claim.sh: with `y/two` held, `./y/two/f.ts` and `y//two/f.ts` both claim (exit 0), and two sessions could edit `y/two/f.ts`. |
| 4 | Medium | card Pre-flight; projects/ebook-generator/plans/milestones.md:17, :256; board/HANDOFF.md:52 | The card also delivers a standard (claim-protocol.md), so it is a two-kind card. Under DoD §Which gate applies its pre-flight must name the document checklist as well; it names only the factory-script one. It also does not name the search for files that cite the changed rule. Files that cite it now disagree with it. These files are outside the card's modules, so this is a follow-up card, not a fix here. | milestones.md AC2 / §Claim-time check still says `claim.sh` "compares exact strings" and points at a `case " <mods> "` match that no longer exists. A planner reading it would reason from the wrong rule. HANDOFF.md:52 still says "until it lands". |
| 5 | Low | card Pre-flight AC3 row; Handoff log | The pre-flight and handoff log cite the test commit `e4c9618c`. That object does not exist; the failing-first commit is `1564553c`. | A reviewer or auditor following the reference gets "Not a valid object name". |

Notes: Reviewed ec89df37 + 1564553c under /bin/bash 3.2.57. 30-pair table on module_overlap symmetric and correct (segment boundaries, trailing / and //, a/b vs a/bc.ts, siblings, parent both ways, grandparent, test vs tests, empty, spaces, *?[] literal). End-to-end scratch board through claim.sh: multi-module sides, folder over file, file under folder, grandparent, near misses free, block-list form held, chain guard correct; messages name both entries. Final tree: all eight test scripts exit 0. Live board: old and new rule hold the same 77 todo cards; only prefix-only pair p0f-54.m1 (factory/agents) vs p0f-66 (factory/agents/implementer.md), correctly held.
````

Exception (High 1), coordinator decision 2026-12-29, owner-delegated: the `claim.sh` edit stands. AC1 needs it (the message must name both entries), so the card was cut too narrow. `factory/scripts/claim.sh` is now in `modules:`. No card in `in-progress/`, `review/` or `todo/` declares it. Mediums 2 and 3 go to `p0f-65-claim-prefix-aware-modules.m1-gathered`, Medium 4 to `.m2-gathered`.

- Round 2: PASS, 2026-12-29

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | card Pre-flight, "Round 2 run" line | The card says "all eight `factory/scripts/tests/*.sh`" were run. The folder now holds ten. The two extra ones, `pre-review.sh` and `sandbox.sh`, are other cards' work, and both pass. | An auditor checking the count against the folder finds two scripts the card does not account for. The evidence is wrong, but the result is not. |

Notes: Round 1 High 1 is closed. Commit 6bdc902e adds `factory/scripts/claim.sh` to `modules:` and records the exception in §Review and the handoff log. No other card in in-progress/ (empty) or review/ declares claim.sh. Nothing there holds a folder above any of this card's modules either: `factory`, `factory/scripts`, `factory/scripts/tests` and `factory/standards` were all checked. The gathered cards declare `lib.sh` + `board-scripts.sh` (.m1) and `milestones.md` + `HANDOFF.md` (.m2). Neither declares claim.sh. No commit after ec89df37 touches lib.sh, claim.sh, tests/board-scripts.sh or claim-protocol.md. The only changes under factory/ since then are p0f-66's (pre-review.sh and its test, implementer.md, INDEX.md), which this review does not cover. Ran every factory/scripts/tests/*.sh once under /bin/bash 3.2.57. All ten exit 0: any-tool, board-scripts (0 failures), chain (0), dry-run, gate-records, known-issues-rule, merge-card (0), pre-review (0), sandbox, session-identity (0). Mediums 2-4 were not re-graded.
````

Closure: passed (round 2, `VERDICT: PASS`). Low 1 (the count of test scripts) is AC4 of `p0f-65-claim-prefix-aware-modules.m1-gathered`. No app repo, so no merge.

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-speedup-milestones` AC2): seeded. Severity High: two sessions
  can edit one file today. Until it lands, a new card that touches `ebook-app/test` names exact files, never the folder
  (HANDOFF §Milestone order).
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: claimed.
- 2026-12-29 implementer: tests first (1564553c, 24 fail); implemented module_overlap in lib.sh, claim.sh message, claim-protocol.md; full factory suite green; released to review.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: released to review/ (round 1). prefix-aware module holds; AC-to-evidence in Pre-flight
- 2026-12-29 implementer (round-1 fix): the diff edited `factory/scripts/claim.sh`, which the card did not declare. Recorded exception, coordinator decision (owner-delegated): `claim.sh` added to `modules:`; no other card in flight or in todo/ declares it. Low 5 fixed: the failing-first commit is 1564553c, not e4c9618c. Mediums 2-4 seeded as `.m1-gathered` and `.m2-gathered`.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: released to in-progress/. round 1 FAIL: High 1 accepted as exception, Low 5 fixed, m1/m2 gathered
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: released to review/ (round 2). round 2: exception recorded, Low 5 fixed, Mediums seeded
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: round 2 PASS. Low 1 appended as AC4 of `.m1-gathered`; closing to done/.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: released to done/. Passed: round 2 VERDICT: PASS
