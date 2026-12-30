---
id: p0f-63-test-first-branches-merge-with-implementer.m1-gathered.f1-clean-pending-leftovers
title: "Take the done cards' ids off the live tests/PENDING lines, and drop their exemptions from pending-rule.sh"
phase: 0
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/tests/PENDING, factory/scripts/tests/pending-rule.sh]
depends_on: [p0f-63-test-first-branches-merge-with-implementer.m1-gathered]
milestone: side
repo: both
claimed_by: s-Prashants-MacBook-Pro-7bb55926
claimed_at: 2026-12-31T00:33:38+0530
branch: card/p0f-63-test-first-branches-merge-with-implementer.m1-gathered.f1-clean-pending-leftovers
created: 2026-12-30
---

# p0f-63-test-first-branches-merge-with-implementer.m1-gathered.f1-clean-pending-leftovers — the two lines that predate the rule

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`pending-rule.sh` (check (b)) fails a `tests/PENDING` line that names a card in `done/`. Two live lines on app master did so before the
rule existed: `tests/f02-quote` names `p6-f02-06-catalog-quote` and `tests/f02-pay` names `p6-f02-07-per-book-payment`. So that
the check is not red on its first run, the script lists exactly those two pairs in `LEFTOVERS`. This card, which the parent's AC6 names
("by this card via an app card"), removes the two ids from the app and the two entries from the script. Whichever implementer
card (p6-f02-09, p6-f02-11) removes an id first makes this card's edit of that line a no-op.

## Acceptance criteria

- [ ] AC1 — In `ebook-app/tests/PENDING` on app master, no line names a card that is in `done/`: the ids `p6-f02-06-catalog-quote` and
  `p6-f02-07-per-book-payment` are gone from their lines (if the other card on the line is still open, the line stays; a line with no
  open id is deleted). Nothing else in the file changes. `npm test` in the app passes.
- [ ] AC2 — `LEFTOVERS` in `factory/scripts/tests/pending-rule.sh` is empty (`LEFTOVERS=''`) and `bash factory/scripts/tests/pending-rule.sh`
  exits 0 with it empty.

## Files to load

| Path | Why |
|---|---|
| `factory/scripts/tests/pending-rule.sh` (the header and `LEFTOVERS`) | what to drop |
| `ebook-app/tests/PENDING` | the lines |

## Out of scope

- Any suite, any other module, the header text of `tests/PENDING`.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-7bb55926: seeded by the parent's AC6 (owner-delegated 2026-12-30: recommended option: ship the check with a two-entry exemption list now, clean the app by this card). Not claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: claimed.
