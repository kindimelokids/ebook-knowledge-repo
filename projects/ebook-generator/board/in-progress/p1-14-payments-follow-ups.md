---
id: p1-14-payments-follow-ups
title: Close the Medium and Low gaps left in the payments research
phase: 1
agent: researcher
status: in-progress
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

- [ ] AC1 — C8.1 is marked as our reading, not as something RBI says: the cited page covers
      recurring payments and does not mention one-time ones.
- [ ] AC2 — C3.3 adds the papers marked mandatory for a company: a board resolution or power
      of attorney, the beneficial owner declaration, and everyone holding more than 10%.
- [ ] AC3 — C7.5 adds Stripe's payment advice for export payouts, which Standard Chartered
      Bank emails.
- [ ] AC4 — C2.2 lists every exclusion (prepaid cards, Diners, EMI) and says that Razorpay may
      withdraw the offer if credit cards pass 90% of volume.
- [ ] AC5 — C5.5 gives the ₹1,00,000 limit for certain business categories.
- [ ] AC6 — C7.3 says that Stripe's account-opening page lists an Import Export Code for
      foreign payments without the exception for services that its India page gives (found by
      the author).
- [ ] AC7 — C2.1 and C2.4 say that Razorpay's price page differs by reader: a browser shows
      settlement fees behind a tab, while an automated reader may get a text version without
      them and with other RuPay and corporate rates. C2.1 also gives the EMI rate.
- [ ] AC8 — C1.3 says that Razorpay's FAQ contradicts its main page on bank transfers.
- [ ] AC9 — C3.6 lists the Import Export Code and RBI purpose code that Stripe asks for when
      taking foreign payments.
- [ ] AC10 — The PayPal open question cites Razorpay's PayPal page for its claim on rates.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/research/payments-india.md` | the file to correct |
| the `p1-06-research-payments-india` card, in `board/review/` or `board/done/` | §Review holds the verdict |

## Out of scope

- Opening an account, choosing a provider, and tax or legal advice.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-research.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-research`
- Round 1: pending
- Round 2: pending (must be a **fresh** reviewer)

## Handoff log

- 2026-12-19 s-Prashants-MacBook-Pro-312bee73: filed from rounds 1 and 2 of p1-06.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
