---
id: p3-04-direction-3-user-screens.f1-reopen-check-report
title: "Direction 3: reopen a version's check report from the book page (F7.25)"
phase: 3
agent: ui-designer
status: done
modules: [projects/ebook-generator/design/app/direction-3]
depends_on: []
repo: knowledge-repo
severity: High
parent: p3-04-direction-3-user-screens
depth: 1
source: review of p3-04-direction-3-user-screens round 2, 2026-12-23
created: 2026-12-23
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-23T20:42:00+0530
branch: 
review_round: 1
review_lines: 1
---

# p3-04-direction-3-user-screens.f1-reopen-check-report — fix surviving finding: reopen-check-report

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

Paste the reviewer's row and its concrete failure from `p3-04-direction-3-user-screens`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

> | 1 | High | design/app/direction-3/a12-book-page.html:163 (#s-success, Versions table and "On version v3" panel); a17-check-with-ai.html:163 (#s-success) | F7.25 is only half drawn. The report can be read, but there is no way to reopen it later. f07 AC31 says the user "can open it again from that version at any time". A17's only route back is a button, "Reopen later from the book page", which points at A12. A12 has no report link, indicator or control on any version row or in the v3 action panel. The page has no occurrence of "report" at all. | A user checks v3, leaves, and comes back next week to re-read the findings. On A12 the only check control on v3 is "Check with AI". That opens A17 Empty, which shows "Confirm and pay 5 credits". The drawn flow leads the user to pay for a new check, and the kept report cannot be reached. |

## Reproduction

```sh
grep -ci 'report' projects/ebook-generator/design/app/direction-3/a12-book-page.html   # 0
# and read A12 #s-success: no control on a version opens its kept report
```

Observed 2026-12-23: A12 has no occurrence of "report"; the only check control opens a new paid check.

## Acceptance criteria

- [x] AC1 — Given the input in the reproduction, when it is run, then the defect
      is gone — shown by that same reproduction now producing, on A12, a visible control on each version that has a kept report which opens that report (A17's report state) at no cost, distinct from "Check with AI".
- [x] AC2 — The **class** is addressed, not only this instance: state where else
      this shape occurs and what was found.
- [x] AC3 — A regression check fails without the fix.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/design/app/direction-3/` (a12-book-page.html, a17-check-with-ai.html, INDEX.md) | the defect |
| `projects/ebook-generator/specs/features/feature-07-editor.md` | AC31 |
| `projects/ebook-generator/board/done/p3-04-direction-3-user-screens.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-design.md`'s checklist (two kinds: the app-screen checklist and this fix card's AC1-AC3) on 2026-12-23, 1 item fixed (A18's check-done notice had no way back to the report).

## Review

- Reviewer agent: `reviewer-design`
- Round 1: PASS (0 Critical, 0 High, 1 Low), reviewer-design, 2026-12-23, pinned 1f9abcf
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Low | a17-check-with-ai.html #s-success | the "reopen later" pointer is a button whose label is an instruction, with no destination |
  AC1-AC3 met: free "Open check report" on v3's row and panel, distinct from "Check with AI"; A17 #s-reopened; A18 notice links to the report; f1check.py fails on the old A12 and passes on the new. 133 Part A actions present. Not raised (pre-existing): INDEX says "all 132" but ticks 133.
  ```
- Round 2: pending — fresh

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: created by split.sh from p3-04-direction-3-user-screens round 2 (depth 1).
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: fixed by direction 3's ui-designer. A12 #s-success has a free "Open check report" on v3's row and in the v3 panel, distinct from "Check with AI" (F7.25); A17 adds #s-reopened ("no credits taken"); A18's check-done notice links to the report (the AC2 sweep's one other gap). Regression check: /private/tmp/claude-501/s/379745701382/scratchpad/p3tmp/p3-04/f1check.py (FAIL on the old A12, PASS now; re-run by the orchestrator).
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: PASS; finding added to `p3-04-direction-3-user-screens.m1-round-1-mediums` as AC4.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 1)
