---
id: p3-02-direction-1-user-screens.m1-round-1-mediums
title: "Direction 1: round-1 Medium and Low findings"
phase: 3
agent: ui-designer
reviewer: reviewer-design
status: done
modules: [projects/ebook-generator/design/app/direction-1]
depends_on: [p3-02-direction-1-user-screens]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-23T21:12:00+0530
branch: 
created: 2026-12-23
review_round: 1
review_lines: 1
---

# p3-02-direction-1-user-screens.m1-round-1-mediums — Direction 1: round-1 Medium and Low findings

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Round 1 of `p3-02` raised three Medium and two Low findings (quoted on `board/done/p3-02-direction-1-user-screens.md`): library cards with no link to A12; the admin's own rewrite and check drawn with a credit cost; A18 notices missing bank time and f01 AC28's statements; the restyled-upload confirm step; A03's Hindi state drawn in English. Also from fixing finding 1: A10's fatal-error refund wording ("your bank may take a few days") against f03 AC15's provider and bank times.

## Acceptance criteria

- [x] AC1 — Findings 2 to 6 of round 1 are each closed on the screen they name, checked against the cited criterion.
- [x] AC4 — The list's later additions are drawn: A10's order record shows every f02 AC29 field (topic, type, language, tier, pages, extras, reader level, sensitive tick or confirmation, previewed and kept, price paid in credits or money) in In progress and in Fatal error beside what was returned (A12's record is card `.f1-a12-order-record`). Round 2's Medium is closed: A10 s7's "Paid by card" record says money, not credits. A06 s8's SMS carries f01 AC22/AC28's statements, as A18's deletion notice must (finding 4).
- [x] AC5 — The fix card `.f1-a12-order-record`'s three findings are closed (quoted on its done card): A12's record and disclaimer line agree with f04 AC24/AC25; A12's header Carries line names F2.29a; s7 is plainly the same order after a refund, without A11's F8.03 tag.
- [x] AC2 — A10's refund wording gives f03 AC15's times, as A06 now does.
- [x] AC3 — Tokens clean; INDEX line counts exact.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/ui-designer.md` | role |
| `board/done/p3-02-direction-1-user-screens.md` | the findings |
| `projects/ebook-generator/design/app/direction-1/` | the direction |
| `projects/ebook-generator/design/screens-part-a.md` | the states |

## Out of scope

- New screens; Part B → `p3-05`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-design.md`'s checklist on 2026-12-23, 0 items fixed (none).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-design`
- Round 1: PASS (0 Critical, 0 High, 1 Low), reviewer-design, 2026-12-23, pinned b81919a
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Low | a10-order-progress.html s2 (also s3, s4, s6) | record says the preview was kept while s2 shows Contents "to come", against f03 AC5 and the page's own s5 |
  Every in-scope finding closed on its render; 184/184 actions; states in order; tokens clean; line counts exact.
  ```
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed from `p3-02-direction-1-user-screens` round 1 (findings 2 to 6).
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: AC4 added: the order record on A10 and A12, as directions 2 and 3 drew it in their round-1 fixes.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: A12's record moved to `.f1-a12-order-record`; round 2's Medium and the A06 s8 SMS added to AC4.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: `.f1-a12-order-record`'s findings added as AC5.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: written by a ui-designer agent, for review. All findings fixed per the author: A11 book cards open A12; A16/A17 admin no-cost views (f11 AC19); A18 bank times and f01 AC28 deletion statements; A15 confirm per mode; A03 Hindi success; A10 refund wording and full record, 'Paid by card' in money; A06 s8 SMS statements; A12 checks text vs f04 AC24/25, Carries line, s7 the same order after refund. acts.py 184/184.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: PASS; the Low added to `p3-05-direction-1-money-admin-screens.m1-round-1-mediums` as AC4.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 1)
