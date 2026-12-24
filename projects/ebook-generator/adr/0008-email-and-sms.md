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

Who chose what: the individual seller and core-first order are the owner's (2026-12-23, `board/HANDOFF.md`); the
`messaging` module is the module map's (A8). **Every other choice is the author's**, the owner's only if accepted at
the Phase 4 gate; the most questionable are marked "(author's choice)". `E<n>` is a row of [Evidence](#evidence).
**Nothing was measured**: this card may open no account, so every price, limit and time below is a published term.

## Decision

1. **Port and boundary.** `messaging` (rank 1) holds the port: `send(contact, lang, kind, params, {key?, pool?})`,
   `contact` an email address or an E.164 phone number. An address goes to `messaging/adapters/ses/`, a number to
   `messaging/adapters/msg91/`; a fake serves tests. Only those adapters import an AWS or MSG91 library; `index.ts`
   has the app's own types (contact, kind, pool, key, result `sent | refused | queued`). Every word comes from
   `languages`; `messaging` keeps no contact once a message is sent or dropped (module map).
2. **Email: Amazon SES**, API v2, region Asia Pacific (Mumbai), `ap-south-1` (E19), from a domain the owner owns
   (OQ1), with Easy DKIM's 2048-bit key (E20), a custom MAIL FROM subdomain so SPF aligns, and DMARC at `p=none` from
   the first send (E22). Production access is requested as "Transactional" once the domain is verified, at least 14
   days before launch: AWS answers within 96 hours, longer if it needs more information (E18); A1 takes over if
   access is not granted 7 days before launch. The request asks for 10,000 emails a day and 10 a second, which every
   email shares (author's choice, far above launch traffic, `UNVERIFIED`); out of the sandbox AWS sets both "based
   on your specific use case" (E29). Each email has an HTML and a plain-text part, charset UTF-8 (E21), `lang` and
   `dir` from `languages.dir(lang)` (E25); no web font, no attachment (a link instead), no tracking (author's choice).
3. **Text messages: MSG91**, one prepaid account, for every number in every country (E12–E14).
   - **India** (+91), if the owner registers (OQ2; if not, [F1](#findings-for-the-owner)): the owner registers on one
     operator's DLT platform as Principal Entity, one 6-letter header, and one content template per message kind and
     language, of type **Service Implicit** (E3), then binds MSG91 as the telemarketer (E11). Templates carry
     `#numeric#` variables and at most one link (author's choice: no source read limits the count), a `#url#` variable
     (E7, E8) whose fixed part (domain and path) is whitelisted and whose parameters come after the `?` (E5): a text
     about a book links to it in My Library (f03 AC8). No title or other free text ([F3](#findings-for-the-owner)).
   - **Elsewhere:** MSG91's international route, priced per country (E13, [F2](#findings-for-the-owner)).
4. **Sign-in messages** (codes, email links, verification and reset links) go through the same port: `accounts` sends
   them through `messaging` (module map A8; ADR 0007 Decision 3). **They never wait behind other mail** (ADR 0007;
   the method is the author's choice): `send` tries one at once, inside the request that asked for it; if the
   provider refuses or times out, it goes to queue `messaging.signin`, which holds sign-in kinds only, until sent or
   until its code or link expires (10 minutes or 1 hour, f01 AC8, AC13). ADR 0007's queue entry holding "a live link
   or code until sent" is then one of `messaging.signin`. Other kinds go to `messaging.send`. A "no" to OQ2: F1 (c).
5. **Order of work** (core first, owner 2026-12-23): the core needs the SES adapter only; MSG91 and DLT come with F1's
   phone sign-in. DLT takes days (E2, E11), so the owner starts it when phone sign-in is planned, not built.
6. **Failure.** A send the provider refuses or times out is retried from `messaging.send` (module map), a sign-in
   kind from `messaging.signin` (Decision 4); no second provider for either channel (author's choice; Revisit when).
7. **Pools, shares, parts, outcomes and the balance**: `messaging`'s side of ADR 0007's §Limits. The pools (L4, L6,
   L7), their code and notice shares, each share's cheap and dear part, every size, and the order and 3-day life of
   queued notices are ADR 0007's; this ADR says only what `messaging` decides and stores.
   - **Deciding.** A text names its pool (`new`, `unpaid` or `paid`); `messaging` takes the share from the kind (a
     sign-in code draws on codes, any other kind on notices; `new` has codes only) and the part from the price (dear
     above ₹5, else cheap). If the text would take its part past the day's size (days from midnight IST), a code is
     `refused`, naming the limit and when it lifts, and a notice is `queued` (ADR 0007). An email draws on no part.
   - **Storing.** Table `messaging_pools`, a row per day, pool, share, part and country code: spend in paise, texts
     sent, no contact. A part's spend sums its rows; the owner's alert reports per part and country from them.
   - **Outcomes** (author's choice). `send(…, {key?, pool?})`: the caller's `key` is also the job key, so one send per
     key. For every send with a key, on any channel and through every retry, `messaging` publishes exactly one event
     on `messaging.events`, with the key and no contact: `Sent(key)` once the provider has accepted the message, in
     the job step after that acceptance (a crash can repeat a send, never report one that did not happen);
     `Dropped(key)` when a code is refused, a queued notice ages out (ADR 0007), or an email or text still fails 3
     days after its first try.
   - **A debit waits for its notice** (f09 AC14, AC24; ADR 0001 Decision 2). `billing` (rank 4) calls
     `notifications.notify(userId, kind, params, {key})` (rank 3), one key per renewal or retry notice, and
     `notifications` passes it to `messaging.send` (rank 1) with the contact it picks, email or a phone-only text.
     `billing` subscribes to `messaging.events` (events point up, as the map allows) and raises that debit only
     after `Sent(key)`, 24 hours or more after it; no `Sent(key)`, no debit. A `Dropped` notice's effect on the plan
     is not decided here. No other caller waits on an outcome: sign-in reads `send`'s result; AC28's text needs none.
   - **Price** (internal; `priceOf` is not in `index.ts`). For a number: credits per text for its country (E13) ×
     credits for the kind's longest wording in any of the nine languages with its longest variable values (`#url#`,
     `#numeric#`) (E15; an upper bound, author's choice) × rupees per credit of the last pack (E12) × 1.18 GST (E12).
     Abroad, a credit's rupee value and 70 Unicode characters a credit are India's, assumed until MQ2 (`UNVERIFIED`).
     A country with no row pays the dearest row's price (author's choice). The table, in config, gives each row's
     source and date; the owner updates it after a pack at a new price, when E13 changes, or an invoice differs.
   - **The balance.** `messaging` emails the owner when the MSG91 balance falls below three days of the pools' caps
     (₹6,000 under ADR 0007's OQ3 (a)); the owner tops it up by hand (ADR 0007). MSG91 shows the balance in its
     dashboard and documents no balance API (E30): how `messaging` reads it is `UNVERIFIED` (MQ6). Until MQ6 answers,
     it estimates: the balance the owner enters at each top-up, less `messaging_pools`' spend since (all texts pool).

## Findings for the owner

Gaps between what the spec asks and what the rules or prices allow. Each needs the owner's answer; none is changed here.

| # | Gap | Criteria hit | Options for the owner | Blocks |
|---|---|---|---|---|
| F1 | **DLT asks for business papers.** Vi lists "Individual" and "Sole Proprietor" as Principal Entity types, but its registration steps ask for a "valid business PAN", the authorised person's mobile and email, and "business proofs" (E1); MSG91 mentions an authorisation letter "on company letterhead" and a "GST certificate" in one case (E11). Whether an unregistered individual with a personal PAN and no business proof is accepted is not stated anywhere read (`UNVERIFIED`, DQ1). A vendor says a proprietor uses their own PAN and names Udyam, Shop & Establishment or a trade licence as business proof, and that Jio wants a GST number or another KYC paper (E10). Udyam is free, online and by self-declaration, and asks for PAN, and for GSTIN "As per applicablity of CGST Act 2017" (E26), so a seller not liable to GST may not need one (`UNVERIFIED`; ADR 0001's AQ1). The owner's answer is OQ2, which is ADR 0007's OQ1 word for word | f01 AC8, AC17, AC28 for numbers in India | (a) apply as an Individual first and ask the registrar (DQ1); (b) get a Udyam certificate first: free, and it is also one of the two papers ADR 0001's sole-proprietorship route needs (ADR 0001 OQ1); whether it needs GST is ADR 0001's AQ1; (c) do not register: then sign-in codes to Indian numbers can go through Firebase instead (ADR 0007's OQ1), which ADR 0007 reopens only once Google confirms in writing that its sending needs no DLT registration of ours and OQ6 is answered (its Revisit when). Firebase sends sign-in codes only, so the other texts a phone-only user in India must get (book ready, delayed, refunded, and the final message after deleting the account; f01 AC17, AC28) would have no sender: OQ6 asks the owner, and this ADR does not answer it | Phone sign-in and texts in India only; the core launch has neither |
| F2 | **A text abroad can cost more than the book.** MSG91 charges per destination in credits: India 1, US 6, UK 27, UAE 58, Saudi Arabia 108, Nepal 200, Bangladesh 205, Pakistan 247 (E13). If a credit is worth an Indian text (₹0.25, E12; our reading, `UNVERIFIED`, MQ2), one text to Pakistan costs about ₹61.75 + 18% GST = ₹72.9, and a sign-in code costs the same. f01 Q8 allows phone codes from any country | f01 AC8, AC17 (phone accounts outside India) | (a) accept the cost; (b) allow phone sign-in only from a list of countries the admin keeps: a spec change to f01 AC8; (c) rely on ADR 0007's daily caps on every text (its OQ3), which bound a day's spend, not one text's price | Phone sign-in abroad only; `p4-17` meets the same cost for codes |
| F3 | **A text in India cannot name the book.** Since TRAI's direction of 18 November 2025, every template variable must be tagged by type, and generic variables are refused (E7, E8). `#url#` and `#numeric#` are confirmed (E7, E8); a tag for free text in any script, such as a book title, is not (`UNVERIFIED`, MQ3) | f03 AC8 ("naming the book") and f12 AC6, AC7 for phone-only accounts | (a) a text gives the order number (`#numeric#`) and the link to the book (Decision 3), and the in-app notice names the book (recommended by the author); (b) wait for MQ3, and name the book if a tag allows it | Phone-only accounts only |

## Open questions

Each can be sent as it stands.

**The owner.**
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
- OQ6 (only if OQ2 is no) — "Firebase can send sign-in codes, but it sends no other text. How should a user in
  India who signed up by phone, with no email address, receive the other texts: book ready, delayed, refunded,
  and the final message after deleting the account (f01 AC17, AC28)?"

**MSG91.**
- MQ1 — "Can an individual with no registered business open a prepaid account for DLT texts in India and abroad?"
- MQ2 — "What is one international credit worth in rupees, and is a Unicode text abroad 70 characters a credit?"
- MQ3 — "Which DLT variable tag lets a template carry free text in an Indian script, such as a book title?"
- MQ4 — "On your service-implicit route, how long does a text usually take from the API call to the handset?"
- MQ5 — "How long do you keep a recipient's number in your send logs and reports, and can I delete it on request?"
- MQ6 — "Is there an API that returns my account's remaining prepaid balance, and do you send a low-balance alert?"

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
- DLT: ₹5,000, non-refundable, valid one year (E2); ₹5,900 with GST (E9). E9 calls it one-time; E2 and E10 say a
  year. E9 says later platforms are free; E11 reads as ₹5,000 + GST per operator. DQ2 asks which.

**Constraints this imposes**
- No module but `messaging`'s two adapters imports an AWS or MSG91 library or sees their types (Decision 1).
- **A text's wording in India is frozen by its registration.** Only a template's variables may change (E4), so any new
  wording is registered on DLT and approved (within 60 minutes, E2) before the release that uses it. The DLT template
  id lives in `languages`' catalogue beside its wording (author's choice), so a wording change stays one module's
  (module map §Boundary test); a test fails when a template's registered text and the catalogue's differ.
- About 13 text kinds (f12 AC6's list, the renewal notice of f09 AC14, plan paused, a sign-in code) in 9 languages
  is about 117 templates for the owner to register (`UNVERIFIED` count; the feature cards fix the kinds).
- Texts in India carry numbers only as `#numeric#` variables, with dots, dashes and currency signs in the fixed text
  (a date as three numbers, a dollar amount as two), and at most one link (author's choice): its domain and path
  fixed and whitelisted, anything that varies, such as the book's id, after the `?` (E5, E7, E8). So the app's
  routes give each book a library address of that shape.
- Emails use the reader's own fonts: Gmail ignores web fonts (E25). Urdu may show in a Naskh face, not Nastaliq
  (`UNVERIFIED`); Gmail on the web sets a whole email right to left if it holds any right-to-left text (E25).
- An email never attaches a book or a receipt file; it links to the app (author's choice; SES advises links, E18).

**Follow-ups** (not yet carded; the coordinator files them)
- Module map (with ADR 0007's): `send(…, {key?, pool?}) → sent | refused | queued`; `notify(…, {key?})`; queues
  `messaging.signin`, `messaging.events` (`billing` subscribes); `messaging_pools` rows per day, pool, share, part,
  country (no contact, nothing to erase); `priceOf` leaves `index.ts`.
- `p4-11` cost model: messaging per book, per channel and country, from the rows above.
- A test card once the owner has the domain and accounts: verify the domain in SES; send each core email in English
  and Hindi (then all nine) to Gmail on Android, iOS and the web and to Outlook; time each against f03 AC8's minute;
  the native readers check them (f12 AC27). Later, one text per language through MSG91 on the DLT route.

**Open risks** (no prototype: this card may open no account)
- SES grants production access to an individual's new site (E18); MSG91 accepts an individual (MQ1); the registrar
  accepts one without business proof (F1, DQ1); email and texts arrive within f03 AC8's minute (MQ4, untimed); every
  phone in use shows all eight Indian scripts in an email and a text (`UNVERIFIED`; the test card checks).
- SES and MSG91 keep their own logs of where they sent, and SES a suppression list of bounced addresses (E18); how
  long, and whether that breaks f01 AC28's "the address or number is not kept", is not read (MQ5, SQ1).

## Spec fit

| Criteria | What messaging must do | How |
|---|---|---|
| f01 AC6, AC13, AC14 | Email a verification, sign-in or reset link in the user's language, without delay | SES, through `accounts`, sent at once (Decision 4) |
| f01 AC8, AC13 | Text a one-time code to any country | MSG91; India by DLT template, or Firebase on ADR 0007's conditions if OQ2 is no (F1); abroad at F2's price |
| f01 AC17 | The same notices by text for a phone-only account | MSG91; a link to the book. In India only if the owner registers (F1), one template per kind and language, and no title (F3) |
| f01 AC28 | A final email or text, then keep no address or number | `messaging` keeps nothing after sending (module map); SES and MSG91 keep their own send logs: how long is `UNVERIFIED`; under ADR 0007's caps a never-paid account's final text can be dropped after 3 days (its OQ3) |
| f03 AC8, AC12, AC14, AC15; Q8 | A notice within 1 minute of its event | Queue `messaging.send`; provider time unmeasured (open risk, MQ4) |
| f09 AC6, AC14, AC20–AC23 | Receipts and the 24-hour renewal notice, by email or text | Email by SES; text by MSG91 with numbers as `#numeric#`; the debit waits for its notice's `Sent(key)` (Decision 7) |
| f07 AC37; f10 AC14, AC19, AC20, AC22; f11 AC20, AC22–AC26 | A paid AI action ended, a fix done, late or refunded, an admin's grant, return, refund or fix: "told" by email and in-app | SES, handed over by `notifications`; each a kind in `languages` |
| Every emailed kind above, for a phone-only account (f01 AC17) | A text instead | MSG91, a kind each; India as in the f01 AC17 row |
| f08 AC22 | A remade file: in-app notice only, no email | Not sent through `messaging` |
| f12 AC4, AC6 | Every email in the app language at sending | `languages.t(key, lang, params)` at send time |
| f12 AC7 | A book title in its own script inside an email | UTF-8 body and subject (E21); not in a text to India (F3) |
| f12 AC8 | Urdu emails right to left | `dir="rtl"` (E25); Gmail's web bug is harmless for an all-Urdu email (author's reading) |
| f12 AC9 | Digits 0 to 9 everywhere | `languages`' formatting; `#numeric#` takes digits only |
| f12 AC27 | A fluent reader signs off every email | The test card's samples; texts too, before their templates are registered |

## Context

- **One decision:** the providers behind the one messaging port; if one changes, a new ADR restates the other.
- **The seller is an individual** (owner, 2026-12-23). Email providers ask only for an account and a domain the sender
  owns (E18, E23). Texts to Indian numbers are where an individual meets paperwork: F1.
- **TRAI's rules for texts in India** (TCCCPR 2018 and its directions): every sender of commercial communication, the
  "Principal Entity", registers itself, its headers and its content templates on an operator's DLT platform (E6):
  here the owner, with MSG91 bound as telemarketer (E11). Entity in 72 working hours, each header and template in
  60 minutes (E2), MSG91's header sync about 24 hours (E11); cost in E2, E9, E10. The Vi FAQ defines "Transactional"
  two ways, one limited to banks' OTPs; "Service Implicit" covers messages from the customer's own actions, sign-in
  codes included, and reaches people who block service messages (E3): every text here is Service Implicit. Links
  are whitelisted since 1 October 2024, variable parts only after the `?` (E5); variables tagged since 18 November
  2025 (E7, E8).
- **Nine languages and scripts** (f12): English, Hindi, Marathi, Bengali, Tamil, Telugu, Urdu, Malayalam, Kannada. SES
  sends 7-bit ASCII unless told UTF-8 (E21); `dir` works in about 95% of clients, web fonts do not reach Gmail (E25).
  A non-Latin letter makes a text Unicode, 70 characters a credit (E15); Vi registers Unicode templates (E4).
- **Deliverability.** Gmail asks every sender for SPF or DKIM, reverse DNS, TLS and a spam rate under 0.3%; above 5,000
  a day, SPF, DKIM and DMARC with the From domain aligned (E22). SES signs with DKIM (E20); its servers' reverse DNS
  and TLS are `UNVERIFIED`. One-click unsubscribe is for marketing and subscribed mail (E22); the app sends none.
- **Sign-in, settled by ADR 0007** (proposed; its Decision 3): codes and links go through `messaging`, MSG91 included.
  A "no" to OQ2 (ADR 0007's OQ1) is F1 (c), in ADR 0007's terms; every other message stays as decided here.
- **ADR 0001** (proposed, not accepted) has the app send its own 24-hour notice before each debit (its Decision 2);
  this ADR carries that notice and contradicts nothing in it. No ADR is accepted yet.

## Evidence

Read on 2026-12-24 unless the row says otherwise; none checked by a second party; no Phase 1 research covered
messaging. **No price, limit or time below was measured**: each is a published term, `UNVERIFIED` as a measurement
until the test card in Follow-ups or the first invoice reads it ([Revisit when](#revisit-when), last trigger).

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
| E30 | MSG91: the balance shows in the dashboard's "Balance" option, "the current balance in all the SMS types"; no balance API or low-balance alert described | https://msg91.com/help/MSG91/how-to-check-balance-in-msg91 | 2026-12-24 |

## Revisit when

- MSG91 answers MQ1 no: reopen A3 and A4.
- All three of ADR 0007's conditions hold: (1) the owner answers OQ2 (ADR 0007's OQ1) no; (2) Google confirms in
  writing that its sending needs no DLT registration of ours; (3) OQ6 is answered. Then ADR 0007 reopens Firebase
  for codes to India only (its Revisit when); write a new ADR superseding Decision 3's India bullet and Decision 4
  for India, with the owner's answer to OQ6 for the other texts.
- MQ2 shows a credit worth more than ₹0.25 abroad, or texts cost more than ₹1 per delivered book in a month (read from
  the invoice): reopen A4 and F2. MQ2 or MQ6 answered, E13 changed, or an invoice off the price table by more than
  10% for a country: update the table or the balance reading (Decision 7; data, no new ADR).
- AWS refuses SES production access, or has not granted it 7 days before launch: take A1.
- The test card, or Gmail Postmaster Tools, shows a spam rate at or above 0.3% (E22), or SES mail in spam with
  DKIM, SPF and DMARC passing: reopen A2.
- Sending passes 5,000 emails a day to Gmail: move DMARC past `p=none` (E22) in a new ADR if the policy matters then.
- TRAI or the operators change the DLT rules (categories, tags, fees, international routes), or MQ3 finds a free-text
  tag: revisit Decision 3 and F3.
- ADR 0007 is superseded by one that has a sign-in provider send codes in any other case: supersede Decision 4.
- The test card times a send past f03 AC8's minute (reopen that channel's provider), or shows a price, limit or time
  other than E2, E12, E15, E17 or E18: correct them in a new ADR, superseding this one if the decision fails.
