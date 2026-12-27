---
id: p1-23-correct-payments
title: Correct the 7 claims on payments that the verification did not bear out
phase: 1
agent: researcher
status: done
modules: []
depends_on: [p1-07-verification-pass]
repo: knowledge-repo
severity: High
source: p1-07-verification-pass, findings against p1-06-research-payments-india, 2026-12-21
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-21T00:19:10+0530
branch: 
created: 2026-12-21
review_round: 1
review_lines: 1
---

# p1-23-correct-payments — Correct the 7 claims on payments that the verification did not bear out

## INDEX
1. [Goal](#goal)
2. [Findings](#findings) — what to correct
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Goal

`research/payments-india.md` says what its sources say in C1.3, C2.2, C4.3, C4.4, C6.5, C7.4, C7.6. Until then a spec has to cite
`research/verification-payments-india.md`, which lists the part that holds, and not the claim itself.

## Findings

Filed against `p1-06-research-payments-india`. The evidence is in the row of each claim in `research/verification-payments-india.md`.

| Claim | Severity | Verdict | What does not hold | Concrete failure |
|---|---|---|---|---|
| C1.3 | High | PARTIAL | An individual "must integrate PayPal"; bank transfer is only listed beside it, not as an alternative. "Only for registered businesses" is our inference from two tabs | A seller without a registered business would plan on bank transfer alone |
| C2.2 | High | PARTIAL | For new merchants only: closed to anybody who "transacted on Razorpay before 1 July 2026" | The cost of the first 90 days would be planned at 0% for an account that cannot have it |
| C4.3 | High | PARTIAL | The first payment always needs AFA, whatever the amount | A free trial would assume that the first charge goes through without the customer |
| C4.4 | High | PARTIAL | Others may keep the last four digits and the issuer's name only "for transaction tracking and / or reconciliation" | A spec that stores the last four digits for another use would break the rule |
| C6.5 | High | PARTIAL | UPI arbitration costs ₹500 + GST **and** ₹3,000 + GST, not one or the other | The cost of a lost UPI dispute would be planned too low |
| C7.4 | High | PARTIAL | The HS code depends on "your business requirements"; only the Import Export Code is tied to the purpose code | The list of papers for onboarding would tie the HS code to the wrong thing |
| C7.6 | High | PARTIAL | A reserve can take the whole payment, and payments above a higher ceiling are declined, not held | Cash flow and failed foreign sales would both be underrated |

Not a verdict, but seen in the same pass and in no claim: in a browser, the International tab of
https://razorpay.com/pricing/ adds "+FX charges" to the 3% fee, "Subject to market rates and commissions
from our banking and network partners". C2.3 is the place for it.

## Acceptance criteria

- [x] AC1 — Each claim in the table says only what its source says, with the missing condition added, or carries
      an `UNVERIFIED` tag, or is marked as our own reading.
- [x] AC2 — No claim id changes. Every other place in the file that repeats a corrected part agrees with it.
- [x] AC3 — A fresh `research-verifier` checked each changed claim by the skill's method. It is not run by the
      session that made the change. The row in `research/verification-payments-india.md` shows the new verdict.
- [x] AC4 — The counts and findings in `research/verification-log.md` and in the row file match the new rows.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/researcher.md` | role |
| `factory/skills/research-with-verification/SKILL.md` | how claims are written and verified |
| `research/payments-india.md` (C1, C2, C4, C6, C7) | the claims to correct |
| `research/verification-payments-india.md` | what holds, what does not, and the quotes |
| `research/verification-log.md` | the prompt for a verifier, and the counts to update |

## Out of scope

- Claims that the row file lists as `PARTIAL` without a finding. They may be put right on the way, under AC3 and AC4.
- New research, and any decision or recommendation.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-research.md`'s checklist on 2026-12-21, 0 items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

**What changed, per criterion**

| AC | Change | Checked by |
|---|---|---|
| 1 | C1.3 PayPal is a must for individuals; what it means for cards is marked as our reading. C2.2 new merchants only. C2.3 the FX charges, and C2.7 points to them. C4.3 the first payment. C4.4 the purpose. C6.5 both fees. C7.4 who is asked for the Import Export Code. C7.6 the whole payment, and the ceiling | Razorpay's pages and RBI's direction; the FX charges from the passage that the verification session copied in a browser |
| 2 | The answers to questions 2, 3 and 5 under "Answers in brief", the note on conversion fees in C7 and the open question on them. No claim id changed | Searched the file for each corrected fact |
| 3 | Fresh `research-verifier` agents, run by the session `s-Prashants-MacBook-Pro-2bf63931`, which wrote none of the claims. C7.4 was reworded once more and checked a third time. It stays `PARTIAL`, without a finding: new users meet the question when they turn on international payments, not while signing up; the row says what holds | `research/verification-payments-india.md`, and the second check in `verification-log.md` |
| 4 | The same session updated the rows, the counts and the findings | Counted the rows of the file and compared them with both |

- Reviewer agent: `reviewer-research`
- Round 1: 2026-12-21, independent `reviewer-research` agent

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|---|---|---|---|
| 1 | Medium | research/payments-india.md:55 | C2.2 says only "GST still applies". The blog adds "calculated on the standard 2% rate" | A plan for the first 90 days takes GST on a 0% fee as zero; the real cost is 0.36% of sales, at most about ₹1,800 under the ₹5 lakh cap |

Notes: all four criteria hold. Every cited page fetched apart from the International tab of the price page, judged from the passage in the row. C2.7 recomputed: 2.36 and 3.54. C7.4 is rightly `PARTIAL` without a finding: no list of papers changes because of where the question appears. 50 ids, unchanged; counted 42 / 8 / 0 / 0, as the row file and the log say.
Not checked: who authored the commit with the last rewording; which pages the verifiers opened.
```

Leftovers: The finding is carried by `p1-27-colour-gst-and-back-matter`.
- Round 2: pending

## Handoff log

- 2026-12-21 s-Prashants-MacBook-Pro-2bf63931: filed from the verification pass, `p1-07`.
- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: corrected the claims; the second check was run by the session `s-Prashants-MacBook-Pro-2bf63931`. Next: independent review by `reviewer-research`.
- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 1). all criteria closed
- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: released to done/. round 1 PASS
