---
id: p3-06-direction-2-money-admin-screens.f1-rewrite-window-failure
title: "Direction 2: a failed rewrite-window fix on B09 (F10.07)"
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
claimed_at: 2026-12-23T21:14:40+0530
branch: 
review_round: 1
review_lines: 1
---

# p3-06-direction-2-money-admin-screens.f1-rewrite-window-failure — fix surviving finding: rewrite-window-failure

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

> | 1 | High | b09-fix-progress-and-result.html:255 #s-fatal, #s-fatalm | The round-1 fix removed the only rewrite-window wording, and nothing replaced it. F10.07 covers f10 AC20–AC27, and screens-part-b B09 Fatal includes "a rewrite's credits only for its own window" (AC25–AC27). Both failure panels now give only the book's price back: 18 credits, or ₹ 149 with the bank time. Neither draws a failed rewrite-window fix. | B08 #s-progress draws a rewrite-window request ("Chapter 2: tips, can be fixed until 27 Dec"). If that fix fails, the screen has no outcome to show. The only failure panels drawn say "The 18 credits you paid for this book are back", which is wrong under AC25: only the rewrite's credits return, never the book's price. A build that follows the mockup tells this user the wrong amount, or shows them nothing. |

## Reproduction

```sh
grep -c 'own window' projects/ebook-generator/design/app/direction-2/b09-fix-progress-and-result.html   # 0
# and read B09 #s-fatal, #s-fatalm: only the book's price comes back
```

Observed 2026-12-23: no B09 Fatal outcome for a failed rewrite-window fix; both panels return the book's price.

## Acceptance criteria

- [x] AC1 — Given the input in the reproduction, when it is run, then the defect
      is gone — shown by that same reproduction now producing B09 Fatal drawing three alternatives: a failed book-window fix (the book's price, as paid, with bank time for money) and a failed rewrite-window fix (that rewrite's credits only, never the book's price), each worded as f10 AC20-AC27 word them.
- [x] AC2 — The **class** is addressed, not only this instance: state where else
      this shape occurs and what was found.
- [x] AC3 — A regression check fails without the fix.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/design/app/direction-2/` | the defect |
| `projects/ebook-generator/specs/features/feature-10-fixes-refunds.md` | AC20-AC27 |
| `projects/ebook-generator/board/done/p3-06-direction-2-money-admin-screens.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-design.md`'s checklist (two kinds: the app-screen checklist and this fix card's AC1-AC3) on 2026-12-23, 1 item fixed (#s-fatalr's action line named no action; now F10.07).

## Review

- Reviewer agent: `reviewer-design`
- Round 1: PASS (0 Critical, 0 High, 1 Medium, 2 Low), reviewer-design, 2026-12-23, pinned 85ac235
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Medium | b09 #s-fatalr | alternative C's sample book (Weekend sourdough) had its book window open at the request per B08/B09, so the sample reproduces the window confusion (f10 A4, AC23) |
  | 2 | Low | b09 #s-fatalm | B's caption still says "one or the other, never both" |
  | 3 | Low | b09 #s-fatalr | user-facing text cites "f10 AC25", "(f10 AC26, AC27)" |
  AC1-AC3 met: C returns only the rewrite's credits, never the book's price (AC25-AC27); A and B unchanged; check_rw.sh FAIL on the old B09, PASS on the new; 184 actions; line counts exact.
  ```
- Round 2: pending — fresh

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: created by split.sh from p3-06-direction-2-money-admin-screens round 2 (depth 1).
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: fixed by direction 2's ui-designer. B09 adds #s-fatalr, alternative C: a failed rewrite-window fix returns that rewrite's credits only, never the book's price (f10 AC25-AC27), tagged F10.07; A and B unchanged; captions say one of A, B or C. AC2 sweep: B09 and B15 outcomes checked, no other window confusion. Regression check: /private/tmp/claude-501/s/379745701382/scratchpad/p3tmp/p3-03-direction-2/check_rw.sh (FAIL on the old B09, PASS now; re-run by the orchestrator). check2.py 184/184.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: PASS; findings added to `.m1-round-1-mediums` as AC4.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 1)
