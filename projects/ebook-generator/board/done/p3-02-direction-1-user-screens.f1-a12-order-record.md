---
id: p3-02-direction-1-user-screens.f1-a12-order-record
title: "Direction 1: the order record on the book page (F2.29a)"
phase: 3
agent: ui-designer
status: done
modules: [projects/ebook-generator/design/app/direction-1]
depends_on: []
repo: knowledge-repo
severity: High
parent: p3-02-direction-1-user-screens
depth: 1
source: review of p3-02-direction-1-user-screens round 2, 2026-12-23
created: 2026-12-23
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-23T20:38:13+0530
branch: 
review_round: 1
review_lines: 1
---

# p3-02-direction-1-user-screens.f1-a12-order-record — fix surviving finding: a12-order-record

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

Paste the reviewer's row and its concrete failure from `p3-02-direction-1-user-screens`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

> | 1 | High | projects/ebook-generator/design/app/direction-1/a12-book-page.html:248 (all body markup is on this line; s6 Success, and every other A12 state); INDEX.md:79, 141 | Action F2.29a has no path. `screens-actions.md:85` gives it to A12: after delivery or a refund, see the order's record on the book. `screens-part-a.md:139` makes it part of A12 Success: topic, type, language, tier, pages, extras, reader level, the sensitive tick or confirmation, whether previewed and kept, and price paid (f02 AC29). A12 shows only "How-to guide · English · Standard · 96 pages" under the cover. There is no topic, extras, reader level, sensitive answer, preview status or price paid in any of its 7 states. The id is in no file. The INDEX claims "All 132 actions", but the list has 133 Part A rows, and F2.29a is not ticked. The card's own handoff log, written before the claim, says to draw f02 AC29's record "wherever the user sees one book, being made, delivered or refunded". | A user whose book was delivered, or refunded after delivery, has no screen that shows what they ordered and what they paid. A10 shows the record only while the book is being made or after an unmade order ended. A builder working from this mockup ships A12 without the record, and f02 AC29 fails for every delivered book. |

## Reproduction

```sh
grep -l 'F2.29a' projects/ebook-generator/design/app/direction-1/*.html   # no file
# and read A12 s6 Success: no topic, extras, level, sensitive answer, preview status or price paid
```

Observed 2026-12-23: no file carries F2.29a; A12 shows only type, language, tier and pages; INDEX ticks 132 of 133 Part A actions.

## Acceptance criteria

- [x] AC1 — Given the input in the reproduction, when it is run, then the defect
      is gone — shown by that same reproduction now producing A12 Success (and a refunded-book view) showing every f02 AC29 field, F2.29a in its action tag, and INDEX ticking all 133 Part A actions, confirmed by a script over screens-actions.md.
- [x] AC2 — The **class** is addressed, not only this instance: state where else
      this shape occurs and what was found.
- [x] AC3 — A regression check fails without the fix.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/design/app/direction-1/` (a12-book-page.html, INDEX.md) | the defect |
| `projects/ebook-generator/design/screens-actions.md`, `screens-part-a.md` | F2.29a and A12's states |
| `projects/ebook-generator/specs/features/feature-02-order.md` | AC29's fields |
| `projects/ebook-generator/board/done/p3-02-direction-1-user-screens.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-design.md`'s checklist (two kinds: the app-screen checklist and this fix card's AC1-AC3) on 2026-12-23, 1 item fixed (the coverage script's id pattern missed suffixed ids such as F2.29a).

## Review

- Reviewer agent: `reviewer-design`
- Round 1: PASS (0 Critical, 0 High, 1 Medium, 2 Low), reviewer-design, 2026-12-23, pinned 11a699c
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Medium | a12-book-page.html s6 (record s2-s7) | record says "Confirmed: not medical, legal or financial" while "About the checks" says a disclaimer page was added; f04 AC24/AC25 forbid that pair |
  | 2 | Low | a12 page header | the Carries line omits F2.29a |
  | 3 | Low | a12 s7 | "the same record" but price paid differs from s2-s6; tags F8.03 / f08 AC4, which are A11's |
  AC1-AC3 met: all ten f02 AC29 fields in s6 and s7; 133 Part A actions ticked; both checks exit 1 without F2.29a.
  ```
- Round 2: pending — fresh

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: created by split.sh from p3-02-direction-1-user-screens round 2 (depth 1).
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: fixed by direction 1's ui-designer. A12 shows the full f02 AC29 record in every state, plus a refunded-book view (s7, F2.29a and F8.03); INDEX ticks 133 Part A actions. Regression check: /private/tmp/claude-501/s/379745701382/scratchpad/p3tmp/p3-02/acts.py (exit 1 with F2.29a removed, exit 0 now; re-run by the orchestrator: exit 0). AC2 sweep: A10's record shows price paid only in credits (on .m1's AC4); A08 shows the record before acceptance without the sensitive and preview rows (AC29 covers accepted orders, judged acceptable); A11 leads to A10 or A12; no other screen shows an accepted order's record.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: PASS; findings added to `p3-02-direction-1-user-screens.m1-round-1-mediums` as AC5.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 1)
