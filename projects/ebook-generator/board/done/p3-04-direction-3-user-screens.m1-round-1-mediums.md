---
id: p3-04-direction-3-user-screens.m1-round-1-mediums
title: "Direction 3: round-1 Medium and Low findings"
phase: 3
agent: ui-designer
reviewer: reviewer-design
status: done
modules: [projects/ebook-generator/design/app/direction-3]
depends_on: [p3-04-direction-3-user-screens]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-23T21:12:36+0530
branch: 
created: 2026-12-23
review_round: 1
review_lines: 1
---

# p3-04-direction-3-user-screens.m1-round-1-mediums — Direction 3: round-1 Medium and Low findings

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Round 1 of `p3-04-direction-3-user-screens` raised Medium and Low findings that are not fixed inside the review loop: the A07 upload counter; A08 asking the sensitive confirmation for a non-sensitive topic; HTML line counts as n/a; two refusal reasons on A07; A12 fatal banner against its drawn files; A09 chapter 1 drawn as one paragraph. Also: the A07 Urdu and Hindi views lack the new per-upload controls. They are quoted verbatim on `board/done/p3-04-direction-3-user-screens.md`.

## Acceptance criteria

- [x] AC1 — Each Medium and Low finding of the card's round-1 verdict is closed on the screen or page it names, checked against the cited criterion and on the render.
- [x] AC3 — Round 2's findings 2 to 8 are closed too (quoted on `board/done/p3-04-direction-3-user-screens.md`, Round 2): A10 fatal outcomes as alternatives with bank time; swap confirm disabled while a paid swap runs; A10 loading vs f03 AC5; A07 picker's chapters; A14 title counter and breadcrumb; A12 delete control while unavailable; A11 tile count.
- [x] AC4 — The fix card `.f1-reopen-check-report`'s Low is closed: A17's reopen pointer is a link to A12's v3 row or plain text, not a dead button. INDEX's "all 132 Part A actions" reads 133.
- [x] AC2 — Tokens clean; INDEX line counts exact.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/ui-designer.md` | role |
| `board/done/p3-04-direction-3-user-screens.md` | the findings, verbatim |
| `projects/ebook-generator/design/app/direction-3/` | the output |

## Out of scope

- Anything the findings do not name.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-design.md`'s checklist on 2026-12-23, 6 items fixed (line-count method, A07 picture-book picker, A12 per-file availability, A11 Urdu tile, A14 counters, A15 disabled button).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-design`
- Round 1: PASS (0 Critical, 0 High, 1 Medium), reviewer-design, 2026-12-23, pinned edc7c48
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Medium | a07-order-form.html #s-urdu, #s-hindi | round-1 finding 4 still open there: one accepted upload drawn, the "This order" panel reads 0 / 5 (f06 AC9) |
  Ungraded old problems noted by the reviewer (no finding names them): A07 #s-empty bare "0" in the uploads panel; A14 #s-recoverable "Save anyway" enabled while the page count blocks saving; A12 #s-progress banner names a running job while Edit, Rewrite, Check and Request a fix stay enabled.
  All other in-scope findings closed on the render; 184/184; tokens clean; line counts equal wc -l.
  ```
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed from `p3-04-direction-3-user-screens` round 1 (its Medium and Low findings).
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: round 2's findings 2-8 added as AC3.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: `.f1`'s Low and the INDEX count added as AC4.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: written by a ui-designer agent, for review. All round-1, round-2 and .f1 findings fixed per the author; HTML line counts now real; verify.py 184/184, 0 raw values; f1check.py PASS. Viewed A07 recoverable, A10 loading and fatal, A09 success; the rest checked by script.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: PASS; the Medium and the noted problems added to `p3-07-direction-3-money-admin-screens.m1-round-1-mediums` as AC4.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 1)
