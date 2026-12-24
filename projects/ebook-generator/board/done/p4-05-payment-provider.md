---
id: p4-05-payment-provider
title: "ADR: the payment provider for an individual seller in India and abroad"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: done
modules: [projects/ebook-generator/adr/0001-payment-provider.md, projects/ebook-generator/adr/INDEX.md]
depends_on: []
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-23T22:30:44+0530
branch: 
created: 2026-12-23
review_round: 2
review_lines: 1
---

# p4-05-payment-provider — ADR: the payment provider for an individual seller in India and abroad

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

R5 and research rows 31-38. The owner sells as an individual (2026-12-23). This decides the provider for one-time payments, credit packs and the monthly plan, in India and abroad.

## Acceptance criteria

- [x] AC1 — `adr/0001-payment-provider.md` (template `factory/templates/adr.md`) states one implementable decision for Indian payments (UPI, cards, recurring) and one for foreign cards, for an individual seller.
- [x] AC2 — Rejected alternatives each have a concrete reason and a change-our-mind trigger (a registered company, a Stripe invitation).
- [x] AC3 — Every fee and rule is sourced (URL, date) or tagged UNVERIFIED with a Revisit-when; the rows that need Razorpay, PayPal, a lawyer or an accountant are listed as open questions for the owner, worded so they can be sent.
- [ ] AC4 (split: `p4-05-payment-provider.f1-card-retry-status-time`) — What the spec's flows need from the provider (feature-09, feature-10) is checked against it, criterion by criterion; a gap is a finding, not a silent change.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF: individual seller, core first, current usage limit |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited, KICKOFF §9 risks, the open questions this card settles |
| `projects/ebook-generator/research/payments-india.md` | the claims |
| `projects/ebook-generator/specs/features/feature-09-payments.md` | what payments must do |
| `projects/ebook-generator/specs/features/feature-10-fixes-refunds.md` | refunds |

## Out of scope

- Opening any account; any payment.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist on 2026-12-24, 4 items fixed (no-measurement statement and re-measure trigger, open-risks list, no earlier ADR stated, modules narrowed to payments).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: FAIL (0 Critical, 2 High, 3 Medium, 3 Low), reviewer-architecture, 2026-12-24, pinned 11884cb
  ```
  VERDICT: FAIL
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | High | adr/0001:146 | f09 AC24 (retry daily, up to 3) marked Meets for INR; the Recurring Payments cards FAQ (E22's page) allows a card retry only every 36 hours and charges 36 h after the pre-debit notice; no F-finding |
  | 2 | High | adr/0001:37-39, 136 | debit raised ~26 h before day D lands on the cycle's last day for UPI; integrate page (E21/E23) says that fails, and NPCI allows one debit per cycle; neither raised as finding or Razorpay question |
  | 3 | Medium | adr/0001:231, 180, 117 | E22 quotes only "24 hours"; the page also says 36 h; A5 cites a 36 h drawback the chosen route shares |
  | 4 | Medium | adr/0001:45-46 vs 53-54, 62 | Decision 4 settles the reserve balance (F5 a) while Findings say the owner decides and OQ2 asks the amount |
  | 5 | Medium | adr/0001:28-49 | several separable decisions in one ADR (recurring mechanism, refunds, reserve) |
  | 6 | Low | adr/0001:79, 158, 179 | RQ2 asks about a Razorpay fee on PayPal that E15's page answers (none) |
  | 7 | Low | adr/0001:84-85 | RQ6 asks how to cancel a token; E31's page documents it |
  | 8 | Low | adr/0001:149-151 | spec fit omits f10 AC21 and AC23 (app-only) |
  20 evidence rows checked against live pages; individuals accepted with PAN KYC; individuals must use PayPal; UPI ₹15,000 cap; INDEX exact; no TBD. Card's Files to load named feature-09-payments.md; the file is feature-09-payments.md.
  ```
Fixes before round 2:

