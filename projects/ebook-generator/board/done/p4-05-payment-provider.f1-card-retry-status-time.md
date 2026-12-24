---
id: p4-05-payment-provider.f1-card-retry-status-time
title: Fix surviving finding — card-retry-status-time
phase: 4
agent: architect
status: done
modules: [projects/ebook-generator/adr/0001-payment-provider.md, projects/ebook-generator/adr/INDEX.md]
depends_on: []
repo: knowledge-repo
severity: High
parent: p4-05-payment-provider
depth: 1
source: review of p4-05-payment-provider round 2, 2026-12-24
created: 2026-12-24
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-24T10:27:11+0530
branch: 
review_round: 2
review_lines: 1
---

# p4-05-payment-provider.f1-card-retry-status-time — fix surviving finding: card-retry-status-time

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

Paste the reviewer's row and its concrete failure from `p4-05-payment-provider`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

> adr/0001-payment-provider.md:67 (F6), 64 (F2), 93-97 (RQ7), 244 (E22) | F6 works out its retry timings from "a renewal that fails 36 hours after it was raised", and gives "up to about 1.5, 3 and 4.5 days" and options (a) "about 4.5 days" and (b) "keep 3 days: two retries". E22's own page (cards FAQ) also says: "In the case of cards, the status update takes 36 to 72 hours." Round 1's F2 quoted that; the fix removed it. F6 also leaves out the extra working day that F2 itself cites (E24). The ADR's own rule says no new debit on a token before a terminal status (E32), so retries can be up to about 72 h apart, not 36. RQ7 (d) asks only "24 or 36", so Razorpay is never asked about this.

## Reproduction

```sh
Read https://razorpay.com/docs/payments/recurring-payments/cards/faqs.md (the created-to-authorized question), then adr/0001 F6, E22, E24, E32 and RQ7(d)
```

Observed 2026-12-24: F6's options assume a failed card renewal is known 36 h after it is raised; the page gives 36 to 72 h, and no retry may start before a terminal status

## Acceptance criteria

- [x] AC1 — Given the input in the reproduction, when it is run, then the defect
      is gone — shown by that same reproduction now producing F6's timings and options computed with 36-72 h to a terminal status plus E24's working day, the 72 h quote back in E22, and RQ7 asking Razorpay when a failed card debit reaches a terminal status.
- [x] AC2 — The **class** is addressed, not only this instance: state where else
      this shape occurs and what was found.
- [x] AC3 — A regression check fails without the fix.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| projects/ebook-generator/adr/0001-payment-provider.md | the defect |
| `projects/ebook-generator/board/done/p4-05-payment-provider.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist (two kinds: name both) on 2026-12-24, 0 items fixed (none).

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: FAIL (0 Critical, 1 High, 1 Medium, 2 Low), reviewer-architecture, 2026-12-24, pinned 5db7b83
  ```
  VERDICT: FAIL
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | High | card AC3; adr/0001:68 | the regression check greps "36 to 72 hours" anywhere; it never appears in F6, so restoring the old F6 still passes |
  | 2 | Medium | adr/0001:161, 65, 68 | the 36-72 h figure is for created-to-authorized (success); AC23, F2, F6 apply it to failures as fact without citing RQ7 (f) as the open question |
  | 3 | Low | adr/0001:69 vs 65 | F7 says results 1.5 to 4 days after D; a UPI result can come at about D+1 |
  | 4 | Low | adr/0001:259, 99-101 | RQ7 (f) never asks whether a card failure can come sooner than 36 h ("typically faster") |
  F6 arithmetic re-done and matches; no option promises what its worst case breaks; class rows consistent; scope clean; INDEX exact.
  ```
Fixes before round 2:

| # | Finding | Fix | Reproduced? | Verified by |
|---|---|---|---|---|
| 1 | High: the regression check does not fail when F6's old arithmetic returns | New check on the F6 row only: `grep '^| F6 |' adr/0001-payment-provider.md | grep -c '72 hours'` must print 1 and `... | grep -c 'two retries'` must print 0 | yes: the old check passes with 66e5c65's F6 restored | on 66e5c65 the new check prints 0 and 1 (fails); at HEAD 1 and 0 (passes) |

- Round 2: PASS (0 Critical, 0 High, 1 Medium, 0 Low), reviewer-architecture, 2026-12-24, pinned 8b07ba9
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Medium | card check; adr/0001:68 | the F6 check's "72 hours" half is also met by option (b)'s "0, 36 and 72 hours"; deleting the 36-72 h status sentence, restoring "36 hours apart over 4.5 days", restoring the old gap text with new options, or "2 retries" all still pass |
  The check fails on 66e5c65 and on its F6 row; passes at HEAD. AC1 and AC2 hold (F6 arithmetic re-done: 1.5/3/4.5 and 4/8/12 days; (b) worst one retry by 96 h). Round 2 touched only the card.
  ```

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: created by split.sh from p4-05-payment-provider round 2 (depth 1).
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: fixed in `adr/0001-payment-provider.md` (273 lines; `adr/INDEX.md` count updated). E22 quotes the cards FAQ again: "the status update takes 36 to 72 hours". F6 is recomputed with 36-72 h plus E24's working day (best and worst case per option): old (b) "two retries in 3 days" is replaced by "at most three, none raised after day 3" (three at best, one at worst). RQ7 (f) asks when a failed card debit becomes final and whether a retry may start before. The same class was checked in F2, F7, AC14 (unchanged), AC23 and AC25, and in Decision 2, Open risks and E32.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: written by a architect agent, for review. Class (AC2): every timing that depends on when a debit's status is known re-checked (F2, F7, AC23, AC25, AC14, Decision 2, Open risks). Regression check (AC3): grep -c '36 to 72 hours' adr/0001-payment-provider.md gives 0 on 66e5c65 and >0 now; F6's table gives best and worst case per option.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to in-progress/. round 1 FAIL: the regression check
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: AC3's regression check replaced by the F6-row check in the Fixes table; the ADR is unchanged.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 2). round-1 fixes made; round 2 next
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: round 2 PASS; the Medium added to `p4-05-payment-provider.m1-round-1-mediums` as AC5. Parent `p4-05-payment-provider` AC4 is closed by this card.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 2)
