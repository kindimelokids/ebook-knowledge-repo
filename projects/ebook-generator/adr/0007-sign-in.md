---
id: 0007
title: Run sign-in inside the app with the Better Auth library in the accounts adapter; the app sends every code and link itself through messaging
status: proposed
date: 2026-12-24
deciders: s-Prashants-MacBook-Pro-fad310b9 (author), amit (accepts or rejects at the Phase 4 gate)
modules: [accounts]   # also constrains messaging (sign-in kinds it must carry) and app (one route file)
supersedes:
---

# ADR-0007 — Run sign-in inside the app with the Better Auth library in the accounts adapter; the app sends every code and link itself through messaging

## INDEX
1. [Decision](#decision) — read this alone if you only need the outcome
2. [What this means for p4-18](#what-this-means-for-p4-18) — the messages sign-in needs, DLT included
3. [Cost of a phone-code sign-in in India](#cost-of-a-phone-code-sign-in-in-india) — the arithmetic per route
4. [Limits on sending codes](#limits-on-sending-codes) — what stops SMS pumping, and the worst day's cost
5. [Alternatives rejected](#alternatives-rejected) — each with what would change our mind
6. [Spec fit](#spec-fit) — feature-01, criterion by criterion
7. [Consequences](#consequences) — costs, the database boundary, constraints, follow-ups, risks
8. [Context](#context) — the forces
9. [Open questions](#open-questions) — for the owner only
10. [Evidence](#evidence) — every fact, with its source and date
11. [Revisit when](#revisit-when) — the triggers that reopen this

Who chose what: the four methods, their lifetimes and limits are the owner's (SPEC F1, f01 Q1–Q12), as are the
individual seller and core-first order (2026-12-23, `board/HANDOFF.md`); `messaging` is the module map's (A8). **Every
other choice is the author's**, marked "(author)", the owner's only if accepted at the Phase 4 gate. `E<n>`: [Evidence](#evidence).

## Decision

1. **Library, not a hosted service.** `accounts` runs sign-in with Better Auth, an MIT-licensed library (E1), in the
   Next.js app. Users, identities, sessions and pending codes and links live in our database (ADR 0006) under the
   `accounts_` prefix (E2); no sign-in service keeps our user records. Better Auth reaches it **only through our own
   adapter** over `db.tx` and `db.query` (E28), with no driver of its own ([Database boundary](#consequences)).
2. **The four methods of SPEC F1, by Better Auth's own parts:** Google by its Google provider, with only the
   `openid`, `email` and `profile` scopes (E3, E4); email link by its magic-link plugin (E5); phone code by its
   phone-number plugin (E6); email and password by its email-and-password part, scrypt-hashed, 8 to 128 characters
   (E7). The core launch turns on Google and email link; password and phone code follow in F1 (module map §Core-first).
3. **The app sends every sign-in message.** Better Auth sends nothing: it hands the link, token or code to a
   callback (E5, E6, E7). Each callback in the adapter calls `messaging.send(contact, lang, kind, params)`, so the
   wording of every link, code and reset message lives in `languages`, in the user's language.
4. **Settings the spec fixes** (author's mapping): code life 600 s and 6 digits (E6); email link 3600 s, consumed on
   first use (E5); reset link 3600 s, a stored token consumed once (E27). The library's **verification link is not
   one-time**: it is an unstored signed token, and opening it for an address already verified returns success (E27). So
   `accounts` keeps **its own one-time record** for every link it sends (verify, reset, email link): the token's hash,
   kind, issue time, and when it was used or voided. Each link opens an `accounts` route that refuses a used, voided or
   expired record with that reason (AC7, AC13, AC31) before handing the token on. A fresh sign-in of 600 s before
   deletion (AC18; E8); Google links to the account with its confirmed address (E8), and an email link reaches the
   account with its address (AC9). A phone-code account gets a placeholder address under the reserved `.invalid` domain
   (author; E6, E26), so nothing is ever mailed to it. Limits ([L1–L7](#limits-on-sending-codes)) live in the database:
   each Vercel instance has its own memory (E9). Database sessions, no cookie cache: deletion signs out all (AC23; E10).
5. **Boundary.** Only `accounts/adapters/better-auth/` imports `better-auth`. `index.ts` keeps the map's interface
   in app types (`signIn(method, proof)`, `method` one of `google`, `emailLink`, `password`, `phoneCode`), plus
   `handle(request: Request): Promise<Response>`, which the route file `src/app/api/auth/[...all]/route.ts` calls
   (E11). The sign-in screens are `accounts` screens; the browser client is imported there only.

## What this means for p4-18

The map's finding (p4-01 round 1, 4): no path kept sign-in wording in `languages`. Now `accounts` calls `messaging`, and
**the chosen option sends no message of its own**: `messaging` carries `signInLink`, `verifyEmail`, `resetPassword`
(emails, 1 hour, once: AC6, AC13, AC14) and `signInCode` (SMS, any country, 10 minutes, once: AC8). For p4-18: a sign-in
message must not wait behind other mail; the owner is the sender TRAI regulates, with a principal entity, header and
template per message and language (E12–E14), so a Hindi wording change is a `languages` edit **and** a new DLT template
([OQ1](#open-questions)); queue entries are deleted once sent; provider logs are p4-18's (AC28).

## Cost of a phone-code sign-in in India

One sign-in sends one SMS; a resend another. ₹92.31 = $1, 18 December 2026 (`ai-cost` C7.1, safe form). Published
prices, **not measured** (this card may open no account): each is `UNVERIFIED` as a measurement until the first SMS
bill ([Revisit](#revisit-when)). Indian tax on a foreign bill is research row 42, for an accountant.

| Route | Price per SMS (source) | ₹ per SMS | ₹ per sign-in, 1 SMS | ₹ with 1 resend | Fixed |
|---|---|---|---|---|---|
| Our own sending, MSG91 (an example for p4-18) | ₹0.25 + 18% GST at the 5,000 tier (E15) | 0.25 × 1.18 = **0.30** | 0.30 | 0.59 | DLT ₹5,900 per operator registration (E14), `UNVERIFIED` for an individual |
| Our own sending, Twilio | $0.0832 per segment (E16) | 0.0832 × 92.31 = **7.68** | 7.68 | 15.36 | none stated |
| Firebase / Identity Platform sends (A1) | $0.07 per SMS to India; 10 a day free (E17) | 0.07 × 92.31 = **6.46** | 6.46 | 12.92 | none |
| Clerk sends (A2) | "market rate" outside US and Canada; Pro $25 a month (E18) | `UNVERIFIED` | `UNVERIFIED` | `UNVERIFIED` | $25 a month |

Against a ₹20 Basic book (SPEC C8), an Indian-route SMS is about 1.5% of a sale, Firebase or Twilio a third.
Sessions last 7 days, renewed on use (E10): about one code a week per device (author's reading). Google and email
links send no SMS; Google's OAuth client has no published price (`UNVERIFIED`, E4); an email's price is p4-18's.

## Limits on sending codes

A code costs money before any proof; f01 AC8 allows any country (Pakistan ₹72.9, ADR 0008 F2, `UNVERIFIED`). The library
limits wrong entries per code (E6) and requests per IP briefly (E9), not codes per number, so SMS pumping could drain
the balance. `accounts` owns L1–L3 and L5, who may ask (counts in `accounts_rate_limits`); **`messaging` owns the money
pools L4, L6, L7**, as every text passes through it; the caller names it: `new`, `unpaid` or `paid` (author). A
requester is one IP address past L1. **No requester can use up another's per-number limit, and every text a user can
trigger draws on a capped part; traffic or abuse can spend a part, which then refuses others: OQ3.**

| # | Limit | Value | Whom it can refuse |
|---|---|---|---|
| L1 | Bot check on every code or email-link request | Cloudflare Turnstile through Better Auth's captcha plugin, `endpoints` set to those requests (E29); free (E30) | Only a person who fails the check, who may retry |
| L2 | Per number (or address) **and requester** | 1 a minute; 3 a day; a resend counts (Firebase allows 5 in 4 hours, E31) | Only that requester, for that number |
| L3 | Per requester, **new numbers and addresses only** | 10 an hour | A sign-up behind a busy shared address, such as a carrier's |
| L4 | **New numbers only**, all requesters | Codes to numbers with no account: ₹1,000 a day, in a cheap and a dear part (below); known numbers are never counted or stopped | Phone sign-ups whose part is spent, until midnight IST; Google and the email link still make an account |
| L5 | Per **known** number, across requesters | 9 a day, three times L2, so no one requester can use it up | Its owner, only if three or more addresses flooded it |
| L6 | Known numbers whose account has **not yet paid** | Every text to them, in two separate shares: codes ₹175 a day; notices, the AC28 final text included, ₹325 a day; each in a cheap and a dear part | Codes: those users whose part is spent, until midnight IST. Notices: they wait (below) |
| L7 | Known numbers whose account **has paid** at least once | As L6: codes ₹175 a day; notices ₹325 a day; each in a cheap and a dear part | As L6, for paying users; dear-country users also with no attacker (below) |

**Cheap and dear parts.** Every share is split: texts priced above ₹5 draw only on its dear part, the rest only on its
cheap part, so **dear-country traffic never refuses a user in India or another cheap country**, nor cheap a dear one.
Normal traffic can still spend a part. Per day, texts each part allows before refusing: codes at one credit (₹0.295; PK
₹72.9, SA ₹31.9, AE ₹17.1, UK ₹7.97; 0008 E13, `UNVERIFIED`), **notices at three** (0008 Decision 7 and E15: ₹0.885; PK
₹218.6, SA ₹95.6, AE ₹51.3, UK ₹23.9; US ₹5.31, so dear), `languages` keeping a code within 70 Unicode characters filled
and a notice within 201 (author); (b) a quarter. **Each (a) dear notice part holds one notice to Pakistan, dearest.**

| Share | (a) dear ₹ | (a) dear texts: PK · SA · AE · UK | (a) cheap ₹ · India texts | (b) dear: PK · SA · AE · UK | (b) cheap · India |
|---|---|---|---|---|---|
| L4 codes | 300 | 4 · 9 · 17 · 37 | 700 · 2,372 | 1 · 2 · 4 · 9 | 175 · 593 |
| L6 codes | 75 | 1 · 2 · 4 · 9 | 100 · 338 | 0 · 0 · 1 · 2 | 25 · 84 |
| L6 notices | 220 | 1 · 2 · 4 · 9 | 105 · 118 | 0 · 0 · 1 · 2 | 26.25 · 29 |
| L7 codes | 75 | 1 · 2 · 4 · 9 | 100 · 338 | 0 · 0 · 1 · 2 | 25 · 84 |
| L7 notices | 220 | 1 · 2 · 4 · 9 | 105 · 118 | 0 · 0 · 1 · 2 | 26.25 · 29 |

**When a part is spent**, `messaging` refuses a code and queues a notice. **Notices draw only on their own notice share,
so a backlog never touches codes: every code share is full again at midnight IST.** Each day the notice share sends AC17
notices of live accounts first, oldest first, then AC28 final texts **newest first**, so the next day's real deletions
go before an attack's backlog; one too dear for what is left waits a day; unsent after 3 days, dropped and deleted
(author). Phone-only users get no email: **with no attack**, notices over a part's daily count (table) can drop, and
**under (b), AC17 and AC28 fail outright for Pakistan, Saudi Arabia and any number above ₹55 a notice**: OQ3.

**Worst case: at most ₹2,000 a day** (L4 + L6 + L7) for every text: ₹14,000 a week, ₹60,000 in 30 days. Without L6 and
L7, each L4 rupee buys up to ₹9 a day of L5 codes once known: day n ≤ ₹1,000 + (n − 1) × ₹9,000, ₹55,000 on day 7,
₹1,96,000 in the week (7 × 1,000 + 9,000 × 21). **Sign-up then delete**, 564 US numbers a day at ₹1.77: final texts fill
L6's notice share and queue, aged out in 3 days; L6's code share is untouched, so no unpaid user's code is refused. L7
needs a paid order (`orders` calls `accounts.markPaid`, author). Pools: `messaging.send(…, pool) → sent | refused |
queued`. A refusal names its limit and when it lifts; only a new number is offered Google or the email link.

**The prepaid balance.** Every text, at most ₹2,000 a day, comes from one MSG91 balance (ADR 0008 Decision 3). Empty,
every text stops. `messaging` emails the owner below three days of the pools, ₹6,000 under (a) (read as 0008 says,
`UNVERIFIED`); **the owner tops up by hand**. **Alerts:** an email when a part runs out, with spend per part and
country. **Owner's action:** abuse, nothing (code parts refill at midnight IST; notices age out in 3 days); real
traffic, raise that part; repeated abuse, narrow countries (0008 OQ3) or take OQ3 (b). Limits are config (author).

**Same shape elsewhere**, swept 2026-12-24 over every share, text and carry-over: L2 per number (now per requester); L3,
L4 against known users (now new numbers only); texts outside a cap (now all pooled); the queue into next day's codes
(now notice shares, 3 days at most); dear traffic against cheap users in L4, L6 and L7 codes and notices (now a dear
part in all five); notices priced at one credit (now three: table, OQ3). Normal traffic can still spend a part: table,
OQ3. Texts are codes, AC17 notices (receipts, C7 renewal included) and AC28's; owner alerts are emails; texts held while
the balance is empty resend in their part. SES's quota is 0008's; E9's window lifts in seconds; f01 AC15 is the owner's
(Q7). Not a text: with sign-up credits above 0, sign-up-order-delete loops (AC29) farm free books (p4-11, F9).

## Alternatives rejected

| # | Alternative | Why rejected | What would change our mind |
|---|---|---|---|
| A1 | **Firebase Authentication** (Google Identity Platform): Google sends the codes and links | **Its real gain is abuse control**, ready made: reCAPTCHA on every code (E19), 5 codes per number per 4 hours and per-IP and per-project caps (E31), an allow or deny list of SMS regions (E19), and reCAPTCHA SMS defense, a toll-fraud risk score per number that blocks the send (E32; its price `UNVERIFIED`). L1–L7 copy the first three and bound the loss in rupees, but have no risk score. It still loses: it sends codes only, so the app needs its own SMS sender for f01 AC17 and AC28 anyway (ADR 0008) and Firebase would be a second one; its SMS is worded by Firebase (E19), not in `languages` (map A2); $0.07 a text, ₹6.46, about 22 times our Indian route (E15, E17); users live in a second store, "only from US data centers", leaving backups "within 180 days" (E20), a second place AC29 and AC30 must reach | The owner answers OQ1 no **and** Google confirms in writing that its sending needs no DLT registration of ours **and** the owner answers ADR 0008's OQ6: then Firebase for codes to India only, as a new ADR. Or L4, L6 or L7 runs out from abuse twice in a month: Firebase for all codes, with SMS defense on |
| A2 | **Clerk** (hosted users, its own screens and messages) | SMS codes only on Pro ($25 a month), "market rate" outside the US and Canada with no India price (E18); "Clerk does not offer regional data residency", US-hosted (E21); users and messages live with Clerk, so the same three objections as A1 | Clerk publishes an India SMS price below ₹1 and lets the app send its own messages; or the owner prefers a hosted service to maintaining the library |
| A3 | **Supabase Auth**, on the Supabase project ADR 0006 (proposed) chooses | ADR 0006 uses Supabase as plain Postgres and excludes Supabase Auth unless an ADR adopts it. Its users live in Supabase's own Auth schema (E22), not under the `accounts_` prefix that map rule 2 needs, reached by Supabase's client, not through `db`, and they move only with that vendor. It can hand SMS to our code (Send SMS hook, E22), so wording would not be the objection | The Better Auth prototype fails a criterion below that Supabase Auth meets |
| A4 | **Auth.js** (NextAuth), or our own code | No phone-code sign-in to reuse; its password provider is discouraged, stores nothing by default, and leaves hashing and rate limiting to us (E23). The owner's lockout (AC15) and three of four methods would be our own security code | Better Auth stops being maintained (see Revisit) |

No Indian sign-in service was weighed: none was researched in Phase 1, and the SMS providers are p4-18's choice.

## Spec fit

Feature-01 against this decision. "App" means `accounts` code around the library; "risk" means not yet tried.

| Criteria | What sign-in must do | How |
|---|---|---|
| AC2–AC4, AC11 | Screens in the chosen language; library after sign-in; credits once, when usable | App: `accounts` screens, `languages`; `UserSignedUp` on verification (password) or first sign-in (others), not when the row is made |
| AC5, AC12, AC14 | Passwords 8+, wrong password, reset link 1 hour | Library: 8 to 128, scrypt (E7); reset by `sendResetPassword` → `messaging` |
| AC6, AC7 | Verify first; link 1 hour, once | Library: `requireEmailVerification`, `sendVerificationEmail` (E7); its token is a signed JWT, 1 hour by default, not stored, and a reused link returns success (E27). **App**: the one-time record (Decision 4) refuses a used link with "already used, send a new link" |
| AC8, AC13 | Code by SMS, 10 minutes, once; link 1 hour, once; refused with the reason | Library: code `expiresIn` 600 (E6); email link consumed on first use (E5); reset token consumed once (E27), but the library gives one error for expired and used (E27), so the reason comes from the one-time record. SMS by `messaging`, within L1–L5 |
| AC9, AC10 | One account per address; phone account apart | Library: same-email linking when the provider confirms the address (E8); phone account with a `.invalid` placeholder (E6) |
| AC15 | 5 wrong in a row per account and method, 15-minute pause | **App**: the library counts per code (`allowedAttempts`, default 3, E6) and per request window (E9), not per account; `accounts` keeps the count; `allowedAttempts` set to 5 (author) |
| AC16; AC17, AC28 | Cancelled Google sign-in leaves nothing; phone-only notices by SMS | Library redirect with an error, a risk for the prototype; notices are `notifications` and `messaging`'s, from the shared balance (§Limits); none to PK or SA under OQ3 (b) |
| AC18 | Sign in again after 10 minutes before deletion | Library: `session.freshAge` 600 (E8); whether freshness counts from sign-in or last use: risk |
| AC23, AC29, AC30 | Signed out everywhere; no account found after deletion | Database sessions, no cookie cache (E10). Our rows only: `eraseUser` deletes users, identities, sessions, pending codes and links; see Consequences for Google |
| AC31 | Waiting password sign-up void when Google or a link comes first | **App, risk**: linking by default attaches Google to the unverified user (E8), which would keep its password. `accounts` must remove the unverified password identity in that sign-in, and mark the waiting link's record voided, so the link is refused as used (AC7); the prototype proves it |

## Consequences

**Accepted costs.** We maintain security settings, AC15 and AC31 logic and upgrades; codes cost p4-18's SMS price plus
DLT in India; more tables than the map lists (Constraints; `accounts_verifications` is Better Auth's `verification`, E2;
rate limits need storage, E9); sessions hold IP and user agent (E10).

**Database boundary.** A custom adapter in `accounts/adapters/better-auth/`, by `createAdapterFactory` over `db.tx`
and `db.query` (E28). **Cost:** eight methods, AND/OR clauses, text operators; size `UNVERIFIED`. **Risk:** a wrong
where clause matches the wrong token or blocks sign-in; upgrades can change the contract. **Mitigation:** Better
Auth's `testAdapter` suite (E28) in CI; the library pinned. Rejected: its Kysely adapter with its own pool (a second
driver, against ADR 0006 Decision 5); exporting the pool from `db` (a driver type at rank 0). **0006 is unchanged.**

**Deletion at the provider.** `accounts.eraseUser` deletes the identity at once: no provider copy, no 180-day tail
(contrast A1, E20). It also calls Google's revoke endpoint with the stored token, which "revokes permissions that
the user has already granted" (E24), then deletes it (author; AC29 does not need it).

**Data residency.** None named by research; data sits where ADR 0006 puts it. DPDP s. 16(1) lets India restrict
transfers to notified countries (E25); whether any is notified: `UNVERIFIED`, for a lawyer.

**Constraints this imposes**
- No module but `accounts/adapters/better-auth/` imports `better-auth`; no Better Auth type in any `index.ts`.
- No sign-in message is sent by the library or by a vendor: every one goes through `messaging.send`.
- No card enables the cookie cache, in-memory rate limits, or Better Auth's own `deleteUser` (deletion is
  `account-closure`'s, through `eraseUser`).
- The map gains `accounts.handle`, `accounts.markPaid`, `accounts_verifications`, `accounts_rate_limits`,
  `accounts_links` (each with an Account deletion row), `messaging.send`'s pool and `messaging_pools` (daily spend
  per pool, no contact): for the module-map card.
- No code goes outside L1–L7, no text to a phone user outside L4, L6 or L7, no code or link route without L1.

**Follow-ups** (not yet carded; the coordinator files them)
- A prototype card in `ebook-app`: the custom adapter on local Postgres, a fake `messaging`, proving AC6–AC9,
  AC13, AC15, AC16, AC18, AC23, AC29, AC31 and L2–L7, numbers committed, `testAdapter` passing. Until then, risks stand.
- The module-map change in Constraints; p4-18: the four sign-in kinds, their speed, DLT templates, logs, pools.

**Open risks** (no prototype here): AC31's override and AC18's freshness work as Spec fit says; a placeholder never
meets AC9's email matching; Better Auth, as installed, behaves as its docs and source read on 2026-12-24.

## Context

- **Four methods, owner-fixed** (SPEC F1; f01 AC3–AC18), password included though the card names three; codes to any
  country (AC8). **Next.js on Vercel** (SPEC C1). No sign-in research in Phase 1: every fact was read by this card.
- **Wording in one place** (map A2): the Hindi native reader checks `languages` before the core launch (owner
  2026-12-23). **Deletion leaves nothing** but payment records (AC23, AC29, AC30): fewer copies, fewer places to erase.
- **Earlier ADRs:** 0001 touches no sign-in; 0006 (proposed: one driver in `db/adapters/postgres/`, `db` exposing
  `tx`, `query`, `migrate`) holds unchanged (Decision 1); 0008 sends what this one asks. None is contradicted.

## Open questions

For the owner only. Each blocks phone codes, not the core launch.
- **OQ1** — "Will you register on the telecom operators' DLT portal as the sender of our texts to Indian numbers
  (a principal entity, a header, and a template per message and language; ₹5,900 at one operator by one source)?
  The documents asked for are framed for companies (PAN, CIN, GST or TAN), so whether an individual may register is
  unclear (E14). If you do not, sign-in codes to Indian numbers can go through Firebase instead, at about ₹6.46
  each, worded by Firebase rather than by us. But Firebase sends sign-in codes only: the other texts a phone-only
  user in India must get (book ready, delayed, refunded, and the final message after deleting the account) would
  then have no sender, and ADR 0008 asks you about those separately. And no Google page we read says whether
  Firebase's own sending spares us DLT registration at all (`UNVERIFIED`), so we would ask Google in writing before
  relying on it." ADR 0008 asks this as its OQ2, and its OQ6 covers the other texts.
- **OQ2** — "Do you want Google's consent screen to show the app's name and logo? That needs Google's brand
  verification, done by you in Google Cloud; without it sign-in still works with the basic scopes (E4)."
- **OQ3** — asked with ADR 0008's OQ3: "Each text to a phone user costs money, ₹0.30 in India, ₹73 to Pakistan (₹219 for
  a long notice), and anyone can ask for a code. Uncapped, an attack grows to about ₹55,000 a day by day 7, until the
  prepaid balance runs out and every text stops for everyone. Caps keep the bill under a set amount a day, but refuse
  people, attack or not. Dear countries (above ₹5 a text) have their own small part of each cap, so they never use up
  India's. With no attack, (a) allows a day 4 Pakistani or 9 Saudi phone sign-ups and, for unpaid and for paid users
  each, 1 Pakistani or 2 Saudi codes and 1 Pakistani or 2 Saudi notices (receipt, book ready, the last text before
  deletion); India about 2,370 sign-ups, and each 338 codes and 118 notices, ready and final texts together. (b) allows
  1 Pakistani sign-up and no code or notice at all to an existing Pakistani or Saudi number, so they never get a
  book-ready text or the last text before deletion; India 593 sign-ups, each 84 codes and 29 notices. Notices over a
  day's count wait, final texts newest first, and drop after 3 days. An attack stops the part it hits until midnight
  India time; notices never hold up codes. Google and email users are never affected. Choose: (a) ₹2,000 a day for every
  text (₹60,000 in a month of attack); (b) ₹500, a quarter of each part (₹15,000); (b2) as (b) with ₹220 dear notice
  parts, one Pakistani notice each, ₹830 a day (₹24,900); (c) cap new numbers only, ₹1,000 a day, never stop known
  users, an open bill until the balance runs out; (d) other amounts or parts." No card builds phone codes first.

## Evidence

Rows read by this card on 2026-12-24, **not** checked by a second party, **not measured** (published terms or vendor
statements); `UNVERIFIED` marks what no page read here states.

| # | Claim | Source / measurement | Date |
|---|---|---|---|
| E1 | Better Auth is MIT-licensed (31.2k stars) | https://github.com/better-auth/better-auth | 2026-12-24 |
| E2 | Core tables `user`, `session`, `account`, `verification`; renamed by `modelName` and `fields`; Kysely adapter covers PostgreSQL, MySQL, SQLite, MSSQL; Prisma and Drizzle adapters | https://www.better-auth.com/docs/concepts/database | 2026-12-24 |
| E3 | Google sign-in needs a client id and secret from Google Cloud Console and the redirect `/api/auth/callback/google` | https://www.better-auth.com/docs/authentication/google | 2026-12-24 |
| E4 | Apps using only non-sensitive scopes (`openid`, `email`, `profile`) need not complete app verification; "brand-verification" shows the name and logo. No price page for the OAuth client found (`UNVERIFIED` that it is free) | https://support.google.com/cloud/answer/13463073 · search of developers.google.com/identity | 2026-12-24 |
| E5 | Magic link: the app's `sendMagicLink` callback sends it; `expiresIn` default 300 s; "consumes the token atomically on the first attempt"; signs up new users unless `disableSignUp` | https://www.better-auth.com/docs/plugins/magic-link | 2026-12-24 |
| E6 | Phone number: the app's `sendOTP` sends the code; `expiresIn` 300 s, `otpLength` 6, `allowedAttempts` 3 then the code is deleted; `signUpOnVerification` needs `getTempEmail`; no SMS provider built in | https://www.better-auth.com/docs/plugins/phone-number | 2026-12-24 |
| E7 | Email and password: the app's `sendVerificationEmail` and `sendResetPassword` send; `requireEmailVerification`; 8 to 128 characters by default; scrypt | https://www.better-auth.com/docs/authentication/email-password | 2026-12-24 |
| E8 | `deleteUser` off by default, `beforeDelete`/`afterDelete`; `session.freshAge` default 1 day; same-email OAuth linking when the provider confirms the address or is in `trustedProviders`; `disableImplicitLinking` | https://www.better-auth.com/docs/concepts/users-accounts | 2026-12-24 |
| E9 | Rate limit 100 per 10 s, `/sign-in/email` 3 per 10 s; stored in memory by default, or `database`; off in development | https://www.better-auth.com/docs/concepts/rate-limit | 2026-12-24 |
| E10 | Sessions expire after 7 days, renewed on use; rows hold token, user, expiry, IP, user agent; cookie cache: "revoked sessions may remain active on other devices until the cookie cache expires" | https://www.better-auth.com/docs/concepts/session-management | 2026-12-24 |
| E11 | Mounted at `api/auth/[...all]/route.ts` by `toNextJsHandler(auth)` exporting `GET`, `POST`; that it takes a web `Request` is `UNVERIFIED` (not on the page) | https://www.better-auth.com/docs/integrations/next | 2026-12-24 |
| E12 | TCCCPR 2018: every principal entity sending bulk messages, OTP and transactional included, registers as a PE, uses a registered header (up to 11 characters) and registers content templates, fixed and variable parts | https://trai.gov.in/advice-to-senders | 2026-12-24 |
| E13 | "Completion of company and Sender ID registration within the mobile operators' DLT portal is necessary"; variables in templates need standard tags; international delivery needs no DLT and the sender id is overwritten | https://www.twilio.com/en-us/guidelines/in/sms | 2026-12-24 |
| E14 | DLT: "All enterprises need to be registered"; INR 5,900 to the operator; 6-letter headers for OTP; documents framed for companies (company PAN, CIN/GST/TAN) | https://alibabacloud.com/help/en/sms/user-guide/a2p-sms-messaging-regulations-for-india | 2026-12-24 |
| E15 | MSG91, India to India: ₹0.25 per SMS at the 5,000 tier, "+18% GST"; DLT not mentioned | https://msg91.com/in/pricing | 2026-12-24 |
| E16 | Twilio, outbound SMS to India: $0.0832 per segment; "additional carrier fees may apply" | https://www.twilio.com/en-us/sms/pricing/in | 2026-12-24 |
| E17 | Identity Platform: India $0.07 per SMS; first ten SMS a day not billed; MAU free to 50,000 | https://cloud.google.com/identity-platform/pricing | 2026-12-24 |
| E18 | Clerk: SMS codes not on Hobby; Pro $25 a month; $0.01 per SMS in the US and Canada, "market rate" elsewhere; magic links and Google on all plans | https://clerk.com/pricing | 2026-12-24 |
| E19 | Firebase phone auth: Firebase sends the SMS; reCAPTCHA required; the language code localises the SMS; SMS region policy; numbers "sent and stored by Google to improve our spam and abuse prevention" | https://firebase.google.com/docs/auth/web/phone-auth | 2026-12-24 |
| E20 | "The Firebase Authentication service is run only from US data centers"; other data kept until the customer deletes the user, then "removed from live and backup systems within 180 days" | https://firebase.google.com/support/privacy | 2026-12-24 |
| E21 | "Clerk does not offer regional data residency or region selection"; production in the United States | https://clerk.com/security.md | 2026-12-24 |
| E22 | Supabase: a user is "stored in the Auth schema"; the Send SMS hook lets the app "use your own SMS service" | https://supabase.com/docs/guides/auth/users · https://supabase.com/docs/guides/auth/auth-hooks/send-sms-hook | 2026-12-24 |
| E23 | Auth.js Credentials: "we recommend a more modern and secure authentication mechanism"; "does not persist data in the database" by default; the app adds hashing and rate limiting | https://authjs.dev/getting-started/authentication/credentials | 2026-12-24 |
| E24 | Revoking at `https://oauth2.googleapis.com/revoke` "revokes permissions that the user has already granted to the application" | https://developers.google.com/identity/protocols/oauth2/web-server | 2026-12-24 |
| E25 | DPDP Act 2023 s. 16(1): the government "may, by notification, restrict the transfer of personal data … to such country or territory outside India as may be so notified". Read on an unofficial copy; the official text refused an automated read | https://dpdpa.com/dpdpa2023/chapter-4/section16.html | 2026-12-24 |
| E26 | ".invalid" "is intended for use in online construction of domain names that are sure to be invalid" | https://www.rfc-editor.org/rfc/rfc2606 | 2026-12-24 |
| E27 | Source on `main`: the verification token is a JWT signed by `createEmailVerificationToken`, `expiresIn` default 3600, not stored; on verify, `if (user.user.emailVerified)` it returns `status: true` (or redirects to the callback). Reset: a stored row `reset-password:<token>`, default 1 hour (`60 * 60 * 1`), consumed inside the reset transaction ("the single-winner gate"); missing or expired both give `INVALID_TOKEN` | https://github.com/better-auth/better-auth/blob/main/packages/better-auth/src/api/routes/email-verification.ts · https://github.com/better-auth/better-auth/blob/main/packages/better-auth/src/api/routes/password.ts | 2026-12-24 |
| E28 | Custom adapters by `createAdapterFactory` from `better-auth/adapters`: `create`, `update`, `updateMany`, `delete`, `deleteMany`, `findOne`, `findMany`, `count`; `AND`/`OR` connectors; transactions optional; tested with `testAdapter` from `@better-auth/test-utils/adapter` (vitest) | https://www.better-auth.com/docs/guides/create-a-db-adapter | 2026-12-24 |
| E29 | Captcha plugin: Google reCAPTCHA, Cloudflare Turnstile, hCaptcha, CaptchaFox; default endpoints are email and password only; `endpoints` replaces them and takes wildcards; the phone-code path is not named (`UNVERIFIED` until the prototype) | https://www.better-auth.com/docs/plugins/captcha | 2026-12-24 |
| E30 | Turnstile Free: "Unlimited challenges", up to 20 widgets; "can be used independently without requiring other Cloudflare services" | https://developers.cloudflare.com/turnstile/plans/ | 2026-12-24 |
| E31 | Firebase: verification SMS "5 SMS/4 hours" per number; 150 requests and 500 SMS an hour per IP; 3,000 SMS a day per project on Blaze; "Abuse protections may be enabled without warning" | https://firebase.google.com/docs/auth/limits | 2026-12-24 |
| E32 | reCAPTCHA SMS defense: "a risk score that indicates the likelihood of SMS toll fraud for the user's phone number"; in `ENFORCE` it "blocks the request and doesn't send an SMS"; against "SMS pumping attacks"; needs the reCAPTCHA Enterprise API; no price on the page | https://docs.cloud.google.com/identity-platform/docs/recaptcha-tfp | 2026-12-24 |

## Revisit when

- OQ1 is answered no, Google confirms in writing that its sending needs no DLT registration of ours, and ADR
  0008's OQ6 is answered: reopen A1 for codes to India only. Or the first month of phone codes in India shows
  fewer than 90% of codes sent being entered (read from `accounts`): reopen A1 for phone codes only.
- L4, L6 or L7 runs out from abuse twice in one month: reopen A1 for all codes, with SMS defense (E32).
- Better Auth leaves a security advisory unfixed 30 days, or makes no release for 6 months: reopen A4 and A3.
- ADR 0006 picks Supabase and the prototype fails AC9, AC18, AC23 or AC31 with Better Auth: reopen A3.
- SMS spend for sign-in passes 5% of a month's revenue: weigh email-first sign-in or another SMS route (p4-18).
- India notifies a restriction (DPDP s. 16) covering the country where ADR 0006 keeps the database.
- The first SMS bill shows a code price other than E15–E17's: recompute the cost table and the 5% trigger.
- The prototype shows a lifetime, linking or session behaviour other than E5–E10, E27: a new ADR corrects this one.
