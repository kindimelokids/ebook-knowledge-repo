---
id: p2-12-feature-11-admin
title: "Feature file 11: Run the app from the admin view"
phase: 2
agent: spec-writer
status: done
modules: []
depends_on: [p2-01-spec, p2-14-spec-leftovers, p2-16-spec-leftovers-2, p2-17-spec-leftovers-3, p2-18-spec-leftovers-4, p2-19-spec-leftovers-5]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-6c0b6972
claimed_at: 2026-12-22T10:39:03+0530
branch: 
created: 2026-12-22
review_round: 2
review_lines: 1
---

# p2-12-feature-11-admin — Feature file 11: Run the app from the admin view

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`specs/features/feature-11-admin.md` holds the acceptance criteria for flow F11 of `specs/SPEC.md`, so a
test-writer can write failing tests from it without asking anyone.

## Acceptance criteria

- [ ] AC1 (split to `p2-12-feature-11-admin.f1-rewrite-credits-twice`: a rewrite's credits can be returned twice) — The file follows `factory/templates/feature.md`, and covers every step, success state and failure
      mode of F11 in SPEC.md, and every requirement (R-id) and NFR that F11 names.
- [x] AC2 — Every criterion is `Given / when / then` and observable; at least one is an error path.
- [x] AC3 — Every criterion traces to SPEC.md's R-ids, KICKOFF, a citable research claim, or an owner answer with
      its date. Anything SPEC.md leaves open is asked of the owner (`spec-interview`), never guessed; no `TBD`.
- [x] AC4 — No implementation choice. SPEC.md and `specs/INDEX.md` are not edited here (`p2-15` does it).
      A gap SPEC.md leaves is asked of the owner and recorded on this card for `p2-15` to carry into SPEC.md.

### What changed, per criterion

| AC | Change | Checked by |
|---|---|---|
| AC1 | `specs/features/feature-11-admin.md` (236 lines after round-1 fixes, INDEX first) from `factory/templates/feature.md`: AC1-AC31 cover F11's trigger, its four steps (prices; seeing users, books, payments, costs, overdue orders and fixes, R36 findings; credits, refunds, fixes; disclaimer wording), its success (a change applies to later orders, the price seen is charged) and its failure mode (anyone but the admin refused), and R7, R8, R12, R13, R15, R22-R24, R36, R40 and N1, N4, N7 | Read F11 in SPEC.md line by line against the AC groups |
| AC2 | Every AC is Given / when / then; 9 are marked error paths (AC1-AC3, AC7, AC12, AC21, AC25, AC27, AC30) | `grep -c 'Given'` and read each |
| AC3 | Traceability table: every AC to SPEC flow/step, R-ids, `payments-india` C6.1/C6.4 (both CONFIRMED), owner 2026-12-22 (Q1-Q11), or an assumption A1-A8 with its source. 11 questions asked with AskUserQuestion; no TBD | `grep -i tbd` finds nothing; Open questions table all answered |
| AC4 | No library, schema or API named; SPEC.md, TRACEABILITY.md, specs/INDEX.md untouched; owner answers listed below for p2-15 | `git diff --stat` shows only the feature file and this card |

### Fixes before round 2

| Finding | Reproduced? | Change | Verified by |
|---|---|---|---|
| 1 High: a refunded book could be paid back again by a failed fix | Yes: AC25 blocked only a second admin refund; AC26 returned "what was paid" for any book | AC25: a refunded book can still be fixed, but a fix that ends unfixed returns nothing, and the user is told; AC26 points to it (owner-delegated, Q13) | Read AC23, AC25, AC26 together: no path pays a book twice |
| 2 High: new disclaimer wording reached later versions of older books, against F11 Success | Yes: AC29 named "a user's edit or a fix" of any book made after the change | AC29, AC31: a book keeps the wording in force when it was ordered, in every later version; A6 now rests only on C2 (owner-delegated, Q14) | `grep -n 'when that book was ordered\|when the\s*book was ordered'`; read SPEC.md:180 |
| 3 High: the admin-action history was new scope, traced to nothing | Yes: AC32 and A8 cited only R7 | AC32 and A8 removed; AC4, the states table, Data in/out and the trace table no longer name a history; Out of scope records it as not in F11 | `grep -n 'AC32\|A8\|history'` finds only the out-of-scope line |
| 4 High: "every price > 0" was a choice stated as an assumption | Yes: A2 | A2 removed; AC7 records it as owner-delegated 2026-12-22 (Q12), naming the free sign-up credits (AC11) and grants (AC20) as the ways to give free books | Read AC7, the Open questions table and the trace row |

Findings 5-10 (Medium, Low) are filed as cards `p2-12-feature-11-admin.m1-…` to `.m6-…` in `board/todo/`.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `factory/templates/feature.md` | the shape |
| `specs/SPEC.md` | F11, its R-ids, NFRs and constraints |
| `specs/TRACEABILITY.md` | the R-ids the flow cites, with their sources |
| `KICKOFF.md` §3, §6 | settled decisions the criteria trace to |

## Out of scope

- Other flows' feature files; prices as numbers (Phase 4).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-22, 2 items fixed (AC17 said "accepted"
      for a fix, which is requested; "watch lists" was an undefined term, now the overdue and findings lists).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: FAIL (reviewer-spec, pinned copy at 4b3b28d; 4 High, 5 Medium, 1 Low)

