---
id: p0f-65-claim-prefix-aware-modules
title: "claim.sh holds a folder and a file inside it apart: module paths compared by path prefix, not exact string"
phase: 0
agent: implementer
reviewer: reviewer-code
status: in-progress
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

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-speedup-milestones` AC2): seeded. Severity High: two sessions
  can edit one file today. Until it lands, a new card that touches `ebook-app/test` names exact files, never the folder
  (HANDOFF §Milestone order).
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: claimed.
