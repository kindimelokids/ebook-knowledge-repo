# Verification — payments in India

> One row for each of the 50 claims in [payments-india.md](payments-india.md), checked by 8 separate agents, one per
> cluster. How the pass was run: [verification-log.md](verification-log.md). A spec may cite a claim that is
> `CONFIRMED`, or `PARTIAL` in the form that holds. Nothing else.

## INDEX
1. [What does not hold](#what-does-not-hold) — read it before you cite a `PARTIAL` claim
2. [Rows](#rows) — verdict and evidence per claim
3. [Notes](#notes) — limits of rows that passed

**Counts:** 38 `CONFIRMED` · 12 `PARTIAL` · 0 `CONTRADICTED` · 0 `UNSOURCED`. Findings filed: 7, in `p1-23-correct-payments`.

## What does not hold

**Finding** is the severity by the table in the research skill, or why there is none. "None" means: no spec would rely on the part that fails, or the claim says so itself, or it is tagged `UNVERIFIED`.

| Claim | Verdict | What does not hold | What holds | Finding |
|---|---|---|---|---|
| C1.3 | PARTIAL | An individual "must integrate PayPal"; bank transfer is only listed beside it, not as an alternative. "Only for registered businesses" is our inference from two tabs | Bank approval, no NGOs, the FAQ's contradiction | **High**: a seller without a registered business would plan on bank transfer alone |
| C2.2 | PARTIAL | For new merchants only: closed to anybody who "transacted on Razorpay before 1 July 2026" | 90 days or ₹5 lakh, GST, the ₹199 fee, exclusions, the 90% rule | **High**: the cost of the first 90 days would be planned at 0% for an account that cannot have it |
| C2.6 | PARTIAL | Tax is charged on "certain products and services", and by business or tax status too | 0.4% capped at ₹200, 0.7%, 0.4% per invoice | None: no sum uses it |
| C3.5 | PARTIAL | Razorpay asks for the page links of a website only; for an app it asks for the app address and test login | Everything for a website; Stripe's list | None: the product is a website |
| C4.2 | PARTIAL | Not before each debit that tops up FASTag or NCMC balances | 24 hours, sent by the issuer, with a way to opt out | None: the exception does not touch an ebook seller |
| C4.3 | PARTIAL | The first payment always needs AFA, whatever the amount | ₹15,000 without AFA for later payments; ₹1,00,000 for the three categories | **High**: a free trial would assume that the first charge goes through without the customer |
| C4.4 | PARTIAL | Others may keep the last four digits and the issuer's name only "for transaction tracking and / or reconciliation" | Who may store card data | **High**: a spec that stores the last four digits for another use would break the rule |
| C5.5 | PARTIAL | The ₹1,00,000 list also has MCC 6012, Financial Institutions | INR only, ₹15,000, the FAQ's other answer, no UPI from Stripe (C1.5) | None: the limit for an ebook seller, ₹15,000, holds |
| C6.5 | PARTIAL | UPI arbitration costs ₹500 + GST **and** ₹3,000 + GST, not one or the other | Every other fee and the 3 days | **High**: the cost of a lost UPI dispute would be planned too low |
| C7.4 | PARTIAL | The HS code depends on "your business requirements"; only the Import Export Code is tied to the purpose code | A purpose code is needed; P0802 for software | **High**: the list of papers for onboarding would tie the HS code to the wrong thing |
| C7.5 | PARTIAL | "Must be set first": the page says only that it is "important" to set it | The certificate, and Stripe's bank email | None: setting it first does no harm |
| C7.6 | PARTIAL | A reserve can take the whole payment, and payments above a higher ceiling are declined, not held | 60 days, or 90 without 3DS, as examples | **High**: cash flow and failed foreign sales would both be underrated |

## Rows

| Claim | Verdict | Verifier | Date | Evidence quote (≤25 words) |
|---|---|---|---|---|
| C1.1 | CONFIRMED | payments-india-C1 | 2026-12-20 | "Stripe is available by invite only in India." / "We currently only support a select number of businesses, with a focus on international expansion." |
| C1.2 | CONFIRMED | payments-india-C1 | 2026-12-20 | "This page lists the business types that Razorpay supports"; names include "LLP", "Partnership", "Private Limited", "Public Limited", "Sole Proprietorship", "Trust", "Society", "Individual/Unregistered Businesses" |
| C1.3 | PARTIAL | payments-india-C1 | 2026-12-20 | "If you are an individual, such as a freelancer, you must integrate PayPal to accept international payments." |
| C1.4 | CONFIRMED | payments-india-C1 | 2026-12-20 | "more than 160+ foreign currencies" / "more than 100 international currencies" / "135+ currencies on Visa and Mastercard, and INR or USD currencies on American Express" |
| C1.5 | CONFIRMED | payments-india-C1 | 2026-12-20 | "We don't support local payment methods for businesses in India, such as UPI, Netbanking, Buy-Now-Pay-Later"; Amex domestic: "Not available" |
| C1.6 | CONFIRMED | payments-india-C1 | 2026-12-20 | "The default settlement cycle for international payments is T+7 working days" / "The settlement cycle is subject to bank approval" |
| C1.7 | CONFIRMED | payments-india-C1 | 2026-12-20 | "Brazil and India: Payouts are always automatic and daily." / "2 business days for domestic charges - 5 business days for international charges" |
| C2.1 | CONFIRMED | payments-india-C2 | 2026-12-20 | Blog: "These premium international networks are charged at 3%, not 2%." Text version: "Corporate / Business Credit Cards", "2.15% platform fee" |
| C2.2 | PARTIAL | payments-india-C2 | 2026-12-20 | "New merchants who complete KYC and activate"; "Not available to merchants who transacted on Razorpay before 1 July 2026" |
| C2.3 | CONFIRMED | payments-india-C2 | 2026-12-20 | Blog: "3% of transaction value + GST". Product page: "Up to 3% per transaction" |
| C2.4 | CONFIRMED | payments-india-C2 | 2026-12-20 | Text version: "0.9% + Platform fees per transaction"; "What Is Included at No Extra Cost". Browser passage: "Same-day", "0.15–0.20%" |
| C2.5 | CONFIRMED | payments-india-C2 | 2026-12-20 | "for international cards with USD or other currency presentment" (4.3%); "if currency conversion is required" (+2%) |
| C2.6 | PARTIAL | payments-india-C2 | 2026-12-20 | "Stripe is required to charge tax on certain products and services."; "Tax is charged based on your location and your business or tax status" |
| C2.7 | CONFIRMED | payments-india-C2 | 2026-12-20 | Right, on C2.1 and C2.3: 100 × 2% × 1.18 = 2.36; × 3% = 3.54. "18% GST on the fee amount" |
| C3.1 | CONFIRMED | payments-india-C3 | 2026-12-20 | "Auto-fetched from CKYC. However, if CKYC fails, you must provide:" ... "Digilocker verification or" ... "Aadhaar/Photo id/Passport soft copies." |
| C3.2 | CONFIRMED | payments-india-C3 | 2026-12-20 | "MUST upload 2 from:" "MSME/UDYAM Certificate" "GST Certificate" "Shop & Establishment Certificate" "Import Export Code (IEC)" "Postpaid Mobile Bill" |
| C3.3 | CONFIRMED | payments-india-C3 | 2026-12-20 | "Mandatory Board Resolution (BR) or Power of Attorney (POA)" ... "Mandatory Declare all natural persons with >10% shareholding" |
| C3.4 | CONFIRMED | payments-india-C3 | 2026-12-20 | Razorpay: "If you have a GSTIN, you must upload your GST certificate." Stripe, under tax numbers: "(Optional)" "Goods and Services tax (GST) identification number" |
| C3.5 | PARTIAL | payments-india-C3 | 2026-12-20 | Website steps: "Provide the links for these pages: About us, Contact us, Pricing details". App steps: "Enter the App URL", with no page links |
| C3.6 | CONFIRMED | payments-india-C3 | 2026-12-20 | "Percent ownership, name, PAN, identity documents, date of birth and address of all individuals who own more than 10%" |
| C3.7 | CONFIRMED | payments-india-C3 | 2026-12-20 | "Sole Proprietorship, for both domestic and international payments" ... "Individuals for domestic payments only" ... "hold documentation as an Udyam registration" |
| C4.1 | CONFIRMED | payments-india-C4 | 2026-12-20 | "processing of recurring transactions, domestic or cross-border, using cards / PPI / UPI"; "These Directions shall be effective immediately." |
| C4.2 | PARTIAL | payments-india-C4 | 2026-12-20 | "at least 24 hours prior to the actual charge / debit"; "Pre-transaction notification is not required for e-mandates registered to auto-replenish balances of FASTag" |
| C4.3 | PARTIAL | payments-india-C4 | 2026-12-20 | "The first transaction under an e-mandate shall require AFA validation."; "may be authorised without AFA up to ₹15,000/- per transaction" |
| C4.4 | PARTIAL | payments-india-C4 | 2026-12-20 | "other than the card issuers and / or card networks"; "For transaction tracking and / or reconciliation purposes, entities can store limited data" |
| C4.5 | CONFIRMED | payments-india-C4 | 2026-12-20 | "only with explicit consent of the customer"; "shall not be obtained through pre-selected, default /automatic / forced options" |
| C4.6 | CONFIRMED | payments-india-C4 | 2026-12-20 | "The RBI guidelines apply only to domestic cards and not international cards." |
| C5.1 | CONFIRMED | payments-india-C5 | 2026-12-20 | "If the charge fails again, we automatically reattempt the charge two more times on T+2 and T+3 days, respectively." |
| C5.2 | CONFIRMED | payments-india-C5 | 2026-12-20 | "Invoices are generated for all billing cycles, but no auto-charge is attempted." / "the previous charges are not re-attempted" |
| C5.3 | CONFIRMED | payments-india-C5 | 2026-12-20 | "For India-issued cards, Stripe attempts each Subscription payment only once, regardless of your payment retry settings." |
| C5.4 | CONFIRMED | payments-india-C5 | 2026-12-20 | "Stripe waits 26 hours after receiving a payment request before attempting to charge the customer." |
| C5.5 | PARTIAL | payments-india-C5 | 2026-12-20 | "6012, Financial Institutions Merchandise and Services" (a row of the ₹1,00,000 table that the claim leaves out; comma replaces the cell divider) |
| C6.1 | CONFIRMED | payments-india-C6 | 2026-12-20 | "no processing fee" / "transaction fee and GST" ... "will not be reversed" / "3–5 working days" / "a further 5–7 working days" / "more than 6 months old" |
| C6.2 | CONFIRMED | payments-india-C6 | 2026-12-20 | "Upto ₹1,000", "₹7.99"; "₹1,000 - ₹25,000", "₹11.99"; "Above ₹25,000", "₹14.99" (supplied passage; my own fetch of the page gave the same three prices) |
| C6.3 | CONFIRMED | payments-india-C6 | 2026-12-20 | "The payment processing and currency conversion costs from the original transaction are not returned." / "including cards, there are no costs for issuing a refund" |
| C6.4 | CONFIRMED | payments-india-C6 | 2026-12-20 | "All refunds shall be made to the original method of payment, unless specifically instructed by the payer to credit the refund to an alternate mode" |
| C6.5 | PARTIAL | payments-india-C6 | 2026-12-20 | "Arbitration acceptance/NRP fee of INR 500 + GST, and PRD fee of INR 3,000 + GST per arbitration" |
| C6.6 | CONFIRMED | payments-india-C6 | 2026-12-20 | "for each dispute you receive" / "respond to manually" / "You get this amount back for won disputes." / "30%" "of the disputed amount" |
| C6.7 | CONFIRMED | payments-india-C6 | 2026-12-20 | "Usually within 120 days of payment" / "Usually 7 – 21 days after the dispute opens" / "Usually 60 – 75 days after you send evidence" |
| C7.1 | CONFIRMED | payments-india-C7 | 2026-12-20 | "International card payments require 2-factor authentication using 3D Secure (3DS)." / "When selling to international customers, 3D Secure isn't mandatory" |
| C7.2 | CONFIRMED | payments-india-C7 | 2026-12-20 | "Razorpay supports 3D Secure 2.0" / "can either accept or reject your request" / "Razorpay does not take the responsibility and the liability lies with the seller." |
| C7.3 | CONFIRMED | payments-india-C7 | 2026-12-20 | "can only have a single transaction purpose code"; "providing an IEC is optional, unless"; support page: "IEC code from DGFT" |
| C7.4 | PARTIAL | payments-india-C7 | 2026-12-21 | "Based on your business requirements, you also need to provide your HS Code or IEC Code." |
| C7.5 | PARTIAL | payments-india-C7 | 2026-12-21 | "It is important to update your Purpose code to generate FIRS Certificates." / SCB: "the same day your export payout is processed" |
| C7.6 | PARTIAL | payments-india-C7 | 2026-12-20 | "either a percentage of each payment in scope, for example 30%, or the whole payment" / "We decline any payment above your ceiling" |
| C7.7 | CONFIRMED | payments-india-C7 | 2026-12-20 | "Superior was earlier called Chargeback Shield." / "covers fraud chargebacks on your international card payments" / "Optional chargeback protection: Additional 1% (approx. total 4%)" |
| C8.1 | CONFIRMED | payments-india-C8 | 2026-12-20 | "processing of recurring transactions, domestic or cross-border, using cards / PPI / UPI" |
| C8.2 | CONFIRMED | payments-india-C8 | 2026-12-20 | Razorpay: "Single successful payment bound to an order. Prevents multiple payments." Stripe: "Accept one-time and subscription payments from more than 125 local payment methods." |
| C8.3 | CONFIRMED | payments-india-C8 | 2026-12-20 | "You can only apply credit grants to subscription items that use metered prices"; "You can’t offer billing credits as stored value to your customers." |
| C8.4 | CONFIRMED | payments-india-C8 | 2026-12-20 | "not classified as a payment system requiring approval / authorisation by RBI and are, therefore, not regulated or supervised by RBI" |

## Notes

- C5.5 and C8.2 point to C1.5, which is `CONFIRMED`.
- C3.6 points to C7.3, which is `CONFIRMED`.
- C4.6 is what Razorpay says. RBI's own page (C4.1) covers "domestic or cross-border" payments.
- C8.1: that one-time packs fall outside the rules is our reading, as the claim says. RBI's page neither says nor denies it.
- C6.5: 3 days is for the first stage; pre-arbitration allows 2 and arbitration 1.
- Not in any claim: in a browser, Razorpay's International tab adds "+FX charges" to its 3% fee, "Subject to market rates and commissions from our banking and network partners".
