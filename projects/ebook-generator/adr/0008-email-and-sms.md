---
id: 0008
title: Send every email through Amazon SES and every text message through MSG91, behind the messaging port
status: proposed
date: 2026-12-24
deciders: s-Prashants-MacBook-Pro-fad310b9 (author), amit (accepts or rejects at the Phase 4 gate)
modules: [messaging]   # rank 1 in architecture/module-map.md: send(contact, lang, kind, params, {key?, pool?}), keeps no contact once sent
supersedes:
---

# ADR-0008 — Send every email through Amazon SES and every text message through MSG91, behind the messaging port

## INDEX
1. [Decision](#decision) — read this alone if you only need the outcome
2. [Findings for the owner](#findings-for-the-owner) — where the rules or prices pinch the spec; none is changed silently
3. [Open questions](#open-questions) — for the owner, MSG91 and a DLT registrar, ready to send
4. [Alternatives rejected](#alternatives-rejected) — each with what would change our mind
5. [Consequences](#consequences) — costs, constraints on later cards, follow-ups, open risks
6. [Spec fit](#spec-fit) — the message criteria of F1, F3 and F7 to F12
7. [Context](#context) — the forces, the rules for texts in India, sign-in as ADR 0007 settles it
8. [Evidence](#evidence) — every price and rule, with its source and the date it was read
9. [Revisit when](#revisit-when) — the triggers that reopen this

Who chose what: the individual seller and core-first order are the owner's (2026-12-23, `board/HANDOFF.md`); `messaging`
is the module map's (A8). **Every other choice is the author's**, the owner's only if accepted at the Phase 4 gate;
the most questionable are marked "(author's choice)". `E<n>` is a row of [Evidence](#evidence).
**Nothing was measured**: this card may open no account, so every price, limit and time below is a published term.

## Decision

1. **Port and boundary.** `messaging` (rank 1) holds the port: `send(contact, lang, kind, params, {key?, pool?})`,
   `contact` an email address (to `messaging/adapters/ses/`) or an E.164 number (to `messaging/adapters/msg91/`); a
   fake serves tests. Only those adapters import an AWS or MSG91 library; `index.ts` has the app's own types (contact,
   kind, pool, key, `sent | refused | queued`). Words come from `languages`; no contact is kept once sent or dropped.
2. **Email: Amazon SES**, API v2, region Asia Pacific (Mumbai), `ap-south-1` (E19), from a domain the owner owns
   (OQ1), with Easy DKIM's 2048-bit key (E20), a custom MAIL FROM subdomain so SPF aligns, and DMARC at `p=none` from
   the first send (E22). Production access is requested as "Transactional" once the domain is verified, 14 days or
   more before launch (AWS answers within 96 hours, or longer if it needs more, E18; else A1, 7 days before), for
   10,000 emails a day and 10 a second, shared by every email (author's choice, far above launch traffic,
   `UNVERIFIED`; AWS sets both "based on your specific use case", E29). Each email has HTML and plain-text parts,
   UTF-8 (E21), `lang` and `dir` from `languages.dir(lang)` (E25); no web font, attachment or tracking (author's choice).
3. **Text messages: MSG91**, one prepaid account, for every number in every country (E12–E14).
   - **India** (+91), if the owner registers (OQ2; if not, [F1](#findings-for-the-owner)): the owner registers on one
     operator's DLT platform as Principal Entity, one 6-letter header, and one content template per message kind and
     language, of type **Service Implicit** (E3), then binds MSG91 as the telemarketer (E11). Templates carry
     `#numeric#` variables and at most one link (author's choice), a `#url#` (E7, E8) with its domain and path
     whitelisted, parameters after the `?` (E5), to the book in My Library (f03 AC8). No free text (F3).
   - **Elsewhere:** MSG91's international route, priced per country (E13, [F2](#findings-for-the-owner)).
4. **Sign-in messages** (codes, email links, verification and reset links): `accounts` sends them through `messaging`
   (module map A8; ADR 0007 Decision 3). **They never wait behind other mail** (ADR 0007; the method is the author's
   choice): `send` tries one at once, inside the request; if the provider refuses or times out, it goes to queue
   `messaging.signin`, sign-in kinds only, until sent or its code or link expires (10 minutes or 1 hour, f01 AC8,
   AC13): ADR 0007's entry holding "a live link or code until sent". Other kinds go to `messaging.send`. OQ2 no: F1 (c).
5. **Order of work** (core first, owner 2026-12-23): SES first; MSG91, DLT (days, E2, E11) once phone sign-in is planned.
6. **Failure.** Failed sends retry from `messaging.send`, sign-in from `messaging.signin`; one provider each (author's).
7. **Pools, shares, parts, outcomes and the balances**: `messaging`'s side of ADR 0007's §Limits, not restated here.
   - **Deciding.** A text names its pool (`new`, `unpaid` or `paid`): `accounts` a code's; `notifications` every other
     text's from `accounts.poolOf(userId)`, renewal notices included; `account-closure` the AC28 final text's, read
     with the contact in its step 4, before any `eraseUser` (account-deletion.md) (author's choice). Share by kind
     (codes or notices; `new` has codes only), part by price (dear above ₹5); past its part's daily size (from midnight
     IST) a code is `refused`, naming the limit and when it lifts, and a notice `queued` (ADR 0007). Emails draw on none.
   - **Storing.** Table `messaging_pools`, a row per day, pool, share, part and country code: spend in paise and in
     credits, texts sent, no contact. A try counts against its part once handed to the provider, a timed-out one too,
     as it may still be delivered and billed, so its retry counts again (author's choice; ADR 0007 §Limits).
   - **Outcomes** (author's choice, as is the queue `messaging.events`). The caller's `key` is the job key: one send
     per key, and one event per keyed send, any channel, every retry, on `messaging.events`, with the key, no contact:
     `Sent(key, at)` once the provider reports delivery at `at` (SES's `Delivery`, to "the recipient's mail server";
     MSG91's "1 = Delivered"; E31, E32), not mere acceptance, since a debit needs the user told (f09 AC14);
     `Dropped(key)` when a code is refused, a failure no retry can pass is reported (SES's suppression list: it
     "accepts" but "doesn't send"; DLT scrubbing failed; E31, E32), or 3 days pass from the `send` call, queued or
     tried, with no delivery (ADR 0007's one clock). Other failures retry (Decision 6); the job keeps the provider id.
     Sign-in reads `send`'s result; only `billing` waits on an event, and only for each notice's one keyed send.
   - **A debit waits for its notice** (f09 AC14, AC24; ADR 0001 Decision 2). `billing` (rank 4) calls `notifications`'
     `notify(userId, kind, params, {key})` (rank 3), 24 h or more before the debit date D that `params` state, a key per
     renewal or retry notice; `notifications` hands it to `messaging.send` (rank 1) with contact and pool. `billing`
     subscribes to `messaging.events` (events point up). A notice has one key and one keyed send, whose event `billing`
     reads; any extra text goes unkeyed and gives none, so a notice has one outcome, one of four, each acted on by a
     stated time (author's choice; T = max(D, the notice's `send` call + 3 days), so T ≤ D + 2 days):
     1. **Gating `Sent(key, at)`**, `at` 24 h or more before D: debit on D. Gating: an email, or a text to a phone-only
        account, which f01 AC17 gives texts in place of email (so outside OQ7's question).
     2. **Gating `Sent`, later:** D is void; a replacement notice, new key, worded as replacing the last, states **D′ =
        its `send` call + 4 days** (3-day clock + 24 h, or ADR 0001's next allowed day), so it ends as 1, 3 or 4.
     3. **Non-gating `Sent`:** the keyed send delivered by a channel that cannot stand for f09 AC14's "by email and in
        the app": a text to an account that has an email, whatever kept the email from being used. Whether it may
        gate is OQ7; until then it enters F4 at T, as a `Dropped` does.
     4. **`Dropped`**, or no event by the 3-day clock's end (read as `Dropped`): F4 at T, even when it comes at once (a
        suppressed address, a DLT scrub), so F4 never pauses before D nor re-sends back to back.
     D′ is the author's choice against ADR 0001 F7, which leaves the renewal day to RQ7 and the owner (OQ7 asks). Until
     the debit's result the plan is a renewal pending on D, as ADR 0001 F2's answer says (author's mapping): F4 acts by
     D + 2 days (D′ for a replacement, up to D + 6), F2's result within 4 days more, so about 10 days at most, not F2's
     4, save under F4 (b), which re-sends every 4 days (a replacement's T is its call + 4) with no end of its own.
     AC24's retries run the same, notice by notice.
   - **Price** (internal; `priceOf` is not in `index.ts`): credits per text for the country (E13) × the kind's credits ×
     rupees per credit of the last pack (E12) × 1.18 GST (E12). As ADR 0007 counts them, a code stays within one
     credit (70 Unicode characters, values filled in), a notice is priced at its longest wording, 3 credits (201; E15):
     a `languages` test fails a wording past either in any language with its longest `#url#` and `#numeric#` values
     (author's choice). Abroad, India's credit value and 70 characters a credit until MQ2 (`UNVERIFIED`); no row: the
     dearest row's (author's choice). Config rows give source and date, updated when E12, E13 or an invoice differs.
   - **The balances.** MSG91 keeps a balance per SMS type (E30); `messaging` estimates each in credits: the owner's
     entry at each top-up less the credits of `messaging_pools` rows on it since. Rows for +91 draw on India's DLT-route
     balance, others on the international one, or India's if MQ6 says one serves both (author's choice). The owner is
     emailed when a balance, at the last pack's price with GST, falls below 3 × the daily caps of the parts its texts
     reach (author's choice). By ADR 0007's OQ3 answer, India (its texts all cheap: the five cheap parts) and abroad
     or shared (every part): (a) ₹3,330 (3 × ₹1,110), ₹6,000 (3 × ₹2,000); (b) ₹832.5, ₹1,500, a quarter; (b2)
     ₹832.5, ₹2,490 (3 × ₹830); (c) ₹2,100 (3 × ₹700, L4's cheap part), ₹3,000 (3 × ₹1,000, L4), each plus 3 × the
     dearest day of the last 7 of each uncapped pool (L6, L7); (d) 3 × the sum of the daily caps the owner sets on
     the cheap parts (India) or on every part (abroad or shared). The owner tops up by hand. No SMS balance API is
     documented, unlike WhatsApp's and RCS's (E30): reading it is `UNVERIFIED` (MQ6); the estimate stands in.

## Findings for the owner

| # | Gap | Criteria hit | Options for the owner | Blocks |
|---|---|---|---|---|
| F1 | **DLT asks for business papers.** Vi lists "Individual" and "Sole Proprietor" as Principal Entity types, but its registration steps ask for a "valid business PAN", the authorised person's mobile and email, and "business proofs" (E1); MSG91 mentions an authorisation letter "on company letterhead" and a "GST certificate" in one case (E11). Whether an unregistered individual with a personal PAN and no business proof is accepted is not stated anywhere read (`UNVERIFIED`, DQ1). A vendor says a proprietor uses their own PAN and names Udyam, Shop & Establishment or a trade licence as business proof, and that Jio wants a GST number or another KYC paper (E10). Udyam is free, online and by self-declaration, and asks for PAN, and for GSTIN "As per applicablity of CGST Act 2017" (E26), so a seller not liable to GST may not need one (`UNVERIFIED`; ADR 0001's AQ1). The owner's answer is OQ2, which is ADR 0007's OQ1 word for word | f01 AC8, AC17, AC28 for numbers in India | (a) apply as an Individual first and ask the registrar (DQ1); (b) get a Udyam certificate first: free, and it is also one of the two papers ADR 0001's sole-proprietorship route needs (ADR 0001 OQ1); whether it needs GST is ADR 0001's AQ1; (c) do not register: then sign-in codes to Indian numbers can go through Firebase instead (ADR 0007's OQ1), which ADR 0007 reopens only once Google confirms in writing that its sending needs no DLT registration of ours and OQ6 is answered (its Revisit when). Firebase sends sign-in codes only, so the other texts a phone-only user in India must get (book ready, delayed, refunded, and the final message after deleting the account; f01 AC17, AC28) would have no sender: OQ6 asks the owner, and this ADR does not answer it | Phone sign-in and texts in India only; the core launch has neither |
| F2 | **A text abroad can cost more than the book.** MSG91 charges per destination in credits: India 1, US 6, UK 27, UAE 58, Saudi Arabia 108, Nepal 200, Bangladesh 205, Pakistan 247 (E13). If a credit is worth an Indian text (₹0.25, E12; our reading, `UNVERIFIED`, MQ2), one text to Pakistan costs about ₹61.75 + 18% GST = ₹72.9, and a sign-in code costs the same. f01 Q8 allows phone codes from any country | f01 AC8, AC17 (phone accounts outside India) | (a) accept the cost; (b) allow phone sign-in only from a list of countries the admin keeps: a spec change to f01 AC8; (c) rely on ADR 0007's daily caps on every text (its OQ3), which bound a day's spend, not one text's price | Phone sign-in abroad only; `p4-17` meets the same cost for codes |
| F3 | **A text in India cannot name the book.** Since TRAI's direction of 18 November 2025, every template variable must be tagged by type, and generic variables are refused (E7, E8). `#url#` and `#numeric#` are confirmed (E7, E8); a tag for free text in any script, such as a book title, is not (`UNVERIFIED`, MQ3) | f03 AC8 ("naming the book") and f12 AC6, AC7 for phone-only accounts | (a) a text gives the order number (`#numeric#`) and the link to the book (Decision 3), and the in-app notice names the book (recommended by the author); (b) wait for MQ3, and name the book if a tag allows it | Phone-only accounts only |
| F4 | **A renewal notice that never arrives.** The debit waits for its notice's delivery (Decision 7). f09 says the user is told 24 hours before each debit (AC14) and what a failed debit does (AC23), but not what happens when the email or text cannot be delivered (a bounced or suppressed address, a text failing DLT, no delivery within 3 days of the `send` call); ADR 0001 does not say either. F4 is entered by a `Dropped`, which comes at once (a suppressed address, a DLT scrub) or up to 3 days after the call, by no event in those 3 days, or by a text that cannot yet stand for the email (Decision 7, case 3; OQ7), and takes effect at T = max(D, the call + 3 days); until then the plan waits as a renewal pending on D (ADR 0001 F2), up to about 10 days when a late notice moves the debit to D′ (Decision 7, the author's choice), against F2's 4: weigh F2 with it | f09 AC11, AC13, AC14, AC23, AC24 | (a) a failed renewal: the plan pauses as in AC23 at T, never before D, the user is told in the app, and each retry (AC24) waits for its own notice; (b) the plan stays as pending, no new allowance, and a new notice (new key and D′) follows at each T, by a channel that can gate (the email, or a phone-only account's text), with a text to the account's phone too if it has one, unkeyed, so one every 4 days at most, not daily, even for an address that drops at once, until one gates or the user cancels. For a user whose email never delivers (on SES's suppression list), the plan stays pending with no allowance and no "pay now" (AC25 is for paused plans only), with no end unless the user cancels (AC17) or the owner removes the address from the suppression list (E31); f01 lets no user change their address, so that way out would be a spec change; (c) debit on the in-app notice alone, 24 hours after it is posted (a change to AC14); (d) the plan ends as at its end date (AC17) | The plan only; the core launch has none, and no card builds renewals before it is answered |

## Open questions

Each can be sent as it stands. **The owner.**
- OQ1 — "Which domain will the app use, and where is its DNS managed? Email needs DKIM, SPF and DMARC records on it,
  and every link in a text in India must have its domain and path registered on the DLT platform (E5, E20, E22)."
- OQ2 — F1, asked as ADR 0007's OQ1, word for word (its E14 and A1 are ADR 0007's rows; one answer serves both):
  "Will you register on the telecom operators' DLT portal as the sender of our texts to Indian numbers
  (a principal entity, a header, and a template per message and language; ₹5,900 at one operator by one source)?
  The documents asked for are framed for companies (PAN, CIN, GST or TAN), so whether an individual may register is
  unclear (E14). If you do not, sign-in codes to Indian numbers can go through Firebase instead, at about ₹6.46
  each, worded by Firebase rather than by us. But Firebase sends sign-in codes only: the other texts a phone-only
  user in India must get (book ready, delayed, refunded, and the final message after deleting the account) would
  then have no sender, and ADR 0008 asks you about those separately. And no Google page we read says whether
  Firebase's own sending spares us DLT registration at all (`UNVERIFIED`), so we would ask Google in writing before
  relying on it." Ask with it: "Do you already hold a Udyam certificate or a GST number?"
- OQ3 — F2, asked together with ADR 0007's OQ3 (daily caps on every text; its wording is ADR 0007's): "(a), (b) or
  (c)? If (b), which countries?"
- OQ4 — F3: "(a) or (b)?"
- OQ5 — "Which 6-letter sender name should texts in India show (E2)? Operators add a two-letter prefix (E8)."
- OQ6 (only if OQ2 is no) — "Firebase sends sign-in codes and no other text. How should a user in India with only a
  phone receive book ready, delayed, refunded, and the final message after deleting the account (f01 AC17, AC28)?"
- OQ7 — F4: "(a), (b), (c) or (d)? And when a notice arrives late, may the debit move to 4 days after its
  replacement notice is sent (D′), or later? It cannot be sooner: a notice may take 3 days to arrive, and you must
  warn 24 hours ahead. And if your email address bounces or is blocked, may a re-send by text alone stand for the
  notice 'by email and in the app' that f09 AC14 asks for?" The gap is f09's too; the answer goes there as well.

**MSG91.**
- MQ1 — "Can an individual with no registered business open a prepaid account for DLT texts in India and abroad?"
- MQ2 — "What is one international credit worth in rupees, and is a Unicode text abroad 70 characters a credit?"
- MQ3 — "Which DLT variable tag lets a template carry free text in an Indian script, such as a book title?"
- MQ4 — "On your service-implicit route, how long does a text usually take from the API call to the handset?"
- MQ5 — "How long do you keep a recipient's number in your send logs and reports, and can I delete it on request?"
- MQ6 — "Your API documents prepaid-balance calls for WhatsApp and RCS: is there one for the SMS balance, per route,
  and in what unit? Do texts abroad draw on the same balance as texts in India? Do you send a low-balance alert?"

**AWS** (SES support). SQ1 — "How long does SES keep a recipient's address in its sending logs and in the
account-level suppression list, and can I remove an address from both when its account is deleted?"

**A DLT registrar** (Vi, Jio or the one the owner picks).
- DQ1 — "Can an individual with a personal PAN and no Udyam, GST or Shop & Establishment certificate register as a
  Principal Entity? Which papers count as business proof for an individual?"
- DQ2 — "After the first year, what does renewing a Principal Entity registration cost (E2)? Is one registration on
  one operator's platform enough to text every operator's users, or is the fee paid per operator (E9, E11)?"

## Alternatives rejected

| # | Alternative | Why rejected | What would change our mind |
|---|---|---|---|
| A1 | Resend for email | Free up to 3,000 a month but capped at 100 a day (E23): a busy day's receipts and ready notices would fail, and f03 AC8 wants them within a minute. Pro is $20 a month for 50,000, about ₹1,846 (E23, E27), against SES's $0.10 per 1,000 (E17). Its gain is real: no sandbox review, a simpler setup | SES refuses production access, or has not granted it 7 days before launch (E18) |
| A2 | Postmark for email | $15 a month (about ₹1,385) for 10,000, and the free plan stops at 100 a month (E24): a fixed cost before the first sale, for deliverability the same DKIM, SPF and DMARC give SES (E22) | Gmail or Outlook put SES mail in spam with authentication passing, for longer than a week |
| A3 | Twilio for texts | $0.0832 a segment to India (E16): ₹7.68 at E27. A Hindi notice of up to 134 characters is 2 segments (E15), ₹15.36, against ₹0.59 at MSG91 (E12, E15): 26 times as much, near the ₹20 book. It still needs the same DLT registration for its domestic route (E8) | MSG91 answers MQ1 no and AWS (A4) has no usable India price |
| A4 | AWS End User Messaging for texts, so one vendor sends both channels | Its per-country prices sit in a CSV this card did not read, and it asks India's rules for its local price (E28): no rupee figure to weigh (`UNVERIFIED`). One AWS account for both is a real gain | Its India and international prices, read, are no higher than MSG91's; or MSG91 answers MQ1 no |
| A5 | Texts to India over an international route, which needs no DLT (E8) | The sender name is replaced with a random number (E8), so a user cannot tell who wrote; Twilio's price is A3's; and TRAI says every Principal Entity, "Sender or Businesses", must follow TCCCPR (E6), so an Indian seller dodging DLT this way is a legal risk (`UNVERIFIED` as law) | A lawyer says an Indian individual may send this way, and F1 cannot be met |
| A6 | No texts: phone-only accounts get in-app notices only | f01 AC17 and AC28 require a text, and a deleted account has no app to show a notice in | The owner drops phone sign-in (F2 (b) taken to its end), or answers OQ6 with in-app notices only |

## Consequences

**Accepted costs** (published prices, not measured; ₹92.31 = $1, E27)
- Email: $0.10 per 1,000 (E17), ₹0.0092 each; a book's receipt and ready notice ₹0.018; new AWS credits help (E17).
- Texts in India: ₹0.25 a credit at the smallest pack of 5,000 (₹1,250), ₹0.18 at 30,000, plus 18% GST (E12). A
  credit carries 160 Latin or 70 Unicode characters; 134 Unicode characters take 2 (E15). So an English text costs
  ₹0.295, a Hindi one of 71 to 134 characters ₹0.59; a phone-only book's receipt and ready notice ₹0.59 to ₹1.18.
- Texts abroad: see F2. Messaging is outside N1's ₹10 (AI, images, rendering) but comes out of the ₹20 price.
- DLT: ₹5,000 (E2), ₹5,900 with GST (E9), non-refundable; yearly (E2, E10) or once (E9); per operator (E11): DQ2.

**Constraints this imposes**
- No module but `messaging`'s two adapters imports an AWS or MSG91 library or sees their types (Decision 1).
- **A text's wording in India is frozen by its registration.** Only its variables may change (E4): new wording is
  registered and approved on DLT (60 minutes, E2) before its release. The template id sits in `languages`' catalogue
  by its wording (author's choice), so a wording change is one module's; a test fails if registered and catalogue differ.
- About 13 text kinds (f12 AC6's list, f09 AC14's renewal, paused plan, code) × 9 languages: 117 templates, `UNVERIFIED`.
- Texts in India carry numbers only as `#numeric#` variables, with dots, dashes and currency signs fixed (a date as
  three numbers, a dollar amount as two), and at most one link (author's choice), its domain and path whitelisted and
  what varies, such as the book's id, after the `?` (E5, E7, E8); the app's routes give each book such an address.
- Emails use the reader's fonts: Gmail ignores web fonts (E25), so Urdu may show in Naskh, not Nastaliq (`UNVERIFIED`).
  Gmail on the web sets a whole email right to left if any text is (E25). No attachment: a link (SES advises it, E18).

**Follow-ups** (not yet carded; the coordinator files them)
- Module map (with ADR 0007's): `send(…, {key?, pool?}) → sent | refused | queued`; `notify(…, {key?})`;
  `accounts.poolOf(userId)` (`notifications` and `account-closure` call it); `billing` calls `markPaid` on any payment,
  a pack or a plan included (ADR 0007 L7); `messaging.handleReport(request)` for SES's and MSG91's delivery reports,
  each checked as the provider's (`UNVERIFIED` how for MSG91); queues `messaging.signin`, `messaging.events` (`billing`
  subscribes); `messaging_pools` rows per day, pool, share, part, country (no contact); `priceOf` leaves `index.ts`.
- `p4-11` cost model: messaging per book, per channel and country, from the rows above.
- A test card once the owner has the domain and accounts: verify SES; each core email in English and Hindi (then all
  nine) to Gmail (Android, iOS, web) and Outlook, timed to f03 AC8's minute, read natively (f12 AC27). Later, one
  text per language through MSG91 on the DLT route.

**Open risks** (no prototype: this card may open no account)
- Untested: SES production access for an individual's new site (E18); MSG91 (MQ1) and a registrar (DQ1) taking an
  individual; delivery within f03 AC8's minute (MQ4); all eight Indian scripts on every phone (the test card checks).
- SES and MSG91 keep their own logs of where they sent, and SES a suppression list of bounced addresses (E18); how
  long, and whether that breaks f01 AC28's "the address or number is not kept", is not read (MQ5, SQ1).

## Spec fit

| Criteria | What messaging must do | How |
|---|---|---|
| f01 AC6, AC13, AC14 | Email a verification, sign-in or reset link in the user's language, without delay | SES, through `accounts`, sent at once (Decision 4) |
| f01 AC8, AC13 | Text a one-time code to any country | MSG91; India by DLT template, or Firebase on ADR 0007's conditions if OQ2 is no (F1); abroad at F2's price |
| f01 AC17 | The same notices by text for a phone-only account | MSG91; a link to the book. In India only if the owner registers (F1), one template per kind and language, and no title (F3) |
| f01 AC28 | A final email or text, then keep no address or number | `messaging` keeps nothing after sending (module map); SES and MSG91 keep their own send logs: how long is `UNVERIFIED`; under ADR 0007's caps a final text, a paying account's too, can drop 3 days after its `send` call (its OQ3) |
| f03 AC8, AC12, AC14, AC15; Q8 | A notice within 1 minute of its event | Queue `messaging.send`; provider time unmeasured (open risk, MQ4) |
| f09 AC6, AC14, AC20–AC23 | Receipts and the 24-hour renewal notice, by email or text | Email by SES; text by MSG91 with numbers as `#numeric#`; the debit waits for its notice's delivery, on the date it states (Decision 7); an undelivered notice is F4 |
| f07 AC37; f10 AC14, AC19, AC20, AC22; f11 AC20, AC22–AC26 | A paid AI action ended, a fix done, late or refunded, an admin's grant, return, refund or fix: "told" by email and in-app | SES, handed over by `notifications`; each a kind in `languages` |
| Every emailed kind above, for a phone-only account (f01 AC17) | A text instead | MSG91, a kind each; India as in the f01 AC17 row |
| f08 AC22 | A remade file: in-app notice only, no email | Not sent through `messaging` |
| f12 AC4, AC6, AC9 | Every email in the app language at sending; digits 0 to 9 everywhere | `languages.t(key, lang, params)` at send time, with `languages`' formatting; `#numeric#` takes digits only |
| f12 AC7, AC8 | A book title in its own script inside an email; Urdu emails right to left | UTF-8 body and subject (E21), not in a text to India (F3); `dir="rtl"` (E25), Gmail's web bug harmless for an all-Urdu email (author's reading) |
| f12 AC27 | A fluent reader signs off every email | The test card's samples; texts too, before their templates are registered |

## Context

- **One decision:** the providers behind the one port; if one changes, a new ADR restates the other. The seller is an
  individual (owner, 2026-12-23): email asks only an account and an owned domain (E18, E23); texts to India, F1.
- **TRAI's rules for texts in India** (TCCCPR 2018, E6): every sender, the "Principal Entity", registers itself, its
  headers and content templates on an operator's DLT platform: here the owner, MSG91 bound as telemarketer (E11).
  Entity in 72 working hours, header and template in 60 minutes (E2), MSG91's header sync about 24 hours (E11). Every
  text here is "Service Implicit", from the customer's own actions, sign-in codes included, even to people who block
  service messages (E3; Vi limits "Transactional" to banks' OTPs). Links whitelisted since 1 October 2024, variable
  parts only after the `?` (E5); variables tagged since 18 November 2025 (E7, E8).
- **Nine languages** (f12: English, Hindi, Marathi, Bengali, Tamil, Telugu, Urdu, Malayalam, Kannada): SES sends
  7-bit ASCII unless told UTF-8 (E21); `dir` works in about 95% of clients (E25); Vi registers Unicode templates (E4).
- **Deliverability.** Gmail asks all senders for SPF or DKIM, reverse DNS, TLS, spam under 0.3%; above 5,000 a day,
  aligned SPF, DKIM and DMARC (E22). SES signs with DKIM (E20), its reverse DNS and TLS `UNVERIFIED`; no marketing mail.
- **ADRs 0007, 0001** (proposed, none accepted): 0007 Decision 3 and 0001 Decision 2 are carried here, not contradicted.

## Evidence

Read on 2026-12-24 unless a row says otherwise; none checked by a second party or by Phase 1 research. **Nothing
below was measured**: each is a published term, `UNVERIFIED` until the test card or an invoice reads it (Revisit when).

| # | Claim | Source / measurement | Date |
|---|---|---|---|
| E1 | Principal Entity types: "Individual", "Sole Proprietor", and others; registration step: "Provide valid business PAN, details of authorised person (mobile no. & email ID), business proofs". "POI of authorised person" and "LOA addressed to TM" are listed only under "additional documents" for Government and SEBI-certified entities | https://www.vilpower.in/faq/ | 2026-12-24 |
| E2 | "PE registration fee is INR 5,000/- (non-refundable)"; "The validity of a Principal Entity (PE) registration is 1 Year", renewal "based on terms and conditions prevailing at that time", 30 days' grace; entity approved "within 72 working hours"; header and content template "within 60 mins" each; "Header is a unique 6-digit alpha string"; a header has "lifetime validity" | same page | 2026-12-24 |
| E3 | "Service Implicit: Any messages, arising out of customer's actions or his relationship with the Sender", "will not be blocked for subscribers who have otherwise blocked service messages", examples include "OTP required for e-commerce website, app login"; one FAQ limits "Transactional" to OTPs for "a banking transaction initiated by the bank customer", another to messages within 30 minutes of a transaction | same page | 2026-12-24 |
| E4 | Templates have a fixed part and variables; "Once the template is registered, only the variable part of template can be changed"; regional templates in "All languages that support unicode functionality"; consent templates in English only | same page | 2026-12-24 |
| E5 | URLs, APKs, OTT links and call-back numbers must be whitelisted; non-whitelisted ones blocked from "October 1, 2024"; "Dynamic parameters are allowed only after the query string (?)"; no fee to register them | same page | 2026-12-24 |
| E6 | "All the Principal Entities (Sender or Businesses, Private as well Government bodies)" follow TCCCPR 2018; registered headers; registered content templates; consent for commercial messages. Page "Last Updated: 23 December, 2026" | https://trai.gov.in/advice-to-senders | 2026-12-24 |
| E7 | TRAI, 18 November 2025: "pre-tagging" of all variable components; "tagging a variable as #url# implies that the variable contains a URL"; existing templates modified "within 60 days"; then non-compliant ones "rejected and not delivered" (PTI report; TRAI's own PDF is a scan this card could not read) | https://www.theweek.in/wire-updates/business/2025/11/18/dcm110-biz-trai-commercial-sms-template.html | 2026-12-24 |
| E8 | Twilio, India: "Generic variables (e.g., {#var#}) are no longer permitted"; tags "such as #numeric# or #url#"; mismatched data rejected; domestic route needs DLT registration; international route: "No DLT registration is required", sender "overwritten with a random short number", bypasses DND; operators "append a two-letter prefix" | https://www.twilio.com/en-us/guidelines/in/sms | 2026-12-24 |
| E9 | "A one-time DLT registration fee of Rs. 5,900 in INR is required when you register on the first platform"; other platforms free | https://www.infobip.com/docs/essentials/asia-registration/dlt-registration | 2026-12-24 |
| E10 | A proprietor uses the owner's PAN; business proof: Udyam, Shop and Establishment, trade licence, and others; a letter of authorisation; Jio wants "an active GST number or another KYC document"; "₹5,900 per year including GST". A vendor's help page, not a registrar's | https://www.fast2sms.com/help/dlt-registration-without-gst-proprietorship/ | 2026-12-24 |
| E11 | "DLT is applicable to every Entity/Company"; "The Entity Registration process is paid on every telecom operator which is INR 5000 + GST for all Operators", which reads as per operator, against E9; where a signed letter cannot be given (its Q9), an "authorization letter (on company letterhead)" and a "GST certificate"; "Messages will not be delivered unless the PE–TM binding is completed"; header "synced on the Global Platform in around 24 hrs" | https://msg91.com/help/dlt-registration-in-india/dlt-faqs | 2026-12-24 |
| E12 | MSG91 India: 5,000 at ₹0.25 (₹1,250); 16,500 at ₹0.20; 30,000 at ₹0.18; "+18% GST"; "up to ₹0.13" negotiated | https://msg91.com/in/pricing/sms | 2026-12-24 |
| E13 | MSG91 credits per text: India 1, US 6, Canada 13, UK 27, UAE 58, Saudi Arabia 108, Nepal 200, Bangladesh 205, Pakistan 247; "subject to change"; a credit's rupee value not stated | https://msg91.com/help/credits/credit-count-for-different-countries | 2026-12-24 |
| E14 | MSG91 registers sender IDs per destination country; international costs "vary by destination country and route quality" | https://msg91.com/help/how-to-send-sms-worldwide | 2026-12-24 |
| E15 | MSG91: 160 Latin characters a credit; Unicode 70 = 1, 134 = 2, 201 = 3. Twilio: UCS-2 70 a segment, 67 when split | https://msg91.com/help/more/what-is-the-character-limit-for-a-single-credit-in-english-unicode-how-is-credit-calculated · https://www.twilio.com/docs/glossary/what-is-ucs-2-character-encoding | 2026-12-24 |
| E16 | Twilio, outbound to India: $0.0832 a segment | https://www.twilio.com/en-us/sms/pricing/in | 2026-12-24 |
| E17 | SES: "$0.10 / 1,000 emails"; "$0.12 per GB of attachment data"; new AWS customers "up to $200 in AWS Free Tier credits" | https://aws.amazon.com/ses/pricing/ | 2026-12-24 |
| E18 | SES sandbox: verified recipients only, 200 a day, 1 a second; production access requested as Marketing or Transactional with the website's URL; "initial response to your request within 96 hours", and "if we need to obtain additional information from you, it might take longer"; From identities must be verified; account-level suppression exists; attachments: SES recommends a link instead | https://docs.aws.amazon.com/ses/latest/dg/request-production-access.html | 2026-12-24 |
| E19 | SES API and SMTP endpoints in Asia Pacific (Mumbai), `ap-south-1` | https://docs.aws.amazon.com/general/latest/gr/ses.html | 2026-12-24 |
| E20 | Easy DKIM adds "a 2048-bit DKIM key to every email"; DNS records on the domain are needed | https://docs.aws.amazon.com/ses/latest/dg/send-email-authentication-dkim-easy.html | 2026-12-24 |
| E21 | SES "uses 7-bit ASCII by default. If the text includes characters outside of the ASCII range, you have to specify a character set", e.g. `UTF-8` | https://docs.aws.amazon.com/ses/latest/APIReference-V2/API_Content.html | 2026-12-24 |
| E22 | Gmail, from 1 February 2024: all senders SPF or DKIM, PTR records, TLS, spam rate below 0.3%; above 5,000 a day SPF, DKIM and DMARC (policy "can be set to none"), From aligned with SPF or DKIM; one-click unsubscribe for "Marketing messages and subscribed messages" | https://support.google.com/a/answer/81126 | 2026-12-24 |
| E23 | Resend: Free 3,000 a month, 100 a day; Pro $20 a month for 50,000, $0.90 per extra 1,000; "Resend sends emails using a domain you own" | https://resend.com/pricing · https://resend.com/docs/dashboard/domains/introduction | 2026-12-24 |
| E24 | Postmark: Developer 100 a month, "No overages"; Basic $15.00 a month from 10,000, $1.80 per extra 1,000 | https://postmarkapp.com/pricing | 2026-12-24 |
| E25 | `@font-face`: Gmail webmail "Not supported" (tested 2023-12-19). `dir`: about 95% of clients; Gmail webmail applies `rtl` to the whole email if it holds right-to-left text (tested 2021-11-01) | https://www.caniemail.com/features/css-at-font-face/ · https://www.caniemail.com/features/html-dir/ | 2026-12-24 |
| E26 | Udyam: "Registration Process is totally free"; "fully online, paperless and based on self-declaration"; "Having PAN and GSTIN (As per applicablity of CGST Act 2017 and as notified by the ministry of MSME" … "is required for Udyam Registration with effect from 01.04.2021" (the page's spelling) | https://udyamregistration.gov.in/ | 2026-12-24 |
| E27 | ₹92.31 = $1 on 18 December 2026 (`ai-cost` C7.1, PARTIAL; the rate and date are its safe form). Calcs: $0.0001 × 92.31 = ₹0.0092; $20 → ₹1,846; $15 → ₹1,385; $0.0832 → ₹7.68; 2 × 7.68 = ₹15.36; 2 × 0.25 × 1.18 = ₹0.59; 247 × 0.25 = ₹61.75, × 1.18 = ₹72.9 (our reading of a credit, MQ2) | https://api.frankfurter.dev/v1/latest?base=USD&symbols=INR | 2026-12-18 |
| E28 | AWS End User Messaging: per-country SMS prices in a downloadable CSV; "To qualify for the local route price, you must comply with India specific regulations" | https://aws.amazon.com/end-user-messaging/pricing/ | 2026-12-24 |
| E29 | SES quotas: in the sandbox 200 emails per 24 hours and 1 a second; "If your account is out of the sandbox, this number varies based on your specific use case"; adjustable | https://docs.aws.amazon.com/ses/latest/dg/quotas.html | 2026-12-24 |
| E30 | MSG91: the balance shows in the dashboard's "Balance" option, "the current balance in all the SMS types"; no balance API or low-balance alert described there. Its API reference lists "Check WhatsApp Prepaid Balance" and "Check RCS Prepaid Balance"; its SMS section lists send, templates, logs and analytics, no balance call. Its GitHub Node library has `getBalance` per route (1 promotional, 4 transactional, 106 SendOTP) returning `msgCount`, undated (`UNVERIFIED` as current) | https://msg91.com/help/MSG91/how-to-check-balance-in-msg91 · https://docs.msg91.com/whatsapp · https://docs.msg91.com/rcs · https://docs.msg91.com/sms · https://github.com/MSG91/MSG91-node | 2026-12-24 |
| E31 | SES: sending to an address on the account-level suppression list, "SES accepts the message, but doesn't send it"; an address that "shouldn't be on the list", "you can remove it by using DeleteSuppressedDestination"; event publishing gives `Delivery`, "when Amazon SES delivered the email to the recipient's mail server", and `Bounce` events, `Permanent` subtypes including `OnAccountSuppressionList` | https://docs.aws.amazon.com/ses/latest/dg/sending-email-suppression-list.html · https://docs.aws.amazon.com/ses/latest/dg/event-publishing-retrieving-sns-contents.html | 2026-12-24 |
| E32 | MSG91 delivery webhook "On Report Received": "real-time delivery reports, including success/failure status"; "1 = Delivered", "2 = Failed", "16 & 25 = Rejected"; "not triggered for messages in a Pending status". DLT failure reasons include "DLT Scrubbing Failed" and "Template not matched on DLT", "visible on MSG91 logs and reports" (that they come after the API accepts the text is our reading, `UNVERIFIED`) | https://msg91.com/help/webhook-new/how-to-receive-sms-delivery-reports-via-webhook-new · https://msg91.com/help/delivery-report/dlt-related-failure-reasons | 2026-12-24 |

## Revisit when

- MSG91 answers MQ1 no: reopen A3 and A4.
- ADR 0007's three conditions hold (OQ2 no; Google confirms in writing that its sending needs no DLT registration of
  ours; OQ6 answered): a new ADR supersedes Decision 3's India bullet and Decision 4 for India, with OQ6's answer.
- MQ2 shows a credit above ₹0.25 abroad, or texts pass ₹1 per delivered book in a month (invoice): reopen A4, F2. MQ2
  or MQ6 answered, E13 changed, or an invoice 10% off for a country: update the table or balance reading (no new ADR).
- AWS refuses SES production access, or has not granted it 7 days before launch: take A1.
- The test card or Gmail Postmaster shows spam at 0.3%+ (E22), or SES mail in spam with DKIM, SPF, DMARC passing: A2.
- Sending passes 5,000 emails a day to Gmail: move DMARC past `p=none` (E22) in a new ADR if the policy matters then.
- TRAI or operators change DLT rules (categories, tags, fees, routes), or MQ3 finds a free-text tag: Decision 3, F3.
- ADR 0007 is superseded by one that has a sign-in provider send codes in any other case: supersede Decision 4.
- The test card times a send past f03 AC8's minute (reopen that channel's provider), finds a delivered message with
  no delivery report (reopen `Sent`, Decision 7), or shows a price, limit or time other than E2, E12, E15, E17 or
  E18: correct them in a new ADR, superseding this one if the decision fails.
