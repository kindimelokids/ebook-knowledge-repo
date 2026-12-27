---
id: p3-06-direction-2-money-admin-screens.f2-save-packs
title: "Direction 2: save a changed pack and changed prices on B12 (F11.03, F11.04)"
phase: 3
agent: ui-designer
status: done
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
review_round: 2
review_lines: 1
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

- [x] AC1 — Given the input in the reproduction, when it is run, then the defect
      is gone — shown by that same reproduction now producing B12 #s-success (and the phone view) with a visible save for changed per-book prices and a save for each changed pack, tagged F11.03 and F11.04.
- [x] AC2 — The **class** is addressed, not only this instance: state where else
      this shape occurs and what was found.
- [x] AC3 — A regression check fails without the fix.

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

- [x] Checked against `factory/agents/reviewer-design.md`'s checklist (two kinds: the app-screen checklist and this fix card's AC1-AC3) on 2026-12-23, 2 items fixed (Add a pack had no form; phone inputs squeezed empty).

## Review

- Reviewer agent: `reviewer-design`
- Round 1: FAIL (0 Critical, 1 High, 2 Medium), reviewer-design, 2026-12-23, pinned 6dbe462
  ```
  VERDICT: FAIL
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | High | b12 #s-recov (also b13 #s-recov) | AC2 not met: the refused price form (10 editable fields, 2 in error, "Not saved") has no control to save again; B13 #s-recov's free-credit fields have no Save. The refused-fix-save loop of f11 AC7 and AC12 can't be finished |
  | 2 | Medium | b12 #s-packsaved | banner says Standard is 70 credits for ₹549/$7.49; the table under it still shows 60/499/6.99 |
  | 3 | Medium | b12 #s-newpack | refuses ₹2.5 as "not a whole amount", a rule f11 does not state (prices need only be > 0) |
  AC1 and AC3 pass; nothing else broke (184 actions, tokens, INDEX exact).
  ```
Fixes before round 2:

| # | Finding | Fix |
|---|---|---|
| 1 | High: B12 and B13 #s-recov have editable fields and no control to save again | B12 #s-recov "Save prices" (F11.03); B13 #s-recov "Save" (F11.06). Sweep of B10-B20 found three more, fixed: B12 #s-progress "Save prices", B14 #s-recov "Give credits" (F11.10), B15 #s-recov "Start the fix" (F11.14). Check: /private/tmp/claude-501/s/379745701382/scratchpad/p3tmp/p3-03-direction-2/check_recov.py, FAIL on the round-1 files, PASS now |

- Round 2: PASS (0 Critical, 0 High, 2 Medium, 1 Low), reviewer-design (fresh), 2026-12-23, pinned dd7d5f5
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Medium | b14 #s-recov | the refused grant form has no "Note for the user" field, which #s-success has (f11 AC20) |
  | 2 | Medium | b13 #s-recov, b14 #s-recov | two inputs ("Or try") for one value share one submit, so the frame reads as a two-field form |
  | 3 | Low | b12 #s-recov | banner names two refused fields; only the ₹ input has the danger border |
  Round 1's High closed: the reviewer's own sweep finds a submit in every B10-B20 state with editable fields; AC1-AC3 hold; 184/184; tokens clean; line counts exact.
  ```

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: created by split.sh from p3-06-direction-2-money-admin-screens round 2 (depth 1).
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: fixed by direction 2's ui-designer. B12 #s-success and #s-phone carry "Save prices" and "Save packs" (F11.03, F11.04); new #s-packsaved (purchases from now follow the change, f11 AC8); new #s-newpack, the add-a-pack form with its refusals (the AC2 sweep's one gap; plan, styles and free credits already save). Phone inputs keep their values (one tokenised rule). Regression check: /private/tmp/claude-501/s/379745701382/scratchpad/p3tmp/p3-03-direction-2/check_savepacks.sh (FAIL on the old B12, PASS now). check2.py 184/184.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to in-progress/. round 1 FAIL: fix the High
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 2). round-1 fixes made; round 2 next
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: round 2 PASS; findings added to `.m1-round-1-mediums` as AC6.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 2)
