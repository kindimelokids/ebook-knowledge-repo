---
id: p3-06-direction-2-money-admin-screens.m3-sample-ripple
title: "Direction 2: the sample ripple from m2"
phase: 3
agent: ui-designer
reviewer: reviewer-design
status: done
modules: [projects/ebook-generator/design/app/direction-2]
depends_on: [p3-06-direction-2-money-admin-screens.m2-round-1-lows]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-24T10:51:11+0530
branch: 
created: 2026-12-24
review_round: 1
review_lines: 1
---

# p3-06-direction-2-money-admin-screens.m3-sample-ripple — Direction 2: the sample ripple from m2

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`p3-06-direction-2-money-admin-screens.m2-round-1-lows` passed with 4 Medium and 2 Low (quoted on its done card). Direction 2 is the owner's pick (2026-12-24), so these run. Phase 6 builds from these mockups.

## Acceptance criteria

- [x] AC1 — Each of the six findings of `p3-06-direction-2-money-admin-screens.m2-round-1-lows`'s round 1 is closed on the screen it names, checked by rendering it; an order that ended with no attempt has its own A10 frame (f03 AC14, AC16).
- [x] AC2 — check_sample.py gains a check for each finding (B14 every state, B16 ledger window, A11 version counts, A11 links) and passes; check2.py 184/184; INDEX exact.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/ui-designer.md` | role |
| `projects/ebook-generator/board/done/p3-06-direction-2-money-admin-screens.m2-round-1-lows.md` | the findings |
| `projects/ebook-generator/design/app/direction-2/sample-sheet.md` | the sheet |

## Out of scope

- Other directions.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-design.md`'s checklist on 2026-12-23, 0 items fixed (none).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-design`
- Round 1: PASS (0 Critical, 0 High, 5 Medium, 2 Low), reviewer-design, 2026-12-24, pinned 3133a25
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Medium | sample-sheet.md:26; b07 #s-success; b04 #progress, #ending, #paused, #recov | allowance vs never-expire split omits Chess's 18 Dec spend: ledger replay gives allowance 4 / never-expire 38, screens show 10 / 32 |
  | 2 | Medium | sample-sheet.md:101; a11 #s-progress; a10 #s-sour | A11 in-progress dated 21 Dec 14:10 but shows the 22 Dec refund and 42 credits (ledger: 33); A10 #s-sour not listed as not-now |
  | 3 | Medium | a11 #s-success, #s-urdu, #s-phone | Weekend sourdough (delivered 21 Dec, fix running) missing from My Library; B14 says 4 books |
  | 4 | Medium | sample-sheet.md:206-243; check_sample spec-id checks | the parser ends frame scope early (~80 chars a page); a planted spec id passes; corrected parser finds none today |
  | 5 | Medium | sample-sheet.md:194-196; A11 version check | reads only #s-success; #s-progress and #s-phone reverted still pass |
  | 6 | Low | a11 #s-success | Chess's cover tile still says "Book" |
  | 7 | Low | a10 #s-fatalz | orphaned comma at 390 px |
  All six round-1 findings of m2 closed on the render; #s-fatalz meets f03 AC14/AC16; check2 184/184; check_sample 135/135; INDEX exact (225 rows); B14, B16-window, A11-link checks fail on mutation.
  ```
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: filed from `p3-06-direction-2-money-admin-screens.m2-round-1-lows`'s round-1 PASS (4 Medium, 2 Low).
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: written by a ui-designer agent, for review. check2 184/184; check_sample 135/135 (up from 75); check_rw, check_savepacks, check_recov pass; INDEX exact. New A10 states #s-fatalz (order ended, no attempt) and #s-sour (sourdough record).
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: PASS; findings filed as `p3-06-direction-2-money-admin-screens.m4-allowance-split`.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 1)
