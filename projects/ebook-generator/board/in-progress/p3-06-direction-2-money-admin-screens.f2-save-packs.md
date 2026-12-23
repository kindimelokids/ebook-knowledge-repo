---
id: p3-06-direction-2-money-admin-screens.f2-save-packs
title: "Direction 2: save a changed pack and changed prices on B12 (F11.03, F11.04)"
phase: 3
agent: ui-designer
status: in-progress
modules: [projects/ebook-generator/design/app/direction-2]
depends_on: []
repo: knowledge-repo
severity: High
parent: p3-06-direction-2-money-admin-screens
depth: 1
source: review of p3-06-direction-2-money-admin-screens round 2, 2026-12-23
created: 2026-12-23
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-23T21:34:37+0530
branch: 
---

# p3-06-direction-2-money-admin-screens.f2-save-packs — fix surviving finding: save-packs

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

Paste the reviewer's row and its concrete failure from `p3-06-direction-2-money-admin-screens`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

> | 2 | High | b12-admin-prices-packs-and-plan.html:255 #s-success, #s-phone | F11.04 "change packs" has no path: pack credits and prices are editable fields, but no state on B12 has a control to save a changed pack. #s-success, where F11.03 is ticked, also has no "Save prices"; it appears only in the loading state and the phone view. | The admin changes the Standard pack from ₹ 499 to ₹ 549 and has nothing to press. f11 AC8 ("changes a pack's credits or price… purchases afterwards follow the change") cannot be done from this screen. On the desktop success frame, per-book price edits cannot be saved either. |

## Reproduction

```sh
grep -n 'Save' projects/ebook-generator/design/app/direction-2/b12-admin-prices-packs-and-plan.html   # no pack save; no price save in #s-success
```

Observed 2026-12-23: no control on B12 saves a changed pack; #s-success has no Save prices.

## Acceptance criteria

- [ ] AC1 — Given the input in the reproduction, when it is run, then the defect
      is gone — shown by that same reproduction now producing B12 #s-success (and the phone view) with a visible save for changed per-book prices and a save for each changed pack, tagged F11.03 and F11.04.
- [ ] AC2 — The **class** is addressed, not only this instance: state where else
      this shape occurs and what was found.
- [ ] AC3 — A regression check fails without the fix.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/design/app/direction-2/` | the defect |
| `projects/ebook-generator/specs/features/feature-11-admin.md` | AC7, AC8 |
| `projects/ebook-generator/board/done/p3-06-direction-2-money-admin-screens.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-design.md`'s checklist (two kinds: name both) on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-design`
- Round 1: pending — **not** a reviewer who graded either round of `p3-06-direction-2-money-admin-screens`
- Round 2: pending — fresh

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: created by split.sh from p3-06-direction-2-money-admin-screens round 2 (depth 1).
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: claimed.