```
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | feature-11-admin.md:107-122 | Nothing stops a book being paid back twice: AC25 blocks only a second admin refund; AC26 lets the admin fix "a delivered version of any book" and a failed fix returns "what was paid", with no exclusion of an already-refunded book | Admin refunds a ₹200 book on day 2 (user keeps it); on day 20 an admin fix fails; AC26 refunds ₹200 again. Same for an F10 fix after an admin refund |
| 2 | High | feature-11-admin.md:131-134, 157 (AC29, A6) | New disclaimer wording applies to every later version of old books; SPEC F11 Success says a change applies to orders placed after it, and A6 cites that line. More than one real answer; not asked | Longer Tamil wording; a user's typo fix on last month's book gains a page, falls outside N to N+2, F7/R28 refuses the edit; SPEC-based and file-based tests contradict |
| 3 | High | feature-11-admin.md:142-144, 159, 234 (AC32, A8); AC4:43-45 | Admin-action history is new scope not in F11, traced only to "R7; A8"; "nothing removes an entry" clashes with R14/F1 deletion | After account deletion the history still shows the user's email and refunded book |
| 4 | High | feature-11-admin.md:55-56, 153 (AC7, A2) | A2 / AC7 refuse a zero price: whether a tier, pack or plan may be free is a choice with more than one answer, stated as an assumption | Owner sets Basic to ₹0/$0 for a launch week; AC7 refuses |
| 5 | Medium | feature-11-admin.md:57-64 (AC8, AC9) | "Charged the price they saw" has no counterpart for packs and plans | Pack raised from ₹99 to ₹149 during checkout: tests disagree |
| 6 | Medium | feature-11-admin.md:63-64 (AC10) | Withdrawing a plan carries Q4 (price/allowance change) to stopping a plan; ending subscriptions is another real answer | Subscribers of a withdrawn plan renew indefinitely |
| 7 | Medium | feature-11-admin.md:104-110, 155-156 (A4, A5, AC22, AC23) | A4 "whole numbers" not in the glossary cited; A5 covers only AC22; AC23 silent on refunded plan-allowance credits' expiry | Allowance credits refunded on the 30th: vanish at reset or never expire? |
| 8 | Medium | feature-11-admin.md:118-122 (AC26) | "returned as F10 and F3 say" ambiguous after 7 days, where F10 returns open-window rewrite credits, not the book's price (R41, R50) | Admin fix of a day-8 rewrite fails on day 10: price back, or rewrite credits? |
| 9 | Medium | feature-11-admin.md:229 (AC24 trace) | C6.4 (refund to original method unless payer asks) cited for a credits refund the payer did not ask for; tension unrecorded | A credits refund is taken as RBI-compliant; never reaches the Phase 4 lawyer review |
| 10 | Low | feature-11-admin.md:128-130 (AC28) | "none is made by translating another" is not observable | A tester cannot pass or fail it |

Notes: Read F11 against SPEC (roles, F3, F9, F10, N1, N4, N7, C2, C6-C8, Left to Phase 4, glossary), TRACEABILITY, KICKOFF §3 §6, payments-india C6.1, C6.4 (CONFIRMED), the template. 235 lines, INDEX first, no TBD, no implementation choice; every F11 step, success, failure mode, R7/R13/R23/R36, N1/N4/N7 covered; error paths present.
Owner answers treated as given; option wording not checked. Finding 4 is the weakest High (graded High under the unasked-choice rule). Feature-02's price-hold rule left out of scope.
```

