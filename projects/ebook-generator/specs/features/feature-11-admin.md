---
id: feature-11-admin
title: Run the app from the admin view
flow: F11
priority: must
status: draft
spec: ../SPEC.md
created: 2026-12-22
---

# feature-11 — Run the app from the admin view

## INDEX
1. [User story](#user-story)
2. [Acceptance criteria](#acceptance-criteria) — the contract; read first
3. [Assumptions](#assumptions) — points with one real answer, stated, not asked
4. [States and edge cases](#states-and-edge-cases)
5. [Data in / data out](#data-in--data-out)
6. [Out of scope](#out-of-scope)
7. [Open questions](#open-questions) — all answered by the owner on 2026-12-22, five by delegation
8. [Traceability](#traceability)

## User story

As the owner, who runs the app and also makes books to sell, I want one admin view where I set prices and credits,
see every user, book, payment and what each book cost to make, and grant credits, fix, refund and word the
disclaimers, so that I can run the business without touching anything outside the app.

## Acceptance criteria

"Admin" is the owner's account (SPEC §Users and roles). "Told" means an email and an in-app notice, in the user's
app language (R5, R17). Every amount the admin enters for a price is a rupee amount and a dollar amount (R8).

### Who may open it (F11 failure mode)

- **AC1** — Error path: Given a visitor who is not signed in, when they open the admin view's address, then they are
  asked to sign in and see no admin data.
- **AC2** — Error path: Given a signed-in user who is not the admin, when they open the admin view, then they are
  refused with a message that the page is for the admin only, and see no admin data.
- **AC3** — Error path: Given a signed-in user who is not the admin, when an admin action of any kind (a price
  change, a grant, a refund, a fix, a wording change) is sent on their behalf by any means, then it is refused and
  nothing changes.
- **AC4** — Given the admin is signed in, when they open the admin view, then it opens with every part of this
  file: prices, users, books, payments, costs, the overdue list (AC17), the findings list (AC18), and
  disclaimer wording.

### Prices, packs, plans and free credits (step 1; success rule; R7, R8, R15, R22)

- **AC5** — Given a per-book price for a tier, when the admin changes its rupee and dollar amounts and saves, then
  a user who opens the order form afterwards is shown the new price, and an order whose price is first shown after
  the change is charged the new price.
- **AC6** — Given a user who was shown price P for an order, when the admin changes that price and the user then pays
  for the same order while the price shown to them still holds (feature-02 says for how long), then the user is
  charged P, not the new price (R7).
- **AC7** — Error path: Given the price form, when the admin saves a price with either amount missing, zero,
  negative or not a number, then the save is refused, naming the field, and the old price stays in force. Every
  price is greater than zero; a free book reaches new visitors through the free sign-up credits (AC11) and anyone
  through a grant (AC20) (owner-delegated 2026-12-22: recommended option).
- **AC8** — Given the credit packs on sale, when the admin adds a pack, changes a pack's credits or price, or stops
  offering a pack, then purchases made afterwards follow the change, and credits already bought are unchanged and
  never expire (R22).
- **AC9** — Given a monthly plan with subscribers, when the admin changes its price or monthly allowance, then only
  subscriptions started afterwards get the new terms; every existing subscriber keeps the price and allowance they
  signed up for, at every renewal, until they cancel (owner 2026-12-22).
- **AC10** — Given a monthly plan with subscribers, when the admin stops offering it, then nobody new can subscribe,
  and existing subscriptions renew on their own terms until cancelled.
- **AC11** — Given the free sign-up credits are set to K, when the admin changes them to K2, then every account
  created afterwards receives K2, and no existing account's balance changes (R15).
- **AC12** — Error path: Given the free sign-up credits field, when the admin saves a negative number or one that
  is not a whole number, then the save is refused and K stays in force.

### What the admin sees (step 2; R23)

- **AC13** — Given any number of accounts, when the admin opens the users list, then every account is listed with
  its email or phone, the date it was created, its app language, its credit balance, its plan and the plan's status
  (active, paused, cancelled), and its number of books; the admin can find an account by email or phone. No
  password is shown anywhere (SPEC §Users and roles).
- **AC14** — Given a user's book, when the admin opens it, then they see its type, tier, language, pages ordered,
  every version with its date and what made it (order, edit, rewrite, fix), each version's validator result, and
  the book's status; and can open any version and download any of its four files, without being able to change
  the book (owner 2026-12-22).
- **AC15** — Given any payment or credit movement, when the admin opens payments, then every per-book payment, pack
  purchase, plan payment and renewal (succeeded, failed or cancelled), refund, and every credit added, spent,
  returned or granted is listed with its user, date, amount, currency or credit kind, and status.
- **AC16** — Given a book, when the admin opens its cost, then every AI, image and rendering cost tied to it — the
  free preview, every attempt, every fix, every rewrite and every check with AI — is listed one per item and totalled,
  next to what the user paid for the book and its rewrites and checks (owner 2026-12-22; N1, C8).
- **AC17** — Given an order accepted, or a fix requested, 30 minutes ago or more that is not yet delivered, fixed or refunded,
  when the admin opens or reloads the overdue list, then it is listed with its user, book, start time, time elapsed
  and current attempt number; once it ends it leaves the list. A delivered order or ended fix never appears (N4).
- **AC18** — Given a book whose user confirmed at order time that it is not medical, legal or financial, and the AI
  judge found such content in it, when the admin opens the findings list, then it shows the book, the version, the
  finding and the user's recorded confirmation; the list offers no action on the book, which stays as delivered
  (R24, R36; owner 2026-12-22).
- **AC19** — Given the admin orders a book, rewrites with AI or checks with AI on their own account, when they place
  it, then no credits are spent and no payment is asked, the 3-free-previews-a-month limit does not apply, and the
  making cost is recorded and shown as in AC16 (owner 2026-12-22).

### Credits, refunds and fixes (step 3; R12, R23, R40, R41)

- **AC20** — Given a user, when the admin grants them a whole number of credits greater than zero with a note, then
  the user's balance rises by that number at once, the credits never expire, the grant shows in payments (AC15), and
  the user is told the amount and the admin's note (owner 2026-12-22).
- **AC21** — Error path: Given the grant form, when the admin enters zero, a negative number or a number that is not
  whole, then the grant is refused with the reason and no balance changes.
- **AC22** — Given a rewrite with AI or a check with AI that spent credits, when the admin returns its credits, then
  exactly those credits come back to the user at once and never expire, the version made by it stays, and the user is
  told. Returning a rewrite's credits closes that rewrite's 7-day fix window; the book's other windows are untouched
  (feature-10 O12, owner 2026-12-22, extended to the admin's return: owner-delegated 2026-12-22: recommended option).
- **AC23** — Given a delivered book of any age, when the admin refunds it, then exactly what that book's order cost
  comes back: the credits spent return at once, or the per-book payment is refunded to the method it was paid with
  (`payments-india` C6.4); the user is told, and for a money refund, how long their bank may take as the provider
  publishes it (R40); the book and all its versions stay in the user's library (owner 2026-12-22).
- **AC24** — Given a per-book payment that the payment provider will no longer refund (Razorpay's normal refund
  refuses payments over 6 months old, `payments-india` C6.1), when the admin refunds that book, then the user
  receives, as credits that never expire, what that book's order would cost in credits on that day, and is told that
  the refund came as credits because the payment is too old to return (owner 2026-12-22).
- **AC25** — Error path: Given a book already refunded (by F3, F10 or the admin), or one of the admin's own books,
  when the admin tries to refund it, then the refund is refused with the reason, and nothing is paid or returned
  again. The same holds for returning credits already returned (AC22), whether the admin, F7 (a failed rewrite or
  check, R38) or F10 (a failed fix, R50) returned them. A refund closes every fix window on the book, so the user's
  own fix requests for it are refused (feature-10 O7, O11, owner 2026-12-22); the admin may still trigger a fix of it
  (AC26), and one that ends unfixed returns nothing, the user told the book was already refunded (owner-delegated 2026-12-22: recommended option).
- **AC26** — Given a delivered version of any book, at any time, including after its 7 days, when the admin triggers
  a fix and says what is wrong, then it runs as a fix under F10: a new version within 30 minutes of the trigger,
  up to 3 more attempts, the delayed notice at 30 minutes, and within 24 hours either fixed or not. Within one of
  the book's fix windows, a book that cannot be fixed gets back what was paid for it as F10 and F3 say, except
  anything already returned (AC25, AC33). After every window has ended, nothing is returned automatically: the
  admin view shows that the fix failed, and the admin decides, and may refund the book (AC23) (feature-10 O10,
  AC30; owner 2026-12-23, [SIGN-OFF.md](../SIGN-OFF.md) X1). The user is told at each of those points (R12, R35,
  R39, R40, F10).
- **AC27** — Error path: Given any user, when the admin uses any part of the admin view, then nothing in it lowers a
  user's credit balance or charges a user (SPEC §Users and roles: the admin cannot take money back outside F10).
- **AC32** — Error path: Given a book delivered on day 0, chapter 3 rewritten with AI on day 10 for 5 credits, and
  the admin returning those 5 credits on day 11 (AC22), when on day 12 the user asks for a fix of chapter 3, then it
  is refused with the reason that the rewrite's credits were returned (its window closed, AC22); and when the admin
  triggers that fix instead (AC26) and it ends unfixed, then nothing is returned for the rewrite. The user has 5
  credits back in all, not 10.
- **AC33** — Error path: Given one thing paid for — a book's order, a rewrite with AI or a check with AI — and more
  than one path that could give its credits or payment back (F3's failed order; F7's failed rewrite or check, R38;
  F10's failed fix, R12, R41, R50; the admin's AC22, AC23, AC24), when those paths happen in any order, then the
  thing is paid back at most once: the first return stands, a later admin refund or return is refused (AC25), a
  fix the admin triggers afterwards returns nothing for it (AC25, AC32), and the admin cannot pay back while a run
  that may itself pay it back is still going (AC34), so F3's, F7's and F10's own returns are never undercut. A
  book's refund never returns its rewrites' credits, nor a rewrite's return the book's price (feature-10 O8, owner
  2026-12-22; AC23).
- **AC34** — Error path: Given a run not yet ended that may itself pay a thing back — an order (F3), a rewrite or
  check with AI (F7), or a fix covering the book or the rewrite (F10, including one the admin triggered) — when the
  admin tries to refund that book (AC23, AC24) or return that rewrite's or check's credits (AC22), then it is
  refused with the reason that the run may pay it back itself, and nothing changes; once the run has ended, the
  admin may act on what it did not pay back. So, with chapter 3 rewritten on day 10 for 5 credits and a fix of it
  asked for on day 12 at 09:00, the admin's return at 09:05 is refused, and when the fix fails at 11:00, F10 returns
  the 5 credits (feature-10 AC26): 5 in all (owner-delegated 2026-12-22: recommended option).

### Disclaimer wording (step 4; R13, N7)

- **AC28** — Given the three topics (medical, legal, financial) and the nine languages, when the admin opens the
  wording, then there is one wording for each topic in each language, 27 in all, each editable on its own; the
  admin writes one, and the app offers its translation into the other eight, each used in books only once the
  admin approves or edits it (feature-12 AC25, AC26; owner 2026-12-23, X2).
- **AC29** — Given the admin changes the medical wording in Tamil and saves, when a Tamil book ordered afterwards
  gets a medical disclaimer page, then that page carries the new wording. Every version of a Tamil book ordered
  before the change, including one made afterwards by a rewrite, a user's edit or a fix, carries the wording in force
  when that book was ordered, so a wording change never moves an existing book's page count; books in other
  languages are unaffected (SPEC F11 Success; owner-delegated 2026-12-22: recommended option).
- **AC30** — Error path: Given any of the 27 wordings, when the admin saves it empty, then the save is refused and
  the previous wording stays in force.
- **AC31** — Given the wording at the time a version is made, when the validator checks that version's disclaimer
  page, then it passes only if the page carries that topic's wording in the book's language as it stood when the
  book was ordered (N7, AC29).

## Assumptions

Each has one real answer, so it is stated here rather than asked.

| # | Assumption | Rests on |
|---|---|---|
| A1 | There is one admin, the owner's account; v1 has no way to add another | SPEC §Users and roles; KICKOFF §3 Users |
| A3 | A change applies from the moment it is saved; nothing already bought, shown (AC6) or delivered changes | F11 Success; R7, R22 |
| A4 | Credits are whole numbers | SPEC §Glossary "Credit" |
| A5 | Credits the admin returns (AC22) behave like granted ones: they never expire | owner 2026-12-22 (granted credits); R22, R44 |
| A6 | A version already made never changes, whatever the admin changes later | C2 |
| A7 | Costs are shown in rupees, the currency N1 and C8 use | N1, C8 |

## States and edge cases

| State | What the user sees | Notes |
|---|---|---|
| empty | No users, books or payments yet: each list says it has none; the overdue and findings lists say they are empty | Prices and the 27 wordings exist before launch (SPEC §Left to Phase 4) |
| loading | Each list shows it is loading; no stale numbers shown as current | |
| partial / in progress | An overdue order or fix shows its attempt number and time elapsed (AC17); a refund in progress shows as issued, with the bank time (AC23) | |
| error (recoverable) | A refused save names the field and keeps the old value (AC7, AC12, AC21, AC30); a refused refund says why (AC25) | |
| error (fatal) | Anyone but the admin: sign-in or refusal, no data (AC1–AC3) | |
| success | The saved value is shown as current; the user is told of grants, returns, refunds and fixes | |

## Data in / data out

**In:** per-book price per tier (rupees and dollars, each > 0); packs (credits, rupee and dollar price, on sale or
not); plans (monthly allowance, rupee and dollar price, on sale or not); free sign-up credits (whole number ≥ 0);
a grant (user, whole number > 0, note); a credit return (a rewrite or check); a refund (a book); a fix (a version,
what is wrong); 27 disclaimer wordings (non-empty text).
**Out:** the users, books, payments, costs, overdue and findings lists; book files for download; notices to users
of grants, returns, refunds and fixes.
**Persisted:** every price, pack, plan and wording with the date it took effect; every plan's terms per subscriber
(AC9); every cost item per book (AC16).

## Out of scope

- Prices, pack sizes, plan allowances and free credits as numbers → set by the owner from Phase 4 costs (SPEC §Scope).
- How long a price shown to a user holds, and what a per-book price depends on → feature-02 (`p2-03`).
- The user's own fix request, its 7-day windows and F10's refund rules → feature-10; this file only triggers them.
- How refunds reach the bank, and the provider's refund time → F3, F9 and Phase 4 (SPEC §Left to Phase 4).
- The disclaimer wording itself → drafted and approved by the owner before launch (SPEC §Left to Phase 4).
- Several admins, admin roles, or reports beyond the lists above → not yet carded.
- A history of the admin's own changes and actions, beyond the payments list (AC15) → not in F11; removed after
  round 1 (finding 3), not yet carded.

## Open questions

**Kept by the owner, 2026-12-23:** at the Phase 2 sign-off the owner kept every answer marked "owner-delegated" below as their own ([SIGN-OFF.md](../SIGN-OFF.md) §1).

| # | Question | Blocks | Asked of Amit on 2026-12-22 | Answer |
|---|---|---|---|---|
| 1 | What may an admin refund cover? | AC23 | yes | One book's cost, any time; the user keeps the book |
| 2 | A failed admin-triggered fix after 7 days? | AC26 | yes | Same as F10: what was paid returns. Replaced by the owner on 2026-12-23 (SIGN-OFF.md X1): after the windows, nothing returns automatically; the admin decides |
| 3 | How do granted credits behave? | AC20 | yes | Never expire; the user is told, with the note |
| 4 | A plan's price or allowance changes? | AC9 | yes | Existing subscribers keep their terms until they cancel |
| 5 | Disclaimer wording per language? | AC28 | yes | The admin sets all nine per topic; never translated. Replaced by the owner on 2026-12-23 (SIGN-OFF.md X2): the app translates, the admin approves each |
| 6 | How are dollar prices set? | AC5 | yes | The admin sets both amounts |
| 7 | The admin's own books? | AC19 | yes | Free, no preview limit; cost recorded |
| 8 | A confirmed-not book found sensitive? | AC18 | yes | Seen only; no action |
| 9 | What goes into a book's cost? | AC16 | yes | Every cost tied to it, per item and total, next to what was paid |
| 10 | A payment too old to refund? | AC24 | yes | Returned as credits, the user told why |
| 11 | How much of a user's book may the admin see? | AC14 | yes | Open and download any version, read-only |
| 12 | May a price be zero? | AC7 | owner 2026-12-23 (delegated 2026-12-22, kept) | No: every price > 0 (owner-delegated 2026-12-22) |
| 13 | Can a refunded book be paid back again by a failed fix? | AC25, AC26 | owner 2026-12-23 (delegated 2026-12-22, kept) | No: the admin may still fix it, but nothing returns twice; the user's own fix requests are refused, per feature-10 O7, O11 (owner-delegated 2026-12-22) |
| 14 | Does a wording change reach later versions of older books? | AC29, AC31 | owner 2026-12-23 (delegated 2026-12-22, kept) | No: a book keeps the wording of its order date (owner-delegated 2026-12-22) |
| 15 | Does the admin returning a rewrite's credits close its fix window? | AC22, AC32 | owner 2026-12-23 (delegated 2026-12-22, kept) | Yes, as feature-10 O12 does for a failed fix's return (owner-delegated 2026-12-22) |
| 16 | May the admin pay back while a run that may pay it back itself is still going? | AC34 | owner 2026-12-23 (delegated 2026-12-22, kept) | No: refused until the run ends (owner-delegated 2026-12-22) |

## Traceability

| AC | Source |
|---|---|
| AC1–AC4 | SPEC F11 Trigger, Failure modes; SPEC §Users and roles; R1, R23; A1 |
| AC5 | SPEC F11 step 1, Success; R7, R8; owner 2026-12-22 (Q6) |
| AC6 | SPEC F11 Success; R7 |
| AC7 | R7, R8, R15; owner-delegated 2026-12-22 (Q12) |
| AC8 | SPEC F11 step 1; R7, R22; A3 |
| AC9, AC10 | SPEC F11 step 1; R7; C7; owner 2026-12-22 (Q4) |
| AC11, AC12 | SPEC F1 step 3, F11 step 1; R15; A4 |
| AC13 | SPEC F11 step 2, §Users and roles; R23 |
| AC14 | SPEC F11 step 2; R9, R23; owner 2026-12-22 (Q11) |
| AC15 | SPEC F11 step 2, F9; R7, R22, R37 |
| AC16 | SPEC F11 step 2; N1, C8, R34; owner 2026-12-22 (Q9); A7 |
| AC17 | SPEC F11 step 2, F3, F10; N4; R32, R39 |
| AC18 | SPEC F11 step 2, F4; R24, R36; owner 2026-12-22 (Q8) |
| AC19 | SPEC Scope (the owner makes books to sell); KICKOFF §3 Users; R15, R45; owner 2026-12-22 (Q7) |
| AC20, AC21 | SPEC F11 step 3; R22, R23; owner 2026-12-22 (Q3); A4 |
| AC22 | SPEC F11 step 3; R38, R44; A5; feature-10 O12; owner-delegated 2026-12-22 (Q15) |
| AC23 | SPEC F11 step 3; R12, R40; `payments-india` C6.4; owner 2026-12-22 (Q1) |
| AC24 | `payments-india` C6.1; owner 2026-12-22 (Q10). C6.4 (refund to the original method unless the payer asks otherwise) is a tension with AC24, not support: for Phase 4's legal review (known-issues-f11 m5, 2026-12-29) |
| AC25 | SPEC F3, F7, F10, F11 step 3; R12, R38, R50; feature-10 O7, O11; owner-delegated 2026-12-22 (Q13) |
| AC26 | SPEC F10 Failure modes, F11 step 3; R12, R35, R39, R40, R41; owner 2026-12-22 (Q2); owner-delegated 2026-12-22 (Q13); feature-10 O10, AC30; owner 2026-12-23 (X1) |
| AC27 | SPEC §Users and roles (Admin cannot) |
| AC32 | Round 2 finding 1 of `p2-12`; AC22, AC25, AC26; R41, R50; feature-10 O12; owner-delegated 2026-12-22 (Q15) |
| AC33 | SPEC F3, F7, F10, F11 step 3; R12, R32, R38, R40, R41, R50; feature-10 O8; owner 2026-12-22 (Q1) |
| AC34 | SPEC F3, F7, F10 Failure modes; R32, R38, R39, R41, R50; feature-10 AC9, AC20, AC26, O2; round 1 finding 1 of `.f1`; owner-delegated 2026-12-22 (Q16) |
| AC28–AC31 | SPEC F11 step 4, Success, C6; R13, R24, N7; C2; owner 2026-12-22 (Q5); owner-delegated 2026-12-22 (Q14); A6; feature-12 AC25, AC26 for AC28 (owner 2026-12-23, X2) |
