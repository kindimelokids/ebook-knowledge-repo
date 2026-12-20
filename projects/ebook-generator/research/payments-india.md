# Research — Taking payments in India and abroad

> Cards `p1-06`, `p1-14`, `p1-15`, `p1-23` and `p1-27` (2026-12-21). Sources retrieved **2026-12-19**; those behind the later corrections
> were re-read on **2026-12-20**. Checked by a second party: the verdict on each claim is in [verification-payments-india.md](verification-payments-india.md). These are published terms, **not what we saw**: no account was opened
> and no payment was made. This is not tax or legal advice. Points that need an accountant
> or a lawyer are marked `UNVERIFIED` and listed under Open questions.

## INDEX
1. [Answers in brief](#answers-in-brief) — read this first; each line names its claims
2. [C1 — Availability, currencies and settlement](#c1--availability-currencies-and-settlement) — when choosing a provider
3. [C2 — Fees on a successful payment](#c2--fees-on-a-successful-payment) — when working out what we keep from a sale
4. [C8 — Credits and one-time packs](#c8--credits-and-one-time-packs) — when designing tiers
5. [C7 — International cards](#c7--international-cards) — when selling outside India
6. [C4 — Rules for recurring and stored cards](#c4--rules-for-recurring-and-stored-cards) and [C5 — Renewals at each provider](#c5--renewals-at-each-provider) — when designing subscriptions
7. [C6 — Refunds and chargebacks](#c6--refunds-and-chargebacks) — when writing the refund policy
8. [C3 — Onboarding](#c3--onboarding) — before applying for an account
9. [Open questions](#open-questions--needs-measurement)
10. [Questions this file answers](#questions-this-file-answers) and [how to read the tables](#how-to-read-the-tables)

## Answers in brief

| Question | Answer | Claims |
|---|---|---|
| 1. Who can we use, and at what fee? | Razorpay takes sign-ups from Indian businesses. Stripe is **invite only** in India and **does not offer UPI or net banking** to Indian sellers. Both list 2% for ordinary domestic cards and 3% for foreign cards, before tax and extras. Stripe lists higher rates for foreign-currency prices. Both pay out in rupees | C1, C2 |
| 2. What does onboarding need? | Identity, bank and business papers that depend on the business type, plus a website. An unregistered individual can take domestic payments on both, but **foreign cards on neither** (for Razorpay that is our reading, C1.3). Razorpay says individuals must use PayPal for foreign payments. Razorpay asks for a GST certificate only if we have a GST number; Stripe lists GST as optional | C1, C3 |
| 3. Recurring and stored cards? | RBI requires a one-time e-mandate, a notice 24 hours before each debit, and the customer's approval for the first payment and for each one above ₹15,000. Only card issuers and networks may store card numbers | C4 |
| 4. Refunds, chargebacks, failed renewals? | Neither provider returns the original fee on a refund. Stripe charges ₹1,000 per dispute received; Razorpay lists network fees only from the second stage. After a failed renewal Razorpay retries for three days; Stripe tries an India-issued card once | C5, C6 |
| 5. International cards? | Both need a purpose code, and both support 3DS. Stripe also needs the customer's name and billing address on each payment; Razorpay needs four policy pages on the website. Stripe lists 2% for conversion; Razorpay adds "FX charges" to its 3% without giving a rate (C2.3) | C2, C7 |
| 6. Credits instead of subscriptions? | Both take one-time payments, which by our reading need no e-mandate; on Stripe that means cards, not UPI. Stripe's own billing credits work only with metered subscriptions. How RBI's prepaid rules treat our credits is `UNVERIFIED` | C1, C8 |

## How to read the tables

**Kind:** `Vendor` = the provider's published price, term or promise. `Regulator` = the Reserve
Bank of India (RBI). `Calc` = arithmetic from the claims named. **Confidence** is how clearly the
source supports the claim. T+2 means two working days after the payment. AFA is an extra
check by the customer, such as an OTP. 3DS is that check for cards.

## C1 — Availability, currencies and settlement

| id | Claim | Source | Kind | Confidence |
|---|---|---|---|---|
| C1.1 | Stripe is **invite only** in India: a business must request an invite, and Stripe supports "a select number of businesses, with a focus on international expansion" | https://docs.stripe.com/india-accept-international-payments.md | Vendor | High |
| C1.2 | Razorpay lists sole proprietorships, partnerships, LLPs, private and public companies, trusts, societies and unregistered individuals among the business types it supports | https://razorpay.com/docs/payments/business-types-kyc-documents.md | Vendor | High |
| C1.3 | Razorpay turns on international **card** payments only after its banking partners approve. Its docs list such cards under "Registered businesses" and not under "Individuals"; that an individual cannot have them is our own reading of that. An individual, such as a freelancer, "must integrate PayPal" to take foreign payments. International bank transfer is listed below that, and nothing says it is enough without PayPal. NGOs cannot take foreign payments. Razorpay's FAQ contradicts its main page on transfers: it says foreign payments are supported by card only, not by wire transfer | https://razorpay.com/docs/payments/international-payments/international-debit-credit-cards.md · https://razorpay.com/docs/payments/international-payments.md · https://razorpay.com/docs/payments/international-payments/faqs.md | Vendor | High |
| C1.4 | Currencies: Razorpay's pages disagree, with "more than 160+" on one and "more than 100" on another. Stripe in India can show prices in 135+ on Visa and Mastercard, but only INR or USD on American Express | https://razorpay.com/docs/payments/international-payments.md · https://razorpay.com/docs/payments/international-payments/faqs.md · https://docs.stripe.com/india-accept-international-payments.md | Vendor | Medium |
| C1.5 | **Stripe does not support UPI, net banking, pay-later or EMI for businesses in India.** Its UPI page agrees: the account countries listed do not include India. Domestic Amex is not available either | https://support.stripe.com/questions/supported-payment-methods-currencies-and-businesses-for-stripe-accounts-in-india · https://docs.stripe.com/payments/upi.md | Vendor | High |
| C1.6 | Razorpay settles domestic payments at T+2 and international ones at T+7 by default, subject to bank approval. It converts foreign payments to INR at the processing bank's rate on the payment date | https://razorpay.com/docs/payments/settlements.md · https://razorpay.com/docs/payments/international-payments/currency-conversion.md | Vendor | High |
| C1.7 | Stripe in India pays out in INR, automatically every day: 2 business days after domestic charges and 5 after international ones | https://docs.stripe.com/payouts.md · https://docs.stripe.com/india-accept-international-payments.md | Vendor | High |

## C2 — Fees on a successful payment

| id | Claim | Source | Kind | Confidence |
|---|---|---|---|---|
| C2.1 | Razorpay domestic: 2% + GST per successful payment, including UPI. RuPay credit card on UPI is 2.15% + GST on both pages. The blog lists **3% for Amex, Diners and corporate cards**; the price page shows Amex and Diners by logo, and names corporate cards, among its card methods, where 2% applies "unless a different rate is specified"; no different online rate is given there for any of the three. EMI: the price page lists it under the standard 2%; the blog says 1% for debit card EMI and 3% for cardless EMI, and in another table 3% for all EMI. No set-up or yearly fee. **The price page differs by reader:** an automated reader may get a text version that lists RuPay credit card on UPI at 2%, corporate cards at 2.15% and Amex and Diners at 2% | https://razorpay.com/pricing/ (Payment Gateway tab; text version read as an automated client) · https://razorpay.com/blog/razorpay-payment-gateway-pricing-explained/ | Vendor | Medium |
| C2.2 | **Promotion, for new merchants only:** accounts activated on or after 1 July 2026 pay 0% on domestic payments for 90 days or ₹5 lakh of sales, whichever comes first. GST at 18% still applies, worked out on the standard 2% fee, a ₹199 KYC fee may be charged, and international payments, Amex, Diners, corporate cards, prepaid cards and all EMI are excluded. It is limited to one use per PAN or bank account, and closed to anybody who transacted on Razorpay before 1 July 2026. If credit cards pass 90% of volume, Razorpay may withdraw it and charge standard fees from the date it notices | https://razorpay.com/blog/razorpay-payment-gateway-pricing-explained/ | Vendor | High |
| C2.3 | Razorpay international cards: 3% + GST in the blog, and "up to 3%" on the product page. The International tab of its price page adds "+FX charges" to the 3%, "Subject to market rates and commissions from our banking and network partners", and gives no rate for them. That tab shows only in a browser (seen 2026-12-20) | https://razorpay.com/blog/razorpay-payment-gateway-pricing-explained/ · https://razorpay.com/accept-international-payments/cards/ · https://razorpay.com/pricing/ | Vendor | Medium |
| C2.4 | Razorpay add-ons, each behind its own tab on the price page: recurring card payments 0.9% on top of the platform fee (Subscriptions); payment links, pages and buttons 0.2% on top (No-Code Tools); same-day settlement 0.15–0.20% and instant settlement 0.20–0.30% (Settlements). The text version that automated readers may get (C2.1) leaves out the settlement fees. It gives the same 0.2% for payment pages and buttons, but also lists payment links, pages, buttons and invoices as included "at No Extra Cost" | https://razorpay.com/pricing/ | Vendor | High |
| C2.5 | Stripe India, Visa and Mastercard: 2% if issued in India, 3% if issued outside India. Amex issued outside India: 3.5%. The page also lists **4.3% for international cards "with USD or other currency presentment"**. All three foreign rates add 2% if currency conversion is required | https://stripe.com/in/payments/pricing | Vendor | High |
| C2.6 | Stripe India notes that domestic **debit** cards have a merchant rate of 0.4%, capped at ₹200. Subscriptions cost 0.7% of volume and invoices 0.4% per paid invoice. Tax is added according to location | https://stripe.com/in/payments/pricing · https://stripe.com/in/pricing | Vendor | High |
| C2.7 | With GST at 18%, Razorpay's standard fee comes to ₹2.36 on a ₹100 domestic sale and ₹3.54 on a ₹100 international one, before the FX charges in C2.3. Neither provider's price list shows a fixed amount per payment for these | C2.1, C2.3; GST rate from https://razorpay.com/blog/razorpay-payment-gateway-pricing-explained/ | Calc | Medium |

## C3 — Onboarding

| id | Claim | Source | Kind | Confidence |
|---|---|---|---|---|
| C3.1 | Razorpay, unregistered individual: PAN, mobile number, an address proof (DigiLocker, Aadhaar, photo ID or passport) and a bank account. Some are fetched from the central KYC registry | https://razorpay.com/docs/payments/business-types-kyc-documents.md | Vendor | High |
| C3.2 | Razorpay, sole proprietorship: the owner's PAN and address proof, a bank account, and **two of** Udyam (MSME) certificate, GST certificate, Shop & Establishment certificate, Import Export Code, postpaid mobile bill | https://razorpay.com/docs/payments/business-types-kyc-documents.md | Vendor | High |
| C3.3 | Razorpay, private or public company: business PAN, bank account, and the signatory's PAN and address proof, plus incorporation papers if they cannot be fetched. Also marked mandatory: a board resolution or power of attorney, a declaration of the ultimate beneficial owners with each one's PAN, Aadhaar and share, and the names of all people holding more than 10% | https://razorpay.com/docs/payments/business-types-kyc-documents.md | Vendor | High |
| C3.4 | GST: Razorpay asks for the certificate if the business has a GSTIN, and its form has an "I don't have a GSTIN" option. Stripe lists a GST number as optional | https://razorpay.com/docs/payments/set-up.md · https://support.stripe.com/questions/how-can-i-open-a-stripe-account-in-india | Vendor | High |
| C3.5 | Website: Razorpay needs a live site or app with links to About us, Contact us, Pricing, Terms, Privacy and Refund pages, and a **Shipping policy** page for international cards. Stripe's checklist asks for a product description, the currency, contact details, refund, return and cancellation policies, any legal or export limits, and a privacy policy | https://razorpay.com/docs/payments/dashboard/account-settings/business-website-details.md · https://razorpay.com/docs/payments/international-payments/international-debit-credit-cards.md · https://docs.stripe.com/get-started/checklist/website | Vendor | High |
| C3.6 | Stripe papers. Individual or sole proprietor: PAN, Aadhaar or Voter ID, address, website, and an INR bank account. Company or LLP: also the CIN or LLP ID, the business PAN, registration certificate, legal documents (MOA and AOA, or partnership deed), yearly turnover with proof, and details of everyone who owns more than 10% or has significant control, such as a director, CEO or CFO. To take foreign payments, a proprietorship, company or LLP is also asked for an Import Export Code (C7.3 gives an exception for services) and an RBI purpose code | https://support.stripe.com/questions/how-can-i-open-a-stripe-account-in-india | Vendor | High |
| C3.7 | Stripe supports companies, LLPs and sole proprietorships for domestic and foreign payments, and **individuals for domestic payments only**. It treats a proprietorship as one formally registered, for example with Udyam. It does not support simple partnerships or NGOs | https://support.stripe.com/questions/supported-payment-methods-currencies-and-businesses-for-stripe-accounts-in-india · https://support.stripe.com/questions/how-can-i-open-a-stripe-account-in-india | Vendor | High |

Whether our sales need GST registration, and how GST applies to exports, is `UNVERIFIED`: an
accountant must say.

## C4 — Rules for recurring and stored cards

| id | Claim | Source | Kind | Confidence |
|---|---|---|---|---|
| C4.1 | RBI's E-mandate Framework 2026 (21 April 2026, effective at once) covers recurring payments by card, prepaid instrument or UPI, domestic or cross-border. The customer registers once, with AFA, and can change or withdraw the mandate | https://www.rbi.org.in/Scripts/BS_ViewMasDirections.aspx?id=13374 | Regulator | High |
| C4.2 | The card or account issuer must notify the customer at least 24 hours before each debit, with a way to opt out | https://www.rbi.org.in/Scripts/BS_ViewMasDirections.aspx?id=13374 | Regulator | High |
| C4.3 | The first payment under a mandate always needs AFA, whatever the amount; this can be combined with the AFA for registration. After that, up to ₹15,000 per payment needs none, and above it each payment does. Insurance, mutual funds and credit card bills have a ₹1,00,000 limit instead | https://www.rbi.org.in/Scripts/BS_ViewMasDirections.aspx?id=13374 | Regulator | High |
| C4.4 | For online payments, only card issuers and card networks may store actual card data. Others may keep the last four digits and the issuer's name, but only for tracking transactions or for reconciliation | https://rbi.org.in/Scripts/BS_ViewMasDirections.aspx?id=13760 | Regulator | High |
| C4.5 | Saving a card as a token needs the customer's explicit consent, confirmed with AFA. A pre-selected option does not count | https://rbi.org.in/Scripts/BS_ViewMasDirections.aspx?id=13760 | Regulator | High |
| C4.6 | Razorpay says the recurring rules apply only to domestic cards, not to international cards | https://razorpay.com/docs/payments/subscriptions/faqs.md | Vendor | Medium |

## C5 — Renewals at each provider

| id | Claim | Source | Kind | Confidence |
|---|---|---|---|---|
| C5.1 | Razorpay retries a failed card or UPI renewal once a day for three days (T+1 to T+3). The subscription is `pending` meanwhile, then `halted` | https://razorpay.com/docs/payments/subscriptions/payment-retries.md | Vendor | High |
| C5.2 | While `halted`, Razorpay keeps making invoices but does not charge. Once active again, it does not collect the missed ones by itself | https://razorpay.com/docs/payments/subscriptions/states.md | Vendor | High |
| C5.3 | Stripe tries an **India-issued card only once** per renewal, whatever the retry settings. Without a mandate the payment is declined | https://docs.stripe.com/india-recurring-payments.md?integration=subscriptions | Vendor | High |
| C5.4 | Stripe waits 26 hours after a renewal request before charging an India-issued card, to allow for the 24-hour notice | https://docs.stripe.com/india-recurring-payments.md?integration=subscriptions | Vendor | High |
| C5.5 | Recurring UPI on Razorpay is in INR only and limited to ₹15,000 per subscription payment, or ₹1,00,000 for listed business categories: insurance, securities brokers and credit card bills. Another answer in the same FAQ gives ₹1,00,000 (₹2,00,000 for banking, finance and insurance) as the limit for any one UPI transaction. Stripe has no UPI for Indian sellers (C1.5) | https://razorpay.com/docs/payments/subscriptions/faqs.md · https://razorpay.com/docs/payments/subscriptions/supported-banks-apps.md | Vendor | High |

Neither provider's pages read here give a fee for a failed renewal. Razorpay's price is stated
per **successful** payment (C2.1).

## C6 — Refunds and chargebacks

| id | Claim | Source | Kind | Confidence |
|---|---|---|---|---|
| C6.1 | Razorpay charges nothing for a normal refund, but **keeps the original fee and GST**. It takes 3–5 working days, then 5–7 more at the bank. Payments over 6 months old cannot be refunded this way | https://razorpay.com/docs/payments/refunds/normal.md · https://razorpay.com/docs/payments/refunds.md | Vendor | High |
| C6.2 | Razorpay instant refunds cost ₹7.99 up to ₹1,000, ₹11.99 up to ₹25,000 and ₹14.99 above | https://razorpay.com/pricing/ (Instant Refunds tab) | Vendor | High |
| C6.3 | Stripe charges nothing to refund a card, but **does not return the processing or conversion fees** | https://stripe.com/in/pricing | Vendor | High |
| C6.4 | RBI requires payment aggregators to send refunds to the original payment method, unless the payer asks for another of their own | https://www.rbi.org.in/Scripts/BS_ViewMasDirections.aspx?id=12896 | Regulator | High |
| C6.5 | Razorpay takes the disputed amount at the start and allows 3 business days to respond. No network fee is listed for the first stage. Pre-arbitration costs $15 on Mastercard and $0.75 on Visa. Arbitration costs $675 on Mastercard, $600 on Visa, and ₹3,000 on RuPay. UPI arbitration has two fees: ₹500 + GST for acceptance (NRP) and ₹3,000 + GST (PRD). These apply **whoever wins** | https://razorpay.com/docs/payments/disputes/chargeback-fees-and-penalties.md | Vendor | High |
| C6.6 | Stripe India charges ₹1,000 for each card dispute received, and another ₹1,000 to respond manually, returned if we win. Its automatic service takes 30% of the amount, only on a win | https://stripe.com/in/payments/pricing | Vendor | High |
| C6.7 | On Stripe, a customer can usually dispute for 120 days. We usually get 7–21 days to respond, and the bank takes 60–75 more | https://docs.stripe.com/disputes/how-disputes-work.md | Vendor | High |

## C7 — International cards

| id | Claim | Source | Kind | Confidence |
|---|---|---|---|---|
| C7.1 | Stripe's India page says both that international card payments "require" 3DS and, under recurring payments, that 3DS "isn't mandatory" for international customers | https://docs.stripe.com/india-accept-international-payments.md | Vendor | Medium |
| C7.2 | Razorpay supports 3DS 2.0. Taking cards **without** 3DS must be requested and can be refused, and the seller is then liable for fraud and service chargebacks | https://razorpay.com/docs/payments/international-payments.md · https://razorpay.com/docs/payments/international-payments/support-non-3ds.md | Vendor | High |
| C7.3 | Stripe needs one RBI purpose code per account. Each payment for a service must carry the customer's name, billing address and a description, or it can fail. An Import Export Code is optional for services, unless we take Amex from abroad or claim Foreign Trade Policy benefits. Stripe's account-opening page lists the Import Export Code for foreign payments without giving that exception | https://docs.stripe.com/india-accept-international-payments.md · https://support.stripe.com/questions/how-can-i-open-a-stripe-account-in-india | Vendor | High |
| C7.4 | Razorpay needs a purpose code and, "based on your business requirements", an HS code or an Import Export Code. A new user is asked for the Import Export Code while signing up and can answer that it does not apply; an existing user sees the field for it only with certain purpose codes. Its example for software is P0802. The right code for an ebook is `UNVERIFIED`: ask the provider or an accountant | https://razorpay.com/docs/payments/international-payments/purpose-codes.md | Vendor | Medium |
| C7.5 | Razorpay gives a FIRS certificate from its dashboard, as proof of money received from abroad. The purpose code must be set first. For Stripe, Standard Chartered Bank emails a payment advice, listing the charges covered, on the day each export payout is processed | https://razorpay.com/docs/payments/international-payments/firs-automated-process.md · https://docs.stripe.com/india-accept-international-payments.md | Vendor | High |
| C7.6 | Razorpay may hold back a percentage of each international payment as a reserve, or the whole payment. Where it has turned on over-limit payments, it also holds card payments above the account's limit; its example holds them for 60 days, or 90 without 3DS. Above a higher ceiling, payments are **declined**, not held | https://razorpay.com/docs/payments/settlements/reserves.md · https://razorpay.com/docs/payments/international-payments/over-limit-transactions.md | Vendor | High |
| C7.7 | Razorpay's optional Superior plan (earlier called Chargeback Shield) covers fraud chargebacks on international cards. The blog prices optional chargeback protection at a further 1%, about 4% in all | https://razorpay.com/docs/payments/international-payments/superior-plan.md · https://razorpay.com/blog/razorpay-payment-gateway-pricing-explained/ | Vendor | Medium |

Conversion fees are in C2.5 for Stripe. Razorpay's docs say the processing bank sets the rate
(C1.6), and its price page adds FX charges without saying how much (C2.3).

## C8 — Credits and one-time packs

| id | Claim | Source | Kind | Confidence |
|---|---|---|---|---|
| C8.1 | RBI's e-mandate rules cover recurring payments; the page does not mention one-time ones. **Our reading, not RBI's words:** a credit pack bought one at a time, with the customer present, is not recurring, so it needs no mandate or 24-hour notice | https://www.rbi.org.in/Scripts/BS_ViewMasDirections.aspx?id=13374 | Regulator | Medium |
| C8.2 | One-time payments: Razorpay ties each payment to an order, with a single successful payment per order. Stripe Checkout accepts one-time payments, which for an Indian seller means cards and wallets, not UPI (C1.5) | https://razorpay.com/docs/payments/orders.md · https://docs.stripe.com/payments/checkout.md | Vendor | High |
| C8.3 | Stripe's **billing credits** are prepaid or promotional, but apply only to **metered subscription** prices. They cannot be gift cards or stored value | https://docs.stripe.com/billing/subscriptions/usage-based/billing-credits.md | Vendor | High |
| C8.4 | RBI says a "closed system" prepaid instrument, usable only for the issuer's own goods and services with no cash withdrawal, is not regulated or supervised by RBI | https://www.rbi.org.in/Scripts/BS_ViewMasDirections.aspx?id=12156 (updated 30 September 2026) | Regulator | High |

Whether our credits count as a closed system is `UNVERIFIED`: a lawyer must say. No Razorpay
product that holds a customer's credit balance was found in the documentation index
(https://razorpay.com/docs/llms.txt), which was searched by title only.

## Open questions / needs measurement

| Question | Why it is open | What would settle it |
|---|---|---|
| Would Stripe invite us? | Invite only (C1.1); no criteria published | Request an invite once the business exists |
| Which business type will sell? | It decides the papers, and whether foreign cards are possible at all (C1.3, C3.7) | Owner's decision |
| What would PayPal cost an unregistered individual selling abroad through Razorpay? | Razorpay says "PayPal defines the rates for transactions" (https://razorpay.com/docs/payments/payment-methods/wallets/paypal.md) | Read PayPal's India fees; only needed if we sell as an individual |
| What does Razorpay's currency conversion really cost? | Rate set by the processing bank (C1.6), plus "FX charges" without a stated rate (C2.3) | Take one small foreign payment; compare the settled amount with that day's market rate |
| When does Stripe charge 3%, and when 4.3%? | The page lists both without an example (C2.5) | Ask Stripe; read the fee on one real payment |
| What does Razorpay charge for a domestic Amex, Diners or corporate card? | The blog says 3%. The price page gives no different online rate, and its text version says 2% for Amex and Diners and 2.15% for corporate cards (C2.1) | Ask Razorpay |
| What does Razorpay charge for EMI? | Its blog and price page disagree, between 1%, 2% and 3% (C2.1) | Ask Razorpay; only needed if we offer EMI |
| What does Razorpay charge for recurring UPI? | Pricing on request | Ask Razorpay |
| GST: must we register, what rate applies, and how are exports treated? | `UNVERIFIED`; needs a professional | Ask an accountant |
| Which purpose code fits an ebook service? | `UNVERIFIED` (C7.4) | Ask the provider or an accountant |
| Are our credits a closed-system instrument, and may they expire? | `UNVERIFIED` (C8.4) | Ask a lawyer |

## Questions this file answers

1. Are Razorpay and Stripe open to an Indian seller, in which currencies, how fast do they pay, and at what fee?
2. What does each need for onboarding?
3. What are the rules for recurring billing and stored cards in India?
4. How are refunds, chargebacks and failed renewals handled, and what does each cost?
5. What do international cards need?
6. What is the documented path for credits or tiers instead of subscriptions?