- Round 2: FAIL (fresh reviewer-spec, pinned copy at 5b3af80; 1 High, 1 Medium, 1 Low)

```
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | feature-11-admin.md:106-108, 117-126 (AC22, AC25, AC26) | The round-1 finding-1 fix stops a book being paid back twice, but not a rewrite's credits. AC25 refuses an admin return of credits already returned (AC22) in one direction only. After an admin return, a failed fix through the rewrite's own 7-day window still returns those credits under F10/R41/R50. AC25's "returns nothing" and AC26's "unless" cover only a refunded book, so Q13's "nothing is paid twice" does not hold | Day 10: 5-credit rewrite of chapter 3. Day 11: the admin returns the 5 credits (AC22). Day 12, after the book's 7 days: a fix of chapter 3 within the rewrite's window fails. F10/R50 returns the 5 credits again: 10 credits for a 5-credit rewrite |
| 2 | Medium | feature-11-admin.md:117-121 (AC25) vs SPEC.md:215 (N4) | AC25: a fix of a refunded book that ends unfixed returns nothing; N4 still says every fix ends delivered or refunded. When p2-15 carries Q13 into SPEC, N4 must count this case as ended | Phase 7's N4 forced-failure check counts it as a failure; N4's test and AC25's disagree |
| 3 | Low | board/review/p2-12-feature-11-admin.md:50, 135-136 | The card's AC3 evidence row still says "Q1-Q11, or an assumption A1-A8" (A2, A8 removed; Q12-Q14 added); two handoff-log lines sit between answers 11 and 12 | p2-15 stops at the log lines and misses delegated answers 12-14 |

Notes: Every requested input was read; each round-1 High was checked against the file, not the fix table. Fixes 2, 3 and 4 hold with no new Critical/High. Fix 1 holds for books in all four directions (F3, F10, admin refund, AC24) but leaves the rewrite-credit path open (finding 1).
Answers 12-14 are recorded as owner-delegated in AC7, AC25, AC29, the Open questions table and the card, distinguishable from 1-11. 236 lines, INDEX first, no TBD, no implementation choice; every F11 step, success, failure mode, R7, R13, R23, R36, N1, N4, N7 covered; error paths present.
Findings 5-10 (cards m1-m6) not raised again, none worse. Feature-02's price-hold rule and the owner's choices not graded.
```


## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: filed by `p2-01-spec` (AC5).
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: load list and AC4 changed by `p2-14` (round 1 finding 13 of `p2-01`).
- 2026-12-22 s-Prashants-MacBook-Pro-6c0b6972: claimed.
- 2026-12-22 s-Prashants-MacBook-Pro-6c0b6972: 11 questions asked of the owner; feature file written; pre-flight done.

### Owner answers for p2-15

All owner 2026-12-22, asked by this card; SPEC.md F11 and TRACEABILITY.md (R23 or new R-ids) should carry them.

