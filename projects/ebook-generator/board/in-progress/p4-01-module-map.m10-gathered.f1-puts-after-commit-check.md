---
id: p4-01-module-map.m10-gathered.f1-puts-after-commit-check
title: Fix surviving finding — puts-after-commit-check
phase: 4
agent: architect
status: in-progress
modules: [projects/ebook-generator/architecture/deletion-payments.md, projects/ebook-generator/architecture/INDEX.md]
depends_on: []
repo: knowledge-repo
severity: High
parent: p4-01-module-map.m10-gathered
depth: 1
source: review of p4-01-module-map.m10-gathered round 2, 2026-12-25
created: 2026-12-25
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-25T13:45:03+0530
branch: 
---

# p4-01-module-map.m10-gathered.f1-puts-after-commit-check — fix surviving finding: puts-after-commit-check

## INDEX
1. [The finding, verbatim](#the-finding-verbatim) — the contract
2. [Reproduction](#reproduction)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## The finding, verbatim

Paste the reviewer's row and its concrete failure from `p4-01-module-map.m10-gathered`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

> | 1 | High | card :70-71, :80 (row m5 :42); account-deletion.md:232 | Round 1's High is only partly fixed. Row m5 :42 narrowed a second condition, and neither the card nor check_m10 lists it. m5's copy asserted `After that commit the replay puts`, which at m5 (d98a7e3) read "After that commit the replay puts any record a restored row owes". check_map_all keeps only `After that commit the replay`. The doc still states that the puts come after the commit, at :232 ("then it puts any record a restored row owes"). So the card's sentence "Two dropped a condition…" is wrong: there are three, and this one is not restored. | Mutation on a copy of account-deletion.md: add "any record a restored row owes put," inside the `done` path's one `db.tx` at :226, and delete "puts any record a restored row owes and" from :232. The m9 check_map_all gives ALL PASS 0, check_m10 PASS 0, and the scratchpad check_map_all.py ALL PASS 0. A later edit that writes records inside the replay's transaction, against m5's round-1 H1, would pass the whole suite unseen. |

## Reproduction

```sh
At edf1baf (pin-p4-01-module-map.m10-gathered-r2), on a copy of architecture/:
1. In account-deletion.md, add "any record a restored row owes put," inside the done path's one db.tx (around :226).
2. Delete "puts any record a restored row owes and" from :232.
3. Run check_map_all.py (m9 done card) and check_m10 (m10 card) from that copy.
```

Observed 2026-12-25 (round-2 reviewer): check_map_all ALL PASS 0 and check_m10 PASS 0; the record puts moved inside the replay's transaction go unseen.

## Acceptance criteria

- [ ] AC1 — Given the input in the reproduction, when it is run, then the defect
      is gone — shown by that same reproduction now producing: a failing check (the puts-after-commit condition asserted, with a right boundary), and the card's changelog listing every condition narrowed between the done-card copies and check_map_all, with none left unrestored.
- [ ] AC2 — The **class** is addressed, not only this instance: state where else
      this shape occurs and what was found.
- [ ] AC3 — A regression check fails without the fix.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/board/done/p4-01-module-map.m10-gathered.md` | the changelog and check_m10 |
| `projects/ebook-generator/board/done/p4-01-module-map.m9-gathered.md` | check_map_all.py |
| `projects/ebook-generator/architecture/account-deletion.md` | the done replay (:220-240) |
| `projects/ebook-generator/board/done/p4-01-module-map.m10-gathered.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-architecture.md`'s checklist (module map) on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: pending — **not** a reviewer who graded either round of `p4-01-module-map.m10-gathered`
- Round 2: pending — fresh

## Handoff log

- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: created by split.sh from p4-01-module-map.m10-gathered round 2 (depth 1).
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: claimed.
