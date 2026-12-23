---
id: p3-13-design-gate-packet.f2-d1-followup-state
title: Fix surviving finding — d1-followup-state
phase: 3
agent: ui-designer
status: in-progress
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

- [ ] AC1 — Given the input in the reproduction, when it is run, then the defect
      is gone — shown by that same reproduction now producing every p3 card named in compare.md in the column the board has it, with each direction's open follow-up cards and their finding counts listed the same way.
- [ ] AC2 — The **class** is addressed, not only this instance: state where else
      this shape occurs and what was found.
- [ ] AC3 — A regression check fails without the fix.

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

- [ ] Checked against `factory/agents/reviewer-design.md`'s checklist (two kinds: name both) on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-design`
- Round 1: pending — **not** a reviewer who graded either round of `p3-13-design-gate-packet`
- Round 2: pending — fresh

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: created by split.sh from p3-13-design-gate-packet round 2 (depth 1).
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: claimed.
