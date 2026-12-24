---
id: p3-06-direction-2-money-admin-screens.m4-allowance-split
title: "Direction 2: the allowance split, frame timing and two blind checks"
phase: 3
agent: ui-designer
reviewer: reviewer-design
status: review
modules: [projects/ebook-generator/design/app/direction-2]
depends_on: [p3-06-direction-2-money-admin-screens.m3-sample-ripple]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-24T11:04:48+0530
branch: 
created: 2026-12-24
review_round: 1
review_lines: 1
---

# p3-06-direction-2-money-admin-screens.m4-allowance-split — Direction 2: the allowance split, frame timing and two blind checks

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`p3-06-direction-2-money-admin-screens.m3-sample-ripple` passed with 5 Medium and 2 Low (quoted on its done card). Phase 6 builds fixtures from this sample, so the ledger and the screens must agree exactly.

## Acceptance criteria

- [x] AC1 — Each of the seven findings of `p3-06-direction-2-money-admin-screens.m3-sample-ripple`'s round 1 is closed on the screen it names, checked by rendering it.
- [x] AC2 — check_sample.py checks the allowance and never-expire split by replaying the ledger, the credits shown in every dated frame, and that every book of Maya's appears in My Library; its spec-id check reads the whole frame (a planted id fails) and its A11 version check reads every A11 state. Each new or fixed check is shown failing on a mutated copy.
- [x] AC3 — check_sample.py and check2.py move into the repo beside the sample (design/app/direction-2/checks/) with no hard-coded clone path; check2 184/184; INDEX exact.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/ui-designer.md` | role |
| `projects/ebook-generator/board/done/p3-06-direction-2-money-admin-screens.m3-sample-ripple.md` | the findings |
| `projects/ebook-generator/design/app/direction-2/sample-sheet.md` | the sheet |

## Out of scope

- Other directions.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-design.md`'s checklist on 2026-12-23, 0 items fixed (none).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-design`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: filed from `p3-06-direction-2-money-admin-screens.m3-sample-ripple`'s round-1 PASS (5 Medium, 2 Low).
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: written by a ui-designer agent, for review. In-repo checks: check_sample 188/188, check2 bad 0, mutate.py 16/16 caught. Known gap: A10 Growing vegetables record (1 Dec) shows today's balance (undated frames).
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
