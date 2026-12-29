---
id: feature-01-accounts
title: Sign up, sign in, and delete the account
flow: F1
priority: must
status: reviewed
spec: ../SPEC.md
created: 2026-12-22
---

# feature-01 — Sign up, sign in, and delete the account

## INDEX
1. [User story](#user-story)
2. [Acceptance criteria](#acceptance-criteria) — the contract; read first
3. [States and edge cases](#states-and-edge-cases)
4. [Data in / data out](#data-in--data-out)
5. [Out of scope](#out-of-scope)
6. [Open questions](#open-questions) — answered by the owner (Q1–Q12; G9–G11 at the Phase 4 gate) or by delegation (D1–D4); Q1–Q12, D1–D3 carried into SPEC.md by `p2-15`
7. [Traceability](#traceability)

## User story

As a visitor, I want to sign up or sign in with the method I already use, in my own language, so that I reach my
library and credits; and as a user, I want to delete my account and everything in it, knowing beforehand exactly
what I give up.

"Owner 2026-12-22 (p2-02)" and "owner 2026-12-23 (p2-02)" mark answers given for this card; each is in
[Open questions](#open-questions) as Q1–Q12; "owner-delegated 2026-12-22" marks D1–D3 there. "Assumption" marks a point with one real answer, stated here.

## Acceptance criteria

Numbered, observable, independently checkable. These become the test names.

### Before signing in

- **AC1** — Given a visitor who is not signed in, when they open the public pages, then they see the prices, the
  refused-topics list and a way to sign up or sign in, and any attempt to order a book asks them to sign up or
  sign in first; nothing is generated for a visitor.
- **AC2** — Given a visitor whose browser language is one of the nine (R4), when they open the sign-up or sign-in
  screen, then it is shown in that language; given any other browser language, it is shown in English. Either
  way the screen offers a picker of the nine languages, and picking one re-shows the screen in it at once.

### Signing up

- **AC3** — Given a visitor, when they sign up by any of the four methods (Google, email and password, phone
  number and one-time code, email link), then the account is created with the app language they picked (AC2) or,
  if they never used the picker, the language the sign-up screen was shown in (AC2): not always English, and with
  no extra question at first sign-in (owner-delegated 2026-12-28: recommended option, D4); and, once it is usable,
  receives the free sign-up credits the admin has set at that moment, once only; they land on their library (empty)
  with their credit balance shown, both in their language. If the admin has set 0, the balance shows 0.
- **AC4** — Given the admin changes the free sign-up credits, when an existing account is next opened, then its
  balance is unchanged; an account receives the amount set at the moment it becomes usable (at once for Google,
  phone code and email link; when its verification link is opened for email and password, AC6), so a sign-up
  waiting for its link when the amount changes receives the new amount (owner-delegated 2026-12-22: recommended
  option, D3).
- **AC5** — Given a visitor signing up with email and password, when they submit a password shorter than 8
  characters, then the sign-up is refused with that reason and no account is created.
- **AC6** — Given a visitor who submits a valid email and password, when the sign-up is accepted, then a
  verification link is emailed in their language, valid for 1 hour and usable once; until it is opened, signing
  in with that address and password is refused with a message to open the link, and no sign-up credits are given.
  When it is opened, the account becomes usable and receives the sign-up credits (AC3), unless AC31 applies.
- **AC7** — Given an unopened verification link older than 1 hour, or one already used, when it is opened, then
  it is refused with the reason and an offer to send a new link; nothing else changes.
- **AC8** — Given a phone number from any country, when the visitor asks for a code, then a one-time code is sent
  by SMS, valid for 10 minutes and usable once; entering it creates the account (first time) or signs in (AC11).
- **AC9** — Given an email address that already has an account, reached by any method, when it is used with
  Google, an email link, or email and password, then it reaches that same account, with its books and credits;
  no second account is made and no second set of sign-up credits is given. A phone-code account is its own
  account, reached only by its phone number.
- **AC10** — Given an address that already has an account, when a visitor tries to sign up with it using email
  and password, then no account is created and the screen offers to sign in or to reset the password
  (assumption, follows AC9).
- **AC31** — Error path: given an email-and-password sign-up still waiting for its verification link, when the same
  address gets an account by another method first (Google or an email link), then the waiting sign-up is void:
  its link is refused as used (AC7), its password never signs in to that account, and that account's owner may
  set a password only by a reset (AC14) (owner-delegated 2026-12-22: recommended option, D1).

### Signing in

- **AC11** — Given a user with an account, when they sign in by a method their account has, then they see their
  library and credit balance in the app language saved on their account (F1 success).
- **AC12** — Error path: given a wrong password, when the user signs in, then it is refused with a message that
  the email or password is wrong, a way to try again, and a way to reset the password; nothing is signed in.
- **AC13** — Error path: given a one-time code or an email sign-in link that is wrong, expired (code after 10
  minutes, link after 1 hour) or already used, when the user enters or opens it, then it is refused with the
  reason and an offer to send a new one.
- **AC14** — Given a user asking to reset their password, when they enter their address, then a reset link valid
  for 1 hour and usable once is emailed; opening it lets them set a new password of 8 or more characters, after
  which the old password is refused and the new one signs in. An expired or used reset link behaves as in AC13.
- **AC15** — Error path: given 5 wrong passwords or codes in a row for one account and method, when a 6th attempt
  by that method is made within 15 minutes, then it is refused, even if correct, with the time left and a password
  reset offered; after 15 minutes attempts are accepted again.
- **AC16** — Error path: given a visitor who cancels or fails the Google sign-in, when they return to the app,
  then they are on the sign-in screen, signed out, with no account created and every method still offered.
- **AC17** — Given an account made by phone code, with no email address, when the app sends a notice that it
  sends by email (book ready, delayed, refunded, deletion done), then it is sent by SMS in the user's language
  instead, besides any in-app notice.

### Deleting the account

- **AC18** — Given a signed-in user whose last sign-in was more than 10 minutes ago, when they ask to delete their
  account, then they must sign in again by one of their methods before the deletion screen opens; within 10
  minutes it opens directly.
- **AC19** — Given the deletion screen, when it opens, then it shows, in the user's language: their unspent
  credits, including what remains of this month's plan allowance; that an active plan and every mandate
  registered for it are cancelled at once and this month's plan fee is not refunded; each order, fix, rewrite,
  check with AI or paid image swap still running (G11), with the statement that any credits it returns are given
  up too; that a per-book payment refunded by a failing order or fix is still refunded; that no delivered book is
  refunded because of a deletion; and that books, files and credits are then deleted and only the payment records
  the law requires are kept; and, when a renewal debit was announced (C7), what AC22 says; and, when a plan or pack
  payment is pending, what AC22a says; and, always, what AC22b says of a payment captured late.
- **AC20** — Given the deletion screen, when the user leaves it without confirming, then nothing changes: the plan,
  credits, books and running work are as before.
- **AC21** — Given an active plan, when the user confirms the deletion, then the plan and every mandate registered
  for it, including one whose payment is still pending, are cancelled at once (feature-09 AC28, Q15): no later
  renewal debit is taken, the user is not charged again, and this month's fee is not refunded.
- **AC22** — Given a renewal debit whose 24-hour notice (C7) went out before the confirmation, when the deletion is
  confirmed, then that debit is not taken; if it is taken anyway, it is refunded in full at once, with no action
  from the user. Because no address or number is kept after deletion (AC28), the user is told this in advance:
  the deletion screen (AC19) and the final message (AC28) say that an announced debit, if taken anyway, is
  refunded in full at once, and how long their bank may take to show it (as in F3) (owner-delegated 2026-12-22:
  recommended option, D2).
- **AC22a** — Given a plan payment or a credit-pack payment still pending at confirmation, when it is confirmed
  while the deletion waits or after it, then it is refunded in full at once (a plan payment's mandate cancelled too),
  with no message after the deletion (feature-09 AC29, Q16; a pack payment: owner 2026-12-29, G9);
  the deletion screen (AC19) and the final message (AC28) say in advance that a pending payment, if confirmed, is
  refunded in full, and how long their bank may take to show it (owner 2026-12-23, [SIGN-OFF.md](../SIGN-OFF.md) X10).
- **AC22b** — Given a payment the provider reported failed and then captures late (a late authorization, up to 3
  days after), when the capture comes while the deletion waits or after it, then it is refunded in full at once,
  as the account is not open, with no message after the deletion; the deletion screen (AC19) and the final message
  (AC28) say in advance that a payment that goes through late is refunded in full, and how long their bank may take
  to show it (owner 2026-12-29, G10; while the account is open, a late capture is feature-09's, by the same answer).
- **AC23** — Given nothing is running at confirmation, when the user confirms, then the account, every version of
  every book, every file and all credits are deleted at once; the user is signed out everywhere.
- **AC24** — Given an order, fix, rewrite, check with AI or paid image swap running at confirmation, when the user
  confirms, then each ends by its own flow's rules: an order or fix delivered, fixed or refunded within 24 hours (F3,
  F10), a rewrite, check with AI or paid image swap ended, or its credits returned, within 30 minutes (F7 AC36, N4;
  a paid image swap counts as running and the deletion waits for it, as for a rewrite: owner 2026-12-29, G11).
  When the last one ends, the deletion of AC23 happens at once. A free preview still being made is stopped, and
  nothing is charged or returned for it (assumption: the account is read-only, so it can no longer become an order).
- **AC25** — Given a deletion waiting for running work (AC24), when the user signs in, then they may watch the
  running work, download any version, and cancel the deletion; asking to order, start a free preview, buy a pack or
  the plan, pay per book, ask a fix, rewrite with AI, check with AI, swap an image (paid or "keep original") or save
  a text edit is refused with the reason and a pointer to cancelling the deletion (Q4: read-only, nothing new).
- **AC26** — Given running work that fails after the confirmation, when it returns credits, then those credits are
  given up with the rest (as the deletion screen said, AC19); a per-book payment is still refunded by F3 or F10,
  and the user is told of the refund.
- **AC27** — Given a deletion waiting for running work, when the user cancels it, then the account returns to
  normal use with its books and every credit it holds, including any returned since the confirmation; the plan
  stays cancelled, and a new subscription needs a new mandate (C7; assumption, as the plan was cancelled at once).
- **AC28** — Given the deletion has happened, when it completes, then a final message in the user's language, by
  email (or by SMS for a phone-only account), says the account, books and credits are deleted and that only the
  payment records the law requires are kept, and, when a renewal debit was announced or a plan or pack payment was
  pending, says what AC22 or AC22a says, and always what AC22b says; after it is sent, the address or number is not
  kept.
- **AC29** — Error path: given a deleted account, when anyone signs in with its Google account, address or phone
  number, then no account is found and they may sign up afresh, which makes a new, empty account with the
  sign-up credits (AC3; assumption: nothing but payment records remains to recognise the old account); any
  download of the old account's files fails (F8).
- **AC30** — Given a deleted account, when the admin looks for it, then no user, book, file or credit balance of it
  remains; only its payment records remain, with nothing that leads to its books.

## States and edge cases

| State | What the user sees | Notes |
|---|---|---|
| empty | A new account's library with no books and the sign-up credit balance (0 if the admin set 0) | AC3 |
| loading | The sign-in screen waiting for a code, link or Google; the code or link stays valid for 10 minutes / 1 hour | AC8, AC13 |
| partial / in progress | A sign-up waiting for its verification link; a deletion waiting for running work, read-only, with "cancel deletion" | AC6, AC25 |
| error (recoverable) | Wrong password, wrong or expired code or link, 15-minute pause, cancelled Google sign-in: each with the reason and a way on | AC7, AC12–AC16 |
| error (fatal) | None: every sign-in failure has a way to try again or reset; a confirmed deletion cannot be undone once it has happened | AC23, AC29 |
| success | Signed in, library and balance in the user's language; or the account deleted and the final message sent | AC11, AC28 |

| Edge case | Behaviour |
|---|---|
| A pending email-and-password sign-up, then Google with the same address | One account, the Google one (AC9); the pending sign-up is void and its password never works (AC31); sign-up credits once |
| A failing order during a waiting deletion | Credits given up (AC26); a per-book payment refunded |
| The user cancels the deletion, then subscribes again | A new plan with a new mandate under C7 (AC27) |
| A rewrite running at confirmation | Ends within 30 minutes by F7; its returned credits are given up (AC24, AC26) |

## Data in / data out

**In:** sign-in method; a Google account; an email address and a password of 8 or more characters; a phone
number with its country code; a one-time code; the app language, one of the nine; the deletion confirmation.
**Out:** an account with its sign-in methods, app language and credit balance; the user's library; verification,
sign-in, reset and deletion messages in the user's language, by email or, for a phone-only account, SMS.
**Persisted:** the account, its methods, its language and its credits survive sign-out and reload. After deletion
only the payment records the law requires remain.

## Out of scope

- Changing the app language after sign-up, and rendering the nine languages → feature-12.
- How a plan, its mandate and refunds are paid → feature-09; how a running order, fix, rewrite or check ends →
  feature-03, feature-10, feature-07.
- The admin setting the free sign-up credits, and the admin view → feature-11.
- Whether forfeiting credits at deletion is lawful, and which payment records the law requires: for a lawyer
  (SPEC §Left to Phase 4, `research/INDEX.md` question 39).
- Which sign-in, email and SMS services are used: Phase 4 ADRs.

## Open questions

**Kept by the owner, 2026-12-23:** at the Phase 2 sign-off the owner kept every answer marked "owner-delegated" below as their own ([SIGN-OFF.md](../SIGN-OFF.md) §1).

Q1–Q12 were asked of the owner with `AskUserQuestion` and answered by the owner. D1–D3 were settled after round 1
by delegation: the owner told the coordinating session on 2026-12-22 to go ahead with the recommended option, so
each is "owner-delegated 2026-12-22: recommended option", reviewed by the owner at the Phase 2 sign-off. D4 was
taken by `p5-01-plan-f02-order` (owner-delegated 2026-12-28: recommended option, for the owner's next bulk review)
and written here by `p5-07-plan-f01-accounts`, which also carried in G9–G11, the owner's own answers at the Phase 4
gate (HANDOFF §Decisions 2026-12-29). None is open.

| # | Question | Blocks | Asked of Amit on | Answer |
|---|---|---|---|---|
| Q1 | A renewal debit already announced when the account is deleted | AC22 | 2026-12-22 | Not taken; if taken anyway, refunded in full at once |
| Q2 | This month's plan fee at deletion | AC19, AC21 | 2026-12-22 | No refund; the remaining allowance is shown and given up with the credits |
| Q3 | Credits returned after the request by running work that fails | AC19, AC26 | 2026-12-22 | The screen says so up front; they are given up; money refunds still issued |
| Q4 | What the user may do between confirming and the deletion | AC25, AC27 | 2026-12-22 | Read-only: sign in, watch, download, cancel; nothing new |
| Q5 | Same email by different methods | AC9 | 2026-12-22 | One account per verified email; a phone-code account is its own |
| Q6 | Verifying an email-and-password sign-up | AC6, AC7 | 2026-12-22 | Verify first: no sign-in and no credits until the link is opened |
| Q7 | Code and link lifetimes, failed attempts, password length | AC5–AC8, AC13–AC15 | 2026-12-22 | Code 10 min, links 1 hour, single use; 5 wrong in a row pause 15 min; passwords 8+ |
| Q8 | Which phone numbers may use codes | AC8 | 2026-12-22 | Any country |
| Q9 | Proving identity before deletion | AC18 | 2026-12-22 | Sign in again if the last sign-in was over 10 minutes ago |
| Q10 | Telling the user the deletion is done | AC28 | 2026-12-22 | A final email, or SMS for a phone-only account |
| Q11 | Sign-in screen language before picking | AC2 | 2026-12-22 | The browser's language if one of the nine, else English |
| Q12 | Notices for a phone-only account | AC17 | 2026-12-23 | SMS instead of email, besides in-app |
| D1 | A waiting password sign-up when the address gets an account another way | AC31 | owner 2026-12-23 (delegated 2026-12-22, kept) | The waiting sign-up is void; a password only by reset |
| D2 | Telling the user of a refunded announced debit after deletion | AC22, AC28 | owner 2026-12-23 (delegated 2026-12-22, kept) | Told in advance, on the deletion screen and in the final message |
| D3 | Which sign-up credit amount a waiting sign-up gets | AC4 | owner 2026-12-23 (delegated 2026-12-22, kept) | The amount set when the account becomes usable |
| D4 | A new account's language when the picker is never used (known-issues-f01 m7) | AC3 | owner-delegated 2026-12-28: recommended option (`plans/feature-02-order.md` Risk 14) | The language the sign-up screen was shown in; not always English (b), no extra question at first sign-in (c) |
| G9 | A pack payment pending at confirmation, confirmed later (OQ-D1) | AC19, AC22a, AC28 | owner 2026-12-29 (Phase 4 gate, `architecture/account-deletion.md:261-265`) | Refunded in full |
| G10 | A payment captured late (OQ-D3) | AC19, AC22b, AC28 | owner 2026-12-29 (Phase 4 gate, `architecture/account-deletion.md:266-275`) | Accepted if its purchase is unpaid and the account open, else refunded; a plan's first or a paused plan's own payment captured late is refunded in full at once |
| G11 | A paid image swap running at confirmation (OQ-D2) | AC19, AC24, AC25 | owner 2026-12-29 (Phase 4 gate, `architecture/account-deletion.md:276-280`) | It counts as running; the deletion waits for it, as for a rewrite |

## Traceability

| AC | Source |
|---|---|
| AC1 | SPEC §Users and roles (Visitor); R1, R16 |
| AC2 | R4, R5; owner 2026-12-22 (p2-02) Q11 |
| AC3 | SPEC F1 steps 1–3, success; R15, R26, R5; owner-delegated 2026-12-28 D4 (known-issues-f01 m7) |
| AC4 | R15, R23; SPEC F11 success ("applies after it"); assumption: no retroactive grant; owner-delegated 2026-12-22 D3 |
| AC5 | owner 2026-12-22 (p2-02) Q7 |
| AC6 | R15, R26; owner 2026-12-22 (p2-02) Q6, Q7 |
| AC7 | SPEC F1 failure modes (expired code, try again); owner 2026-12-22 (p2-02) Q6, Q7 |
| AC8 | R26; owner 2026-12-22 (p2-02) Q7, Q8 |
| AC9 | R26; owner 2026-12-22 (p2-02) Q5 |
| AC10 | owner 2026-12-22 (p2-02) Q5; assumption |
| AC11 | SPEC F1 success; R5 |
| AC12 | SPEC F1 failure modes (wrong password); R26 |
| AC13 | SPEC F1 failure modes (expired code); owner 2026-12-22 (p2-02) Q7 |
| AC14 | SPEC F1 failure modes (reset); owner 2026-12-22 (p2-02) Q7 |
| AC15 | owner 2026-12-22 (p2-02) Q7 |
| AC16 | SPEC F1 failure modes (a way to try again); R26 |
| AC17 | R17, R5; SPEC F3; owner 2026-12-23 (p2-02) Q12 |
| AC18 | R14; owner 2026-12-22 (p2-02) Q9 |
| AC19 | R48, R14; owner 2026-12-22 (p2-02) Q2, Q3; owner 2026-12-29 G9, G10, G11; "because of a deletion" from SPEC F1 (known-issues-f01 m11) |
| AC20 | R48 (deletion only on confirmation) |
| AC21 | R48; C7; owner 2026-12-22 (p2-02) Q2; feature-09 Q15 (kept by the owner 2026-12-23) |
| AC22 | C7; R40; owner 2026-12-22 (p2-02) Q1 (card AC5), Q10; owner-delegated 2026-12-22 D2 |
| AC22a | R48; R40; feature-09 Q16; owner 2026-12-22 Q10; owner 2026-12-23 (SIGN-OFF.md X10); owner 2026-12-29 G9 (pack payments) |
| AC22b | R48; R40; owner 2026-12-29 G10; `architecture/deletion-payments.md` (late authorization); owner 2026-12-22 Q10, D2 (told in advance) |
| AC23 | R14, R48; SPEC F1 failure modes, F8 |
| AC24 | R48; SPEC F3, F7, F10; N4; R32, R38, R39, R42; owner 2026-12-22 (p2-02) Q4 (card AC7); assumption (free preview); owner 2026-12-29 G11; feature-07 AC36 |
| AC25 | owner 2026-12-22 (p2-02) Q4 (card AC7), read as "nothing new" for previews, swaps and text edits (known-issues-f01 m2); owner 2026-12-29 G11 |
| AC26 | R48, R12, R40; owner 2026-12-22 (p2-02) Q3 (card AC6) |
| AC27 | owner 2026-12-22 (p2-02) Q4; C7; R48; assumption (plan stays cancelled) |
| AC28 | R5; owner 2026-12-22 (p2-02) Q10, Q12; owner-delegated 2026-12-22 D2; owner 2026-12-29 G9, G10 |
| AC31 | R26; owner 2026-12-22 (p2-02) Q5, Q6; owner-delegated 2026-12-22 D1 |
| AC29 | R14, R48; SPEC F8 failure modes; assumption (new sign-up) |
| AC30 | R14, R48; SPEC F11 (admin sees every user) |
