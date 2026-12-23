---
id: feature-10-fixes-refunds
title: Fix a delivered book within 7 days, or refund it
flow: F10
priority: must
status: draft
spec: ../SPEC.md
created: 2026-12-22
---

# feature-10 — Fix a delivered book within 7 days, or refund it

## INDEX
1. [User story](#user-story)
2. [Acceptance criteria](#acceptance-criteria) — the contract; read first
3. [States and edge cases](#states-and-edge-cases)
4. [Data in / data out](#data-in--data-out)
5. [Out of scope](#out-of-scope)
6. [Open questions](#open-questions) — twelve answered by the owner, one delegated (D1), 2026-12-22
7. [Assumptions](#assumptions) — points with one real answer, stated by the author, not the owner
8. [Traceability](#traceability)

## User story

As a user, I want a delivered book, or a part I rewrote with AI, fixed for free when something is wrong with it
within 7 days, and my money back if it cannot be fixed, so that I never pay for a broken book.

## Acceptance criteria

Terms are SPEC.md's glossary. **Window**: the time in which a free fix may be asked for, 168 hours (O6). The
**book's window** starts when the book is delivered (A1); a **rewrite's window** starts when the version made by
that "rewrite with AI" is in My Library (A1), and covers only the part rewritten: the chapter text, or the
chapter's tips, worksheet or QnA (O1). "Told" means by email and in-app notice, in the user's app language (A5).
Times run from the fix request (A6).

### Asking for a fix

- **AC1** — Given a book delivered less than 168 hours ago, when the user asks for a fix of any version of it,
  saying what is wrong, then the request is accepted at no charge, and the fix may cover any part of the book.
- **AC2** — Given a book whose window has ended, and a chapter whose worksheet was rewritten with AI less than
  168 hours ago, when the user asks for a fix naming that worksheet, then the request is accepted at no charge and
  the fix covers that worksheet only.
- **AC3** — Given a book whose window has ended and several parts with open rewrite windows, when the user's
  request names two of them, then it is accepted, the fix covers both parts, and it counts as one request in each of the two windows.
- **AC4** — *Error path.* Given a book delivered 168 hours or more ago, with no rewrite window open, when the user
  asks for a fix, then it is refused before anything runs, nothing is charged, and the user sees why: the book's
  7 days ended on the date and time shown in their time zone.
- **AC5** — *Error path.* Given a book whose window has ended, and a chapter whose worksheet only was rewritten
  in the last 168 hours, when the request names that chapter's text (or any part with no open window), then it is
  refused with the reason, and the user is shown each part that may still be fixed and until when.
- **AC6** — *Error path.* Given a fix request whose "what is wrong" is empty, when the user sends it, then it is
  refused and the user is asked to say what is wrong; no request is counted (A2).
- **AC7** — *Error path.* Given a fix running that covers a window, when the user asks for another fix covering
  that window, then it is refused, and the user is shown the running fix and when it will end.
- **AC8** — *Error path.* Given 3 fix requests already accepted in one window, when the user asks for a 4th
  covering that window, then it is refused with the reason; another window of the same book still accepts
  requests up to its own 3. A request inside the book's window counts against the book's window only (A4).
- **AC9** — Given a window that closes while a fix covering it runs, when that fix continues, then it runs to its
  end under AC14 to AC20, as a request made inside the window.

### Making the fix

- **AC10** — Given an accepted request on a chosen version, when the fix runs, then it makes a new version from
  the chosen one that keeps the order's book type, tier, language, reader level, pages ordered N, extras and
  disclaimer choice (A3); every earlier version stays in My Library unchanged and downloadable.
- **AC11** — Given a version in which the user edited chapter 3's text themselves (F7), when a fix is asked for
  naming chapter 5 only, then chapter 3's text in the fixed version is identical to the chosen version's; given
  the request names chapter 3, then the fix may change it.
- **AC12** — Given a fix through rewrite windows (AC2, AC3), when the fixed version is made, then only the parts
  the request covers differ from the chosen version; every other part is identical.
- **AC13** — Given the fix's new version, when it is validated (F4), then the free checks run on the whole
  version and the AI judge on the parts the fix may change, judging their repetition against the rest of the
  book (feature-04 AC2). Each failure belongs to the part it is found in: a failure of any free check (counts,
  required sections, MCQ and QnA answers, readability) found only in a part the fix may not change (AC11, AC12)
  is listed to the user as a warning, as after their own edit (F7), and does not fail the attempt (D1). A
  failure in a part the fix may change, and the checks of the whole book (N to N+2 pages in the screen PDF, the
  print-ready interior PDF and a fixed-layout EPUB; every page the fix changed matching the type's template; the
  disclaimer page where F4 requires it), decide the result: the fix meets them by changing only the parts it may
  change, and an attempt that cannot fails (AC18). A template difference on a page the fix did not touch is a
  warning (feature-04 AC2, D4; owner 2026-12-23, [SIGN-OFF.md](../SIGN-OFF.md) X11).
- **AC13a** — Given a fix that must make a new image for a book whose image model is retired (feature-06 AC36),
  when it runs, then it remakes every AI image and restyled upload of the book with the tier's current model and
  the same style, and its notice says so (feature-06 O21; owner 2026-12-23, X6).
- **AC33** — *Error path.* Given a version in which the user's own edits left chapter 3's worksheet empty and
  chapter 3's text failing the readability check (both saved with warnings, F7), when a fix naming chapter 5 only
  is validated, then the required-sections, counts and readability failures on chapter 3 are listed as warnings
  and do not fail the attempt: the fix passes or fails on chapter 5 and the checks of the whole book, and no
  refund (AC20) can come from chapter 3. The same holds for every part outside a rewrite-window fix (AC12) (D1).
- **AC14** — Given the fixed version passes F4, when it is ready, then it is in My Library with its screen PDF,
  print-ready PDF and EPUB, the user is told it is fixed, and the request is ended as fixed, with nothing
  refunded.
- **AC15** — Given a fix whose new version passes on its first attempt, when its time is measured from the
  request, then it is in My Library within 30 minutes.
- **AC16** — Given a fixed version that passed F4, when the user says it is still wrong while the window is open
  and under its 3 requests, then a new request is accepted (AC1–AC3); the earlier fix stays a success and
  returns nothing.
- **AC17** — Given a fix delivered on day 6 of the book's window, when the user looks at the book's window, then
  it still ends 168 hours after the book's delivery; no fix opens or extends a window.

### When a fix fails

- **AC18** — *Error path.* Given a fix attempt that cannot finish, or whose version still fails F4 after its parts
  are regenerated up to 2 times, when the attempt ends, then another attempt starts with no action from the user,
  up to 3 more attempts in all.
- **AC19** — *Error path.* Given a fix not ended 30 minutes after the request, when the 30 minutes pass, then the
  user is told it is delayed and will end fixed or refunded within 24 hours of the request, and the admin view
  lists it as a fix not ended after 30 minutes.
- **AC20** — *Error path.* Given a fix covering the book's window, when every attempt has failed or 24 hours have
  passed since the request, then within that 24 hours the book gets back what was paid for it, at once and with no
  action from the user: the credits spent return to the user's balance, or the per-book payment's refund is
  issued, and the user is told; no new version is made, and every version stays as it was.
- **AC21** — Given AC20 returns credits that came from a plan's allowance, when the next month starts, then those
  credits are still in the balance; they never expire, like pack credits.
- **AC22** — Given AC20 issues a per-book payment's refund, when the user is told, then the message states how
  long their bank may take to show it, as the chosen payment provider publishes it.
- **AC23** — Given a book refunded under AC20 that had a chapter rewritten with AI on day 5, when the refund is
  made, then that rewrite's credits are not returned; only what was paid for the book.
- **AC24** — Given a book refunded under AC20, or by the admin (feature-11 AC23, AC24; O11), when the user opens My Library, then every version is there,
  downloadable and editable; and when the user asks for any fix of that book, in its window or a rewrite's,
  then it is refused with the reason that the book was refunded.
- **AC25** — *Error path.* Given a book whose window has ended and chapter 2 rewritten with AI twice, the first
  rewrite's window closed at the request and the second's open, when a fix naming chapter 2 has every attempt
  fail, or 24 hours pass, then the second rewrite's credits return at once and the user is told; the first
  rewrite's do not, the book's price is not returned, and no new version is made. A fix covers the rewrites of
  the parts it names whose windows are open at the request (R50, O2).
- **AC26** — Given a covered rewrite whose window was open at the request and closes while the fix runs, when
  the fix finally fails, then that rewrite's credits are returned.
- **AC27** — Given a chapter that was rewritten twice with AI, both rewrites' windows open at the request, when a
  fix covering that chapter finally fails, then the credits of both rewrites return.
- **AC28** — Given rewrite credits returned under AC25, or by the admin (feature-11 AC22; its answer 15), when the user asks for another fix of that rewritten
  part, then it is refused with the reason; the windows of the book's other rewrites still accept requests.
- **AC29** — Given an order that failed before delivery, when the user looks for a fix, then the order has no
  window and no fix is offered; its refund is F3's, and F10 returns nothing for it.

### Around the fix

- **AC30** — Given the admin triggers a fix of a book whose windows have all ended (F11), when it passes F4, then
  it is a new version as in AC14; when every attempt fails or 24 hours pass, then nothing is returned
  automatically, the version stays as it was, and the admin view shows that the fix failed.
- **AC31** — Given a fix running, when the user asks to delete their account, then the fix ends by these rules,
  fixed or refunded, before the account, books, files and credits are deleted; no delivered book is refunded
  because of the deletion.
- **AC32** — Given every accepted fix in a Phase 7 run, including forced failures, when 24 hours have passed
  since each request, then 100% have ended fixed or refunded, or, for a fix of an already-refunded book (feature-11
  AC25) or an admin-triggered fix after every window (AC30), ended unfixed with nothing returned (N4); none waited
  for the user.

## States and edge cases

| State | What the user sees | Notes |
|---|---|---|
| empty | No fix offered: no book delivered, a free preview only, or every window ended | AC4, AC29 |
| request form | The version, what is wrong, and (after the book's 7 days) the parts with open windows and their end times | AC1–AC5 |
| in progress | The fix running, the time asked, and that it ends within 24 hours | AC7, AC18 |
| delayed (30 min) | Notice that it is late and will end fixed or refunded within 24 hours | AC19 |
| error (recoverable) | Refused request with the reason: window ended, part not in a window, empty complaint, fix running, 3 used, book refunded | AC4–AC8, AC24, AC28 |
| error (fatal) | Book refunded (price) or rewrites' credits returned, with the bank's time for a refund | AC20–AC27 |
| success | The fixed version in My Library, with its four files, and the user told | AC14 |

## Data in / data out

**In:** a fix request: the version chosen (required), what is wrong (required, non-empty text), and, after the
book's 7 days, the parts with open windows that it names (at least one).
**Out:** a new version with its four files (success); or credits back in the balance, or a per-book refund issued
(failure); a notice to the user at success, delay and failure.
**Persisted:** every request with its time, version, text, covered windows and outcome; each window's start, end,
requests used, and whether it is closed by a refund; every version, kept as it was (C2).

## Out of scope

- How the fix chooses what to regenerate and how it is built → Phase 4 ADRs.
- The admin's own fix, refund and credit screens → feature-11.
- An order that fails before delivery → feature-03 (F3 refunds it).
- The validator's checks themselves → feature-04; the editor and "rewrite with AI" → feature-07.
- Each provider's published bank time → Left to Phase 4 (SPEC.md).

## Open questions

**Kept by the owner, 2026-12-23:** at the Phase 2 sign-off the owner kept every answer marked "owner-delegated" below as their own ([SIGN-OFF.md](../SIGN-OFF.md) §1).

All asked of the owner on 2026-12-22 with `AskUserQuestion`; every answer is recorded as "owner 2026-12-22 (On)".

| # | Question | Blocks | Answer (owner 2026-12-22) |
|---|---|---|---|
| O1 | A rewrite of tips, worksheet or QnA: what may its window's fix touch? (card AC5) | AC2, AC5, AC12 | Only the rewritten part |
| O2 | R50's "window still open": at the request or at the final failure? (card AC6) | AC25, AC26 | At the request |
| O3 | When does a fix count as fixed? | AC14, AC16, AC20 | When its version passes the validator (F4) |
| O4 | How many fix requests per window? | AC7, AC8 | Up to 3, one at a time |
| O5 | May a fix change text the user edited? | AC11 | Only if the request names that part |
| O6 | How is "7 days" measured? | AC1–AC5 | Exactly 168 hours |
| O7 | What happens to a refunded book? | AC24 | Kept, editable; its windows close |
| O8 | Does a failed whole-book fix also return rewrite credits? | AC23 | No, the book's price only |
| O9 | Does a fix open or extend a window? | AC17 | No |
| O10 | An admin fix after the windows fails: what comes back? | AC30 | Nothing automatic; the admin decides |
| O11 | Does a book refund close the rewrites' windows? | AC24 | Yes, every window on the book |
| O12 | Does returning a rewrite's credits close its window? | AC28 | Yes; other rewrites' windows untouched |

Delegated choice: the owner said on 2026-12-22 "go ahead with your recommended approach" for questions raised
after the interview; this one is recorded as owner-delegated, not as the owner's own pick.

| # | Choice | Blocks | Answer |
|---|---|---|---|
| D1 | A fix may not touch some parts (AC11, AC12): are they judged? | AC13, AC33 | owner 2026-12-23 (delegated 2026-12-22: recommended option, kept). A failure of any free check found only in a part the fix may not change is a warning, as in F7, and never fails the fix; failures in the parts it may change, and the whole-book checks (pages, template, disclaimer), decide. Stated per check by `.f1` (round 2 of `p2-11`): same choice, no new one |

## Assumptions

Points with one real answer, stated here by the author; not owner answers.

| # | Assumption | Rests on |
|---|---|---|
| A1 | "Delivery" is the moment a version, with its four files, is in My Library: the book's first version for the book's window, the rewritten version for a rewrite's | SPEC F3 Success, F10 Trigger |
| A2 | A request must say what is wrong; an empty one is not a request | SPEC F10 Trigger ("saying what is wrong") |
| A3 | A fix keeps every choice of the order; changing them is a new order | SPEC F10 Steps ("regenerated or corrected"); R18 |
| A4 | A request made inside the book's window counts against the book's window only, even where a rewrite's window is also open | SPEC F10 Steps (within the 7 days "the whole book may be fixed"); O4 |
| A5 | The user is told as for an order: email and in-app notice, in the app's language | R17, R5 |
| A6 | The 30 minutes and 24 hours run from the fix request | R35 ("within 30 minutes of the request"); R39 |

## Traceability

| AC | Source |
|---|---|
| AC1 | SPEC F10 Trigger, Steps; R12, R41; O6; A1, A2; `competitors` C3.2 (CONFIRMED: fix within 7 days, refund only if not possible) |
| AC2 | R41, R47; O1, O6; A1 |
| AC3 | R41, R50 ("every rewrite the fix covered"); O1 |
| AC4 | SPEC F10 Failure ("refused with the reason"); O6 |
| AC5 | R41; O1 |
| AC6 | A2 |
| AC7 | O4 |
| AC8 | O4; A4 |
| AC9 | O2 (window judged at the request); N4 |
| AC10 | SPEC F10 Steps ("as a new version"); C2; F8; R18; A3 |
| AC11 | O5; R28; SPEC F7 ("the app never replaces the user's text") |
| AC12 | R41; O1 |
| AC13 | SPEC F10 Steps ("validated (F4)"); R10; N3, N5, N6, N7 (whole-book checks hold for 100% of versions); D1 (owner-delegated 2026-12-22); feature-04 AC2, AC8–AC11, D4; owner 2026-12-23 (X11) |
| AC13a | feature-06 O21, AC36; C4; owner 2026-12-23 (X6) |
| AC14 | SPEC F10 Success; R9; O3; A5 |
| AC15 | R35; N2 |
| AC16 | O3, O4 |
| AC17 | O9 |
| AC18 | R39, R49; SPEC F4 Failure; N4 ("no step after acceptance waits for the user") |
| AC19 | R39; N4; SPEC F11 Steps; A5, A6 |
| AC20 | R12, R39, R40, R41; SPEC F10 Failure ("issued as in F3"); O3; N4; A6 |
| AC21 | R44 |
| AC22 | R40; `payments-india` C6.1 (CONFIRMED: Razorpay's 3-5 then 5-7 working days; provider chosen in Phase 4) |
| AC23 | R41; O8 |
| AC24 | O7, O11; F8; feature-11 AC23, AC24 |
| AC25 | R41, R50; O2; SPEC F10 Failure ("not the book's price") |
| AC26 | R50; O2 |
| AC27 | R50 ("every rewrite the fix covered") |
| AC28 | O12; feature-11 answer 15, AC22 |
| AC29 | SPEC F10 Failure ("A failed order is refunded by F3, not here"); R32 |
| AC30 | SPEC F10 Failure ("the admin may still trigger a fix, F11"); R23; O10 |
| AC31 | R14, R48; SPEC F1 Failure |
| AC32 | N4; R39, R40; feature-11 answer 13; owner 2026-12-23 (X1) |
| AC33 | D1 (owner-delegated 2026-12-22); R28; SPEC F7 (failed free checks after an edit are warnings); feature-07 AC13 (an empty required section may be saved with a warning); O5 |