| # | Finding | Fix | Reproduced? | Verified by |
|---|---|---|---|---|
| 1 | High: f09 AC24 daily retries marked Meets | Row now Gap F6; F6 gives the owner three options (3 retries 36 h apart, 2 retries in 3 days, no auto retry); E22 quotes the 36-hour rule | yes, cards FAQ re-read 2026-12-24 | the quoted wording in E22 |
| 2 | High: debit ~26 h before day D lands on the cycle's last day; one UPI debit per cycle | Decision 2 states only the page's rules and sets no debit day; RQ7 asks Razorpay how the cycle is counted and four timing points; F7 covers month-end renewals; no card builds renewals before RQ7 is answered | yes, integrate page re-read | new E32 quotes it |
| sweep | other Meets rows | AC10, AC25 conditional on RQ7(e); AC14 timing 24-36 h; AC20 cites error fields; F2 reworded; the rest re-checked | | |

- Round 2: FAIL (0 Critical, 1 High, 2 Medium, 1 Low), reviewer-architecture, 2026-12-24, pinned 66e5c65
  ```
  VERDICT: FAIL
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | High | adr/0001:67 (F6), 64 (F2), 93-97 (RQ7), 244 (E22) | F6's retry timings assume status at 36 h; the cards FAQ says a card charge takes 36 to 72 h to reach authorized, plus a working day (E24); with no new debit before a terminal status (E32), retries can be ~72 h apart, so option (b) "two retries in 3 days" breaks in live mode; RQ7 never asks |
  | 2 | Medium | adr/0001:185-186, 193, 267-268 | debit timing to be measured in test mode, which E32's page says does not enforce the UPI 24 h window and must not be used to benchmark |
  | 3 | Medium | adr/0001:150, 37-38, 65 | AC14 "no earlier than 24 h after notice" marked Meets, but cards and eMandate debit faster; F3(b) offers eMandate |
  | 4 | Low | adr/0001:153, 242 | AC19 cites E20 (timing), not the integrate page's amount rule (max_amount) |
  Round-1 Highs closed as written; 15 Meets rows checked; INDEX exact; no TBD.
  ```

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed by the Phase 4 plan (`board/HANDOFF.md` §Next action), started beside the Phase 3 gate by the owner's speed-up decision of 2026-12-23.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: wrote `adr/0001-payment-provider.md` (proposed; 254 lines) and `adr/INDEX.md`. Decision: one Razorpay account; INR by Razorpay (Orders + Standard Checkout; the plan on Recurring Payments, app-scheduled); USD by PayPal linked to Razorpay, one-time only. Findings F1–F5 for the owner (F1: no USD plan for an individual; F5: refunds need a reserve balance); questions OQ1–LQ1 ready to send. Pre-flight against `reviewer-architecture.md` §ADR card done 2026-12-24, 4 items fixed. Not carded yet: follow-ups for `p4-01` (payments module), `p4-11` (fees), a Razorpay/PayPal test card once the owner has an account.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: written by a architect agent, for review. Status proposed until the owner accepts it at the Phase 4 gate. Follow-ups (payments test card once the owner has an account) to be filed after review.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to in-progress/. round 1 FAIL: fix the 2 Highs
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: round-1 Highs fixed in `adr/0001-payment-provider.md` (now 268 lines; `adr/INDEX.md` count updated). Re-read the cards FAQ and the integrate page: AC24 is now gap F6 (card retries only every 36 h; UPI one debit per cycle); Decision 2 no longer sets "26 h before"; it states the cycle rules and leaves the debit day to RQ7 (how the cycle is counted, failed UPI debits, cards, the 24 h vs 36 h timing, the authorisation amount) and gap F7 (AC11 month-end renewals). The sweep also changed AC10, AC14, AC20 and AC25 and the F2 wording; new evidence row E32. The Mediums on `.m1` are left as they were.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 2). round-1 fixes made; round 2 next

## Review — round 2 outcome: SPLIT

VERDICT: FAIL (round 2). The surviving finding(s) were moved to their own
cards with fresh review loops. This card's remaining scope passed and is
closed — it is **not** parked.

| Surviving finding | Fix card |
|---|---|
| card-retry-status-time | `p4-05-payment-provider.f1-card-retry-status-time` |

See standards/review-loop.md#the-split.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: round 2 FAIL; split into 1 fix card(s). Remaining scope closed, not parked.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to done/. round 2 split into 1 fix card(s)
