---
id: p1-06-research-payments-india
title: Research payment providers for India plus international
phase: 1
agent: researcher
status: done
modules: []
depends_on: []
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-19T23:04:00+0530
branch: card/p1-06-research-payments-india
created: 2026-12-19
---

# p1-06-research-payments-india — Research payment providers for India plus international

## INDEX
1. [Goal](#goal)
2. [Questions to answer](#questions-to-answer)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Goal

KICKOFF §9 risk 5: find out, with sources, which provider can take money from Indian and international customers for a digital product sold by an Indian seller, and what each one requires.

## Questions to answer

1. Razorpay and Stripe: availability for an Indian entity, supported currencies, settlement, and documented fees per transaction type.
2. What does each require for onboarding (entity type, GST, website/policy pages)?
3. What are the compliance requirements for recurring billing and for stored cards in India? Cite the regulator or the provider's doc.
4. How are refunds, chargebacks, and failed renewals handled, and what does each cost?
5. What is required for international cards specifically (3DS, export documentation, currency conversion fees)?
6. What is the documented path for a credits/tier model rather than subscriptions?

## Acceptance criteria

- [x] AC1 — `projects/ebook-generator/research/payments-india.md` exists, opens with a priority-sorted INDEX, and is ≤300 lines (split by question if longer).
- [x] AC2 — Every claim carries a source URL **and** a retrieval date, or a visible `UNVERIFIED` tag with a note on how it could be verified.
- [x] AC3 — Claims are grouped into clusters of 3–7 with stable ids (`C1.1`…), so one verifier can check one cluster independently.
- [x] AC4 — Each question above is answered, or explicitly listed under "Open questions / needs measurement" with the prototype that would settle it.
- [x] AC5 — Vendor promises are labelled separately from observed behaviour, and the file contains **no recommendations** — facts only.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/researcher.md` | role |
| `factory/skills/research-with-verification/SKILL.md` | method |
| `factory/standards/index-first.md` | document shape |
| `projects/ebook-generator/research/INDEX.md` | what already exists; do not duplicate |
| `KICKOFF.md` §9, §10 | the open risks and the reference links |

## Out of scope

- Choosing the provider → Phase 4 ADR.
- Our tier prices → Phase 4 cost model.
- Tax advice. Record requirements as stated by sources; flag anything needing a professional as `UNVERIFIED`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-research.md`'s checklist on 2026-12-19, 0 items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-research`
- Round 1: 2026-12-19, independent `reviewer-research` agent

```
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Critical | payments-india.md:133 (C8.2), :96 (C5.5), :107 (C6.3), :150 | The file presents Stripe UPI as usable by us. The cited page, docs.stripe.com/payments/upi.md, lists the account countries that can take UPI, and India is not among them (APAC is only AU and SG). Stripe's support page "Supported payment methods, currencies and businesses for Stripe accounts in India" says: "We don't support local payment methods for businesses in India, such as UPI, Netbanking". C8.2 and C5.5 are rated High with no caveat. Line 150 asks only what UPI costs, not whether we can have it. | A spec or ADR plans ₹1–₹1,00,000 UPI credit packs, or UPI renewals, on an Indian Stripe account. That account cannot take UPI, so the provider comparison rests on a false premise. |
| 2 | High | payments-india.md:147, :25 | Line 147 says "Not stated on the pages read" about unregistered individuals taking foreign payments on Razorpay. The answer is on razorpay.com/docs/payments/international-payments.md, which C1.4 and C7.2 cite. It says "If you are an eligible registered business with a valid website, you can accept international payments made using:" and "If you are an individual, such as a freelancer, you must integrate PayPal to accept international payments." Brief line 25 contrasts "Razorpay accepts unregistered individuals; Stripe's export terms do not", which compares Razorpay's general sign-up with Stripe's export rule. | The owner chooses to sell as an unregistered individual on Razorpay, expecting foreign card sales. The provider's page sends individuals to PayPal. |
| 3 | High | payments-india.md:57 (C2.4) | "Same-day settlement 0.15–0.20%; instant settlement 0.20–0.30%" is not on the only cited page. In three fetches of razorpay.com/pricing, none of those figures and no "same-day" text were found. The instant settlement line reads "Optional add-on with separate pricing. Contact sales or check your dashboard." Razorpay's instant settlement doc also gives no rate. The 0.9% recurring and 0.2% no-code parts are supported. | The cost model uses settlement fees that the cited source does not publish, marked High confidence. |
| 4 | High | payments-india.md:54 (C2.1), :24 | Razorpay's two cited pages contradict each other, and the file does not say so. **RuPay credit card on UPI:** the pricing page says 2%, the blog 2.15%. **Corporate cards:** pricing page 2.15%, blog 3%. **Domestic Amex/Diners:** pricing page 2%, blog 3%. C2.1 states 2.15% for RuPay as settled at High confidence, and leaves out the corporate and Amex/Diners rates. | Margins are computed at 2% for a domestic Amex or corporate card that may cost 3%, and nobody knows to ask Razorpay. |
| 5 | High | payments-india.md:62-75 (C3), :25 | Question 2 is only half answered for Stripe, and the gap is not listed as open, which breaks AC4. No claim covers Stripe's identity and bank papers or whether it needs GST. Brief line 25 gives the GST answer for Razorpay only. Stripe publishes this at support.stripe.com/questions/how-can-i-open-a-stripe-account-in-india: PAN, an INR bank account, a website URL, and GST number as optional. It also says simple partnerships are not supported. | The Phase 4 provider decision cannot compare onboarding. A partnership could be formed that Stripe will not accept. |
| 6 | Medium | payments-india.md:132 (C8.1), :29 | The reading is reasonable: the RBI text applies to "processing of recurring transactions". But the page never mentions one-time purchases. The row is Kind `Regulator` and does not say it is our inference, and the brief states it flatly ("which need no e-mandate"). Only the Medium confidence hints at this. | A reader cites RBI as having said one-time packs are exempt. |
| 7 | Medium | payments-india.md:68 (C3.3) | The company paper list reads as complete but omits items the cited page marks `Mandatory`: a Board Resolution or Power of Attorney, and an Ultimate Beneficial Owner declaration. It also omits declaring holders of more than 10%. | A company applies without a board resolution and KYC stalls. |
| 8 | Medium | payments-india.md:29, :128-135 | The brief says "Both document one-time payments", but C8 has no Razorpay claim for this. The only Stripe claim is C8.2, which fails under finding 1. | Question 6 has no checkable claim behind it for either provider. |
| 9 | Medium | payments-india.md:121 (C7.5) | Proof of foreign receipts is covered for Razorpay only. Stripe's cited India page says Standard Chartered Bank emails a payment advice for each export payout. | The question 5 comparison suggests Stripe gives no export proof. |
| 10 | Medium | payments-india.md:55 (C2.2) | The promotion row omits exclusions (Diners, prepaid cards, EMI). It also omits that Razorpay may withdraw the offer and charge standard fees retrospectively if credit cards exceed 90% of volume. | A launch budget at 0% is billed back later. |
| 11 | Low | payments-india.md:96 (C5.5) | The cited Razorpay FAQ also says certain merchant categories have a ₹1,00,000 UPI limit. | No failure scenario identified for our category. |

Notes:
- Opened every source URL cited in C1–C8 except `llms.txt`, plus four Stripe support pages, Stripe's UPI Checkout guide and Razorpay's instant settlement doc.
- Supported by their pages: C1.1, C1.3–C1.7, C2.3, C2.5, C2.6, C3.1, C3.2, C3.4–C3.7, C4.1–C4.6, C5.1–C5.4, C6.1, C6.2, C6.4–C6.7, C7.1–C7.7, C8.3, C8.4. C2.7's arithmetic is right.
- Structure passes: 50 claims in clusters of 4–7, priority-sorted index, 163 lines, no recommendations. The `INDEX.md` rows are accurate.
- Limits: most pages came back as a model's extract. razorpay.com/pricing may serve browsers a different version, so check findings 3 and 4 there before editing.
- Not checked: the last 260 characters of the RBI prepaid page and the tail of Stripe's payouts page.
```

**Fixes after round 1** (Critical and High only)

| Finding | Reproduced? | Change | Verified by |
|---|---|---|---|
| 1 | Yes: Stripe's support page says so, and its UPI page leaves India out | New C1.5; Stripe UPI removed from C5.5, C6.3, C8.2, the brief and the open questions. C8.2 now sources one-time payments for both, which also answers finding 8 | Read both Stripe pages in full |
| 2 | Yes: Razorpay sends individuals to PayPal or bank transfer | C1.3, the brief and the open questions corrected | Read the "Individuals" tab in the document |
| 3 | **No.** The fees are on the cited page, behind its "Settlements" tab | Figures kept; C2.4 and C6.2 name the tab to open | Opened the page in a browser and found the fee table in the collapsed "Settlements" section; three plain fetches show it too |
| 4 | **Partly.** RuPay on UPI is 2.15% on both pages. The 3% for Amex, Diners and corporate cards is only in the blog and was missing | C2.1 adds it, says the price page gives no separate online rate, and drops to Medium; listed as open | Read both pages; the price page's own 3% row is for QR and shop terminals |
| 5 | Yes: Stripe publishes its document list | New C3.6 and C3.7, GST added to C3.4; website needs merged into C3.5 | Read both Stripe support pages in full |

Findings 6, 7, 9, 10 and 11 are in `p1-14-payments-follow-ups`.

- Round 2: 2026-12-20, independent `reviewer-research` agent

```
VERDICT: PASS

Zero Critical, zero High.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | payments-india.md:57 (C2.4) | The cited URL serves different content to different clients, and the file does not say so. My fetches of `/pricing/`, `/pricing` and `/pricing/?tab=settlements` returned a "Machine-readable pricing reference". It has no 0.15%, 0.20% or 0.30%, and no same-day settlement. It says "Instant Settlement: Optional add-on with separate pricing. Contact sales or check your dashboard." The row is rated High confidence. | A p1-07 verifier using WebFetch marks the settlement part CONTRADICTED or UNSOURCED, and round 1's dispute is repeated. A cost model that uses the figure does not know that Razorpay's other version declines to state it. |
| 2 | Medium | payments-india.md:54 (C2.1), :150 | Two statements about the price page do not match what I was served. (a) RuPay credit card on UPI "is 2.15% on both pages": the machine-readable version says 2%, the blog says 2.15%. (b) The price page "names corporate cards without a separate online rate": the machine-readable version says 2.15%. A third, undated variant at `/pricing/index.html` has a Standard Plan footnote charging 3% for Diners, Amex, international, EMI and corporate cards. C2.1 does not mention EMI. | A domestic EMI sale is costed at 2% when Razorpay may charge 3%. A verifier cannot confirm "both pages". The Amex, Diners and corporate risk is already flagged (Medium confidence, open question), so this is not High. |
| 3 | Medium | payments-india.md:44 (C1.3), :25 | C1.3 offers individuals "PayPal or international bank transfer". The main page's Individuals tab supports that. The FAQ that C1.3 also cites answers "No" to wire transfers and says only overseas card payments are supported. C1.4 flags a disagreement between these same two pages on currencies, but C1.3 does not flag this one. | An individual seller plans on bank transfer as a settled route while one of the cited pages says it is unavailable. |
| 4 | Medium | payments-india.md:71 (C3.6) | The cited Stripe page lists an IEC code and an RBI purpose code among the papers for anyone taking international payments, for both proprietors and companies. C3.6 omits both. p1-14 AC6 covers only C7.3. | A reader using C3.6 as the paper list applies without an IEC. C7.3 partly covers this, so it is contained. |
| 5 | Low | payments-india.md:147 | "Razorpay says PayPal sets the rates (C1.3)" is not in C1.3's text. My extracts of C1.3's three cited pages showed no statement on PayPal rates. | No failure scenario identified: the row is an open question either way. |

Round 1 Critical and High findings:
- 1 (Stripe UPI), 2 (individuals), 5 (Stripe onboarding): resolved. Nothing left implies an Indian seller can have Stripe UPI.
- 3 (settlement fees): not upheld as High; treated as a limit of the fetch, which receives a version "optimised for LLM ingestion". The reviewer had no browser and could not confirm the figures.
- 4 (Amex, Diners, corporate): resolved for the purpose of the finding; what remains is finding 2.

Notes:
- p1-14 items: none graded too low. Findings 1 to 5 above can be added to p1-14, ideally before p1-07.
- Not re-checked this round: C1.2, C1.6, C2.3, C3.1 to C3.3, C4.4, C4.5, C5.1, C5.2, C6.1, C6.4, C6.7, C7.2, C7.4 to C7.7. Round 1 reported these as supported, apart from its own Medium notes on C3.3 and C7.5.
- Limits: many pages came back as a model's extract. The last 35,094 characters of Stripe's payouts page and the last 260 of RBI 12156 were not read.
```


## Handoff log

- 2026-12-19 phase-0-setup: card created.
- 2026-12-19 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-19 s-Prashants-MacBook-Pro-312bee73: wrote research/payments-india.md (50 claims, C1–C8) and its INDEX rows. Next: round 1 by `reviewer-research`. Next: independent review by `reviewer-research`.
- 2026-12-19 s-Prashants-MacBook-Pro-312bee73: released to review/. ready for round 1
- 2026-12-19 s-Prashants-MacBook-Pro-312bee73: released to in-progress/. round 1 FAIL: fixing one Critical and four High findings
- 2026-12-19 s-Prashants-MacBook-Pro-312bee73: fixed the Critical and High findings that held up; finding 3 was not reproduced and 4 only in part. The rest are in p1-14. Next: round 2 by a fresh `reviewer-research`.
- 2026-12-19 s-Prashants-MacBook-Pro-312bee73: released to review/. round 1 Critical and High findings fixed; ready for round 2
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to done/. round 2 PASS
