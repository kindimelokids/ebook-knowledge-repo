---
id: p1-14-payments-follow-ups
title: Close the Medium and Low gaps left in the payments research
phase: 1
agent: researcher
status: review
modules: []
depends_on: []
repo: knowledge-repo
severity: Medium
source: review of p1-06-research-payments-india rounds 1 and 2, 2026-12-19
created: 2026-12-19
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T09:13:08+0530
branch: card/p1-14-payments-follow-ups
---

# p1-14-payments-follow-ups — Close the Medium and Low gaps left in the payments research

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`research/payments-india.md` had smaller gaps left after both rounds of its review. Closing them
**before `p1-07` verifies the file** saves verifying the same clusters twice.

## Acceptance criteria

- [x] AC1 — C8.1 is marked as our reading, not as something RBI says: the cited page covers
      recurring payments and does not mention one-time ones.
- [x] AC2 — C3.3 adds the papers marked mandatory for a company: a board resolution or power
      of attorney, the beneficial owner declaration, and everyone holding more than 10%.
- [x] AC3 — C7.5 adds Stripe's payment advice for export payouts, which Standard Chartered
      Bank emails.
- [x] AC4 — C2.2 lists every exclusion (prepaid cards, Diners, EMI) and says that Razorpay may
      withdraw the offer if credit cards pass 90% of volume.
- [x] AC5 — C5.5 gives the ₹1,00,000 limit for certain business categories.
- [x] AC6 — C7.3 says that Stripe's account-opening page lists an Import Export Code for
      foreign payments without the exception for services that its India page gives (found by
      the author).
- [x] AC7 — C2.1 and C2.4 say that Razorpay's price page differs by reader: a browser shows
      settlement fees behind a tab, while an automated reader may get a text version without
      them and with other RuPay and corporate rates. C2.1 also gives the EMI rate.
- [x] AC8 — C1.3 says that Razorpay's FAQ contradicts its main page on bank transfers.
- [x] AC9 — C3.6 lists the Import Export Code and RBI purpose code that Stripe asks for when
      taking foreign payments.
- [x] AC10 — The PayPal open question cites Razorpay's PayPal page for its claim on rates.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/research/payments-india.md` | the file to correct |
| the `p1-06-research-payments-india` card, in `board/review/` or `board/done/` | §Review holds the verdict |

## Out of scope

- Opening an account, choosing a provider, and tax or legal advice.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-research.md`'s checklist on 2026-12-20, 0 items fixed.

## Review

**What changed, per criterion**

| AC | Change | Checked by |
|---|---|---|
| 1 | C8.1 marks the one-time conclusion as our reading, not RBI's words | Searched the RBI page: "one-time" appears only for mandate registration |
| 2 | C3.3 adds the board resolution or power of attorney, the beneficial-owner declaration and holders above 10% | Read the Private/Public Limited table |
| 3 | C7.5 adds the payment advice from Standard Chartered Bank | Read "Monthly payment advice for export transactions" |
| 4 | C2.2 lists every exclusion, one use per PAN or bank account, and the 90% rule | Read the offer terms in the blog |
| 5 | C5.5 gives ₹1,00,000 and names the categories | Read the FAQ and the list of category codes |
| 6 | C7.3 notes that the account page gives no exception for services | Read both Stripe pages |
| 7 | C2.1 and C2.4 describe the text version and its different rates; C2.1 gives the EMI rates, which the sources disagree on, with a new open question | Fetched the price page both ways and compared |
| 8 | C1.3 notes the FAQ contradiction | Read the FAQ: "No. Currently, we only support international payments made using cards" |
| 9 | C3.6 lists the Import Export Code and purpose code | Read the account page |
| 10 | The PayPal open question quotes and links Razorpay's PayPal page | Read the page |

- Reviewer agent: `reviewer-research`
- Round 1: pending
- Round 2: pending (must be a **fresh** reviewer)

## Handoff log

- 2026-12-19 s-Prashants-MacBook-Pro-312bee73: filed from rounds 1 and 2 of p1-06.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: closed all 10 criteria; every link in the file returned 200. Next: independent review by `reviewer-research`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to review/. all 10 criteria closed; ready for round 1
