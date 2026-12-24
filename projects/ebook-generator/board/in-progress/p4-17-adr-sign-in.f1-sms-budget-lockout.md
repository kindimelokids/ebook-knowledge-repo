---
id: p4-17-adr-sign-in.f1-sms-budget-lockout
title: Fix surviving finding — sms-budget-lockout
phase: 4
agent: architect
status: in-progress
modules: [projects/ebook-generator/adr/0007-sign-in.md]
depends_on: []
repo: knowledge-repo
severity: High
parent: p4-17-adr-sign-in
depth: 1
source: review of p4-17-adr-sign-in round 2, 2026-12-24
created: 2026-12-24
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-24T15:14:06+0530
branch: 
review_round: 1
review_lines: 1
---

# p4-17-adr-sign-in.f1-sms-budget-lockout — fix surviving finding: sms-budget-lockout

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

Paste the reviewer's row and its concrete failure from `p4-17-adr-sign-in`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

> | 1 | High | adr/0007-sign-in.md:121, :124-126 | L4 is a ₹300 a day budget shared by every user, for any text priced above ₹5. That is about 4 texts a day. Row L4 says "AC8 stays true for normal use", and the fallback offers Google and the email link. But f01 AC9 says a phone-code account is "reached only by its phone number", so neither fallback reaches it. The ADR also leaves the country allow-list to the owner because it "changes f01 AC8", yet this cap changes AC8 the same way, and the author decided it alone. L5 does the same to every phone account, though only after about 3,390 texts. | One person, by hand and inside L1-L3, asks for 4 codes for one Pakistani number within a few minutes (4 × ₹72.9 = ₹291.6). For the rest of the IST day, no phone-only user in the UK, UAE, Saudi Arabia, Nepal, Bangladesh or Pakistan can sign in. Google or the email link would create a different, empty account (AC9), so their books and credits are out of reach. With no attacker at all, two users in the Gulf who each ask for a resend use up the budget the same way. Round 1's money risk is closed (pumping is bounded in rupees), but the fix breaks AC8 and AC11 for real users without saying so. |

## Reproduction

```sh
Walk, on paper, against adr/0007-sign-in.md §Limits (L1-L5) and f01 AC8, AC9, AC11:
1. One requester, inside L1-L3, asks 4 codes for one +92 number (4 x ₹72.9).
2. Another phone-only user at +971 then asks for a sign-in code the same IST day.
3. Read what L4 does to request 2, and what the fallback offers that account.
```

Observed 2026-12-24 at 173512b: request 2 is refused until midnight IST; the fallback (Google, email link) cannot reach a phone-code account (AC9), so the user is locked out of their books and credits.

## Acceptance criteria

- [x] AC1 — Given the input in the reproduction, when it is run, then the defect
      is gone — shown by that same reproduction now showing request 2 succeeds (or a refusal the spec allows and the owner has decided), while total SMS spend under abuse stays bounded and stated.
- [x] AC2 — The **class** is addressed, not only this instance: state where else
      this shape occurs and what was found.
- [x] AC3 — A regression check fails without the fix.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/adr/0007-sign-in.md` | the defect (§Limits, A1, Revisit) |
| `factory/agents/architect.md` | role |
| `factory/agents/reviewer-architecture.md` | the ADR checklist |
| `projects/ebook-generator/specs/features/feature-01-accounts.md` | AC8, AC9, AC11 |
| `projects/ebook-generator/adr/0008-email-and-sms.md` | prices, OQ3 (allow-list) |
| `projects/ebook-generator/board/done/p4-17-adr-sign-in.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist (two kinds: the ADR card checklist and the cost model card checklist, for the spend arithmetic; module map, schema and prototype items n/a) on 2026-12-24, 3 items fixed (L5 raised above one requester's daily L2, OQ3 given the self-refusals, ₹72.9 tagged UNVERIFIED).

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: FAIL (0 Critical, 2 High, 2 Medium, 2 Low), reviewer-architecture, 2026-12-24, pinned 2251fda
  ```
  VERDICT: FAIL
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | High | 0007:117, :120-124, :236-242 | spend under abuse is unbounded: each L4 rupee on a new number buys up to 15 rupees a day of L5 spend once known; ceiling ₹1,000 + d x ₹15,000, not d x ₹4,374; no cap on known-number spend; one email, no owner action |
  | 2 | High | 0007:108-110, :128-132 (0008:44) | the sweep misses the shared prepaid MSG91 balance: finding 1 drains it, then every known number gets no code (AC8, AC11 broken for all) and AC17/AC28 texts fail |
  | 3 | Medium | account-deletion.md:27 vs 0007:115-118 | deletion table still treats L4/L5 as user-free and erases only L2; L5 and L3 rows keep the number |
  | 4 | Medium | 0007:123-124, :138, :290-291 | the ₹500 alert fires on normal traffic and is sent only on the first day, while A1/Revisit wait for it to fire twice |
  | 5 | Low | 0007:235-236 | OQ3 calls 0008's OQ3 "a country list"; "up to about ₹73" ignores two-credit wordings |
  | 6 | Low | adr/INDEX.md:11 | the 0007 row does not name OQ3 |
  AC1 instance walked (+971 known user now gets the code); AC3 greps fail on the parent pin and pass here; 300 lines, INDEX exact; consistent with 0006 and 0008 Decision 7.
  ```
- Round 2: pending — fresh

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: created by split.sh from p4-17-adr-sign-in round 2 (depth 1).
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9 (architect): fixed in `adr/0007-sign-in.md` §Limits (300 lines; INDEX row 300). Before (walk on the pre-fix copy): request 2 refused till midnight IST, fallback cannot reach the account. After: L2 per number and requester (5 a day), L3 and L4 count new numbers only, L5 15 a day per known number; request 2 (+971, known) is sent; a +971 sign-up after the budget is refused, which is OQ3 (i) for the owner. Spend: new numbers at most ₹1,000 a day (₹300 dear); known at most 15 × price each; at most ₹1,000 + d × 4 × ₹1,093.5 a day after d days, owner emailed above ₹500. AC2 sweep: L2, L3, the fallback offer, Better Auth's window, AC15. AC3 check: the L4 row must read `**New numbers only**` and be `known numbers are never counted or stopped`, L5 per known number, the rule line and OQ3 present, and the old 'When L4 or L5 is spent' sentence absent: FAIL on the pre-fix text, PASS now.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: written by a architect agent, for review. Limits redesigned: no shared limit stops a known number; remaining refusals are owner question OQ3. AC3 regression greps in the architect's report; 0007 at 300 lines.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to in-progress/. round 1 FAIL: fix the 2 Highs
