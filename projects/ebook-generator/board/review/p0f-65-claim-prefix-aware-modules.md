---
id: p0f-65-claim-prefix-aware-modules
title: "claim.sh holds a folder and a file inside it apart: module paths compared by path prefix, not exact string"
phase: 0
agent: implementer
reviewer: reviewer-code
status: review
modules: [factory/scripts/lib.sh, factory/scripts/tests/board-scripts.sh, factory/standards/claim-protocol.md]
depends_on: []
milestone: M1
repo: knowledge-repo
severity: High
source: p5-speedup-milestones AC2, 2026-12-29
created: 2026-12-29
claimed_by: s-Prashants-MacBook-Pro-b497c1a2
claimed_at: 2026-12-29T21:55:55+0530
branch: 
review_round: 1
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
| AC3 | Tests committed first (e4c9618c) and run on the old code: 24 `65` checks FAIL, 0 other, `board-scripts.sh` "24 failure(s)". On the final tree: 0 failures. |
| AC4 | `claim-protocol.md` §Module exclusivity: a folder entry holds every path under it, whole path segments, trailing `/` changes nothing, a card names the narrowest paths; step 4 of Claiming points to it. 269 lines. |

Mutants, each run against the `65` block (all killed): (1) plain string prefix, no `/` boundary: killed by `a name that only starts the same is free`; (2) file-under-folder direction only: 9 checks fail; (3) no trailing `/` strip: 5 fail; (4) chain guard back to exact match: 11 fail; (5) `module_holder` back to exact match: 13 fail.

Run under `/bin/bash` 3.2, once on the final tree: `board-scripts.sh`, `chain.sh`, `any-tool.sh`, `dry-run.sh`, `gate-records.sh`, `known-issues-rule.sh`, `merge-card.sh`, `session-identity.sh` all exit 0, 0 failures.

Notes: `board-scripts.sh` uses plain `release X todo` to free its test cards; the `65` block's `drop` helper undoes a claim that wrongly succeeded so one failure does not cascade. HANDOFF §Milestone order still tells new cards to name exact files, and `milestones.md` §Claim-time check still says "exact strings": both are other cards' files, left for the planner to update now this has landed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-speedup-milestones` AC2): seeded. Severity High: two sessions
  can edit one file today. Until it lands, a new card that touches `ebook-app/test` names exact files, never the folder
  (HANDOFF §Milestone order).
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: claimed.
- 2026-12-29 implementer: tests first (e4c9618c, 24 fail); implemented module_overlap in lib.sh, claim.sh message, claim-protocol.md; full factory suite green; released to review.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: released to review/ (round 1). prefix-aware module holds; AC-to-evidence in Pre-flight
