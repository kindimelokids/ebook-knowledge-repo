---
id: p0f-63-test-first-branches-merge-with-implementer.m1-gathered.f2-done-id-rule-and-index-row
title: "implementer.md and definition-of-done.md: a done card's id, and every card on a tests/PENDING line; an INDEX row for pending-rule.sh"
phase: 0
agent: implementer
reviewer: reviewer-code
status: done
modules: [factory/agents/implementer.md, factory/standards/definition-of-done.md, factory/INDEX.md]
depends_on: [p0f-63-test-first-branches-merge-with-implementer.m1-gathered]
milestone: side
repo: knowledge-repo
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-7bb55926
claimed_at: 2026-12-30T16:42:49+0530
branch: 
review_round: 1
review_lines: 1
---

# p0f-63-test-first-branches-merge-with-implementer.m1-gathered.f2-done-id-rule-and-index-row — the wording the parent's AC4 and AC5 name

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

The parent's AC4 and AC5 give the coordinator's fix for round 2 findings 1 and 2 as text in `implementer.md` (Method 5 and Never) and
`definition-of-done.md` (implementation gate). The parent's modules are `pending-rule.sh` and `reviewer-code.md` only, so that text was
not written there (on 2026-12-30 neither file says it). `reviewer-code.md` now asks for it. This card writes it and lists the script.

## Acceptance criteria

- [ ] AC1 — `implementer.md` Method 5 and Never, and the implementation gate of `definition-of-done.md` §Per-card-kind gates, say: an id
  whose card is already in `done/` is removed by whichever implementer card next edits the line, and a line left with no open id is
  deleted; and they apply to every implementer card named on a `tests/PENDING` line, whatever its criteria's wording (not only
  "the tests of `<test card>` pass unchanged"). The "leave a done card's id" clause of Never is gone or reworded so it no longer collides.
- [ ] AC2 — `factory/INDEX.md` has a row for `scripts/tests/pending-rule.sh` (what it checks, when to run it), beside the
  `known-issues-rule.sh` row.
- [ ] AC3 — `reviewer-code.md`'s `tests/PENDING` item and these files word the rule the same way; `any-tool.sh` and `known-issues-rule.sh` pass.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` §Method 5, §Never | AC1 |
| `factory/standards/definition-of-done.md` §Per-card-kind gates (the two code gates) | AC1 |
| `factory/agents/reviewer-code.md` §Test-first card, §Implementation card | the agreeing wording |
| `factory/INDEX.md` (the scripts table) | AC2 |

## Out of scope

- `pending-rule.sh`, `test-writer.md`, the app.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist and `reviewer-spec.md` on 2026-12-30, 0 items fixed (the first draft of the `definition-of-done.md` bullet took the file to 301 lines; tightened to 300).

| AC | Evidence | Met? |
|---|---|---|
| AC1 | `implementer.md` Method 5 now covers every card named on a `tests/PENDING` line (whatever its criteria say), removes a done card's id when the next implementer card edits the line, deletes a line with no open id; Never reworded to "leave your own id ... leave a done card's id on a line you edit, or delete a line while an open card's id is still on it". `definition-of-done.md` implementation gate says the same in one bullet (file stays at 300 lines). | yes |
| AC2 | `factory/INDEX.md` scripts table: row for `scripts/tests/pending-rule.sh` directly after the `known-issues-rule.sh` row. | yes |
| AC3 | Wording matches `reviewer-code.md` §Implementation card item ("whatever its criteria say", "its id is gone from the line", "no line still names a card in done/"). `bash factory/scripts/tests/any-tool.sh`, `known-issues-rule.sh`, `pending-rule.sh`: each exit 0. | yes |

## Review

- Reviewer agent: `reviewer-code`
- Round 1: PASS, 2026-12-30. The reviewer had no shell and graded the p4-37 copy. Verdict word for word:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | factory/agents/implementer.md:48-49, 86-87; factory/standards/definition-of-done.md:270-271 | "A done card's id is removed by whichever implementer card next edits the line" names no one for two cases. (a) A line whose only ids are done cards has no open implementer card, so no "next" card exists. (b) A card that closes by SPLIT or ACCEPTED LIMITATION lands in done/ with its id still on the line, and its fix or `risk-` card is not named on that line, so Method 5 does not tell it to edit the line. | Implementer card A splits with `tests/x  A` on its line. `pending-rule.sh` (run on origin/master's PENDING) reports "A, a card in done/" until someone edits the line. The rule gives nobody that job. The same happens if the last card closes and forgets its id. Recovery then needs an ad hoc card, as the LEFTOVERS list in `pending-rule.sh` and the `f1-clean-pending-leftovers` card show. |
| 2 | Low | factory/standards/definition-of-done.md:269-271 vs factory/agents/reviewer-code.md:86-90 and implementer.md:49-51 | The three files do not word the rule identically. Implementer says "no open id" and "`pending-rule.sh` must pass". Reviewer-code says "no id is left", "tests > 0", "tests unedited" and "`pending-rule.sh` is green". The DoD gate item has none of those four, and shortens "its own criteria's tests" to "its own tests". | A card closes against the DoD gate alone. It never runs `pending-rule.sh` and never reads "tests unedited". Only the reviewer-code walk catches either. |
| 3 | Low | factory/agents/implementer.md:48 | The "(owner-delegated 2026-12-30: recommended option)" tag sits after the delete-the-line clause and names no decision. It does not say whether it covers the line deletion, the "next editor removes a done id" rule, or the Never wording. | A later reader cannot tell which part is a locked owner decision and which is the author's. |

Notes:
- The reviewer had no shell and graded the p4-37 copy, which carries the content with the card in review/.
- AC1 met: Method 5 and Never cover every card named on a `tests/PENDING` line, and no longer collide. AC2 met: the `pending-rule.sh` row is at INDEX.md:98. AC3 not run by the reviewer (no shell); the card's Pre-flight claims exit 0 for each.
- Line counts: implementer.md 89, definition-of-done.md exactly 300, factory/INDEX.md 115. DoD has no headroom left.
- DoD dropped lines: only the implementation-gate item (269-271) changed. No rule was removed beyond the wording loss in #2.
````

Closure: Passed. L3 folded into this card by the coordinator as an exception to rule 6 (the owner-delegated tag in `implementer.md` now sits on the Never wording it covers). M1 and L2 to `p0f-63-test-first-branches-merge-with-implementer.m1-gathered.f2-done-id-rule-and-index-row.m1-gathered`.

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-7bb55926: seeded from the parent's AC4 and AC5 text, which its modules could not carry. Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-7bb55926: claimed.
- 2026-12-30: owner-delegated 2026-12-30: recommended option for the wording of Never (own id on close, done id on an edited line, open id on a deleted line). Released to review.
- 2026-12-30 s-Prashants-MacBook-Pro-7bb55926: released to review/ (round 1). AC1-3 done
- 2026-12-30 s-Prashants-MacBook-Pro-7bb55926: round 1 PASS. L3 folded (coordinator exception to rule 6); M1 and L2 filed as `.m1-gathered`. Closed.
- 2026-12-30 s-Prashants-MacBook-Pro-7bb55926: released to done/. round 1 PASS; L3 folded; M1/L2 to .m1-gathered
