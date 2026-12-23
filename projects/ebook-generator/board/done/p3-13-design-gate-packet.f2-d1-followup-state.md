---
id: p3-13-design-gate-packet.f2-d1-followup-state
title: Fix surviving finding — d1-followup-state
phase: 3
agent: ui-designer
status: done
modules: [projects/ebook-generator/design/INDEX.md, projects/ebook-generator/design/compare.md, projects/ebook-generator/design/compare]
depends_on: []
repo: knowledge-repo
severity: High
parent: p3-13-design-gate-packet
depth: 1
source: review of p3-13-design-gate-packet round 2, 2026-12-24
created: 2026-12-24
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-24T02:29:22+0530
branch: 
review_round: 1
review_lines: 1
---

# p3-13-design-gate-packet.f2-d1-followup-state — fix surviving finding: d1-followup-state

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

Paste the reviewer's row and its concrete failure from `p3-13-design-gate-packet`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

> compare.md:111, :152, :160 | Direction 1's follow-up state is out of date. The packet says `p3-05….m3-sample-sheet` is "in review" (lines 111 and 152) and that "direction 1 is on its third" sample pass (line 160). In the board, m3 is in `board/done/` with PASS (8 Medium, 5 Low) and it filed `board/todo/p3-05-direction-1-money-admin-screens.m4-sample-coverage.md`, d1's fourth sample card, with 13 findings. m4 is missing from the open-items table and from the line-160 chain.

## Reproduction

```sh
ls projects/ebook-generator/board/{todo,review,done}/ | grep p3-; then read compare.md lines 105-165
```

Observed 2026-12-24: compare.md shows p3-05.m3 in review and no p3-05.m4

## Acceptance criteria

- [x] AC1 — Given the input in the reproduction, when it is run, then the defect
      is gone — shown by that same reproduction now producing every p3 card named in compare.md in the column the board has it, with each direction's open follow-up cards and their finding counts listed the same way.
- [x] AC2 — The **class** is addressed, not only this instance: state where else
      this shape occurs and what was found.
- [x] AC3 — A regression check fails without the fix.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| projects/ebook-generator/design/compare.md | the defect |
| `projects/ebook-generator/board/done/p3-13-design-gate-packet.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-design.md`'s checklist (two kinds: name both) on 2026-12-23, 0 items fixed (none).

## Review

- Reviewer agent: `reviewer-design`
- Round 1: PASS (0 Critical, 0 High, 1 Medium, 2 Low), reviewer-design, 2026-12-24, pinned 3af32e3
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Medium | compare.md:162 | sequencing paragraph names only p3-07.m3 as open sample-figure work; p3-05.m4 is too |
  | 2 | Low | compare.md:158, :156 | p0f-53 row has no count (1 Medium, 4 Low); p3-13.m1 row gives no Medium/Low split |
  | 3 | Low | compare.md:148 | calls this card in progress (expected) |
  Defect gone; every card id compare.md names matches its column and counts; regression check works; diff scope clean; drift none.
  ```
- Round 2: pending — fresh

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: created by split.sh from p3-13-design-gate-packet round 2 (depth 1).
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: written by a ui-designer agent, for review. Class (AC2): every p3 card compare.md names was looked up in todo/in-progress/review/done on 2026-12-24 and matched, and each direction's open follow-ups listed with counts from the card; the B12 phone row's card status also corrected. Regression check (AC3): grep -c 'm4-sample-coverage' design/compare.md gives 0 on 8968656 and >0 now.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: PASS; findings added to `p3-13-design-gate-packet.m2-round-2-mediums` as AC3.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 1)
