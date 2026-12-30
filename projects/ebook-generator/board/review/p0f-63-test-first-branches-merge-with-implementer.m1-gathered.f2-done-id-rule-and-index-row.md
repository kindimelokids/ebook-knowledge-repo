---
id: p0f-63-test-first-branches-merge-with-implementer.m1-gathered.f2-done-id-rule-and-index-row
title: "implementer.md and definition-of-done.md: a done card's id, and every card on a tests/PENDING line; an INDEX row for pending-rule.sh"
phase: 0
agent: implementer
reviewer: reviewer-code
status: review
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
- Round 1: pending

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-7bb55926: seeded from the parent's AC4 and AC5 text, which its modules could not carry. Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-7bb55926: claimed.
- 2026-12-30: owner-delegated 2026-12-30: recommended option for the wording of Never (own id on close, done id on an edited line, open id on a deleted line). Released to review.
- 2026-12-30 s-Prashants-MacBook-Pro-7bb55926: released to review/ (round 1). AC1-3 done
