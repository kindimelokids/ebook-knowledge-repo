---
id: p3-06-direction-2-money-admin-screens.m4-allowance-split
title: "Direction 2: the allowance split, frame timing and two blind checks"
phase: 3
agent: ui-designer
reviewer: reviewer-design
status: done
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
- Round 1: PASS (0 Critical, 0 High, 3 Medium, 1 Low), reviewer-design, 2026-12-24, pinned 63f6221
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Medium | a10-order-progress.html:159 (9 states); a16-rewrite-with-ai.html:158 #s-progress | A10 frames show the Growing vegetables order (paid 1 Dec) dated now at 42 credits, not in sheet section 6; #s-fatal/#s-fatalm contradict its delivery; A16 progress says chapter 2, the sheet's running rewrite is chapter 4 |
  | 2 | Medium | b07 #s-phoneonly; a10 #s-sms; a16 #s-sms | phone-only frames are tagged as Maya and show her plan and books; relabelled to their own account the replay gives 20 |
  | 3 | Medium | a11-my-library.html:145 #s-urdu, #s-progress | #s-urdu lacks the Chess ended-order row and Growing herbs preview that #s-success/#s-phone show; #s-progress lacks Chess; the check counts books only |
  | 4 | Low | b04 #s-paused, #s-recov; sample-sheet.md:114 | paused frames dated now, but a failed renewal cannot exist before 12 Jan |
  All seven m3 findings closed on render at 1440 and 390; independent replay gives 4 + 38 = 42 and matches every dated frame; checks pass from / and /tmp (188/0, bad 0, 16/16); 7 extra mutations all caught; tokens clean; INDEX exact.
  ```
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: filed from `p3-06-direction-2-money-admin-screens.m3-sample-ripple`'s round-1 PASS (5 Medium, 2 Low).
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: written by a ui-designer agent, for review. In-repo checks: check_sample 188/188, check2 bad 0, mutate.py 16/16 caught. Known gap: A10 Growing vegetables record (1 Dec) shows today's balance (undated frames).
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: PASS; findings 1-4 filed as `p3-06-direction-2-money-admin-screens.m5-gathered`.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 1)