1. An admin refund outside F10 returns exactly one book's cost (its credits, or its per-book payment), at any time; the user keeps the book (AC23).
2. An admin-triggered fix, even after the book's 7 days, follows F10: if the book cannot be fixed, what was paid returns automatically (AC26).
3. Credits the admin grants never expire, and the user is told the amount and the admin's note (AC20).
4. A change to a plan's price or allowance applies to new subscriptions only; existing subscribers keep their terms until they cancel (AC9).
5. The admin sets each topic's disclaimer wording in each of the nine languages (27 texts); a book uses its language's; never machine-translated (AC28).
6. The admin sets every price in rupees and in dollars, separately (AC5).
7. The admin's own orders, rewrites and checks are free (no credits, no payment, no free-preview limit); their cost is recorded (AC19).
8. An R36 finding in a confirmed-not book is shown to the admin only; no action is offered; the user's choice stands (AC18).
9. A book's cost in the admin view is every AI, image and rendering cost tied to it (preview, attempts, fixes, rewrites, checks), per item and totalled, next to what the user paid (AC16).
10. A per-book payment the provider can no longer refund is returned as credits (what the book would cost in credits that day), the user told why (AC24).
11. The admin may open any version of any user's book and download its files, read-only (AC14).
- 2026-12-22 s-Prashants-MacBook-Pro-6c0b6972: released to review/ (round 1). AC1: F11 steps, success, failure, R-ids and NFRs covered by AC1-AC32; AC2: G/W/T, 9 error paths; AC3: every AC traced, 11 owner answers, no TBD; AC4: no implementation, SPEC untouched, answers listed for p2-15
- 2026-12-22 s-Prashants-MacBook-Pro-6c0b6972: released to in-progress/. round 1 FAIL: 4 High to fix
12. (delegated) Every price (per book, pack, plan) is greater than zero (AC7). Weighed: zero allowed for promotions, against > 0. Recommended > 0 because the free sign-up credits (AC11) already give every new visitor free books and grants (AC20) reach anyone, while a zero-priced tier or plan would let anyone order books that cost up to ₹10 each to make (N1) without limit. owner-delegated 2026-12-22.
13. (delegated) A book already refunded may still be fixed (by the admin, or by the user under F10), but a fix of it that ends unfixed returns nothing, and the user is told it was already refunded (AC25, AC26). Weighed: refunded books cannot be fixed at all, against fixable with no second refund. Recommended the second: the user keeps the book (Q1), so a fix still helps them, and nothing is paid twice. owner-delegated 2026-12-22.
14. (delegated) A book keeps the disclaimer wording in force when it was ordered, in every later version (rewrite, edit, fix); a wording change reaches only books ordered after it (AC29, AC31). Weighed: against every new version taking the current wording. Recommended order-date wording: it is what SPEC F11 Success says ("applies to orders placed after it"), and a longer wording could push a user's own edit outside N to N+2 pages, which F7/R28 would then refuse. owner-delegated 2026-12-22.
- 2026-12-22 s-Prashants-MacBook-Pro-6c0b6972: round 1 FAIL (4 High). Fixed all four; 12-14 above decided by the owner's delegation of 2026-12-22 (relayed by the coordinating session); Mediums and Low filed as .m1-.m6.
- 2026-12-22 s-Prashants-MacBook-Pro-6c0b6972: released to review/ (round 2). round-1 Highs 1-4 fixed: no double refund, order-date disclaimer wording, history removed, price > 0 delegated

## Review — round 2 outcome: SPLIT

VERDICT: FAIL (round 2). The surviving finding(s) were moved to their own
cards with fresh review loops. This card's remaining scope passed and is
closed — it is **not** parked.

| Surviving finding | Fix card |
|---|---|
| rewrite-credits-twice | `p2-12-feature-11-admin.f1-rewrite-credits-twice` |

See standards/review-loop.md#the-split.
- 2026-12-22 s-Prashants-MacBook-Pro-6c0b6972: round 2 FAIL; split into 1 fix card(s). Remaining scope closed, not parked.
- 2026-12-22 s-Prashants-MacBook-Pro-6c0b6972: round 2 FAIL (1 High, a rewrite's credits returned twice): split to `.f1-rewrite-credits-twice`; Medium 2 and Low 3 filed as `.m7-n4-refunded-fix` and `.m8-card-record`. Closing with the scope that passed.
- 2026-12-22 s-Prashants-MacBook-Pro-6c0b6972: released to done/. round 2 split into 1 fix card(s)
