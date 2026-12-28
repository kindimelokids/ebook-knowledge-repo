# Known issues — feature 11, admin

> Folded by `p0f-55-lean-review` on 2026-12-28 from the 10 open `p2-12-feature-11-admin.…` follow-up cards
> (`.f1-rewrite-credits-twice.m*` included), under `factory/standards/review-loop.md` §Follow-up cards. One entry per
> card: its id, severity, source, title, Goal and acceptance criteria, copied word for word (a wrapped line joined).
> "This card" in a criterion means the entry.

## INDEX
1. [How to use this list](#how-to-use-this-list) — read first, when you plan or build feature 11
2. [Medium](#medium) — 7 entries; prices, withdrawn plans, credit kinds, returns, a refund rule
3. [Low](#low) — 3 entries; row order, an observable, a card record

## How to use this list

- Read it when you plan (Phase 5) or build (Phase 6) feature 11, beside
  [feature-11-admin.md](feature-11-admin.md). Its Phase 5 planning card lists this file in `Files to load`.
- An entry that still applies becomes a criterion of a code card, citing its card id; one that no longer applies is
  dropped with a line why, on the planning card. No card is filed per entry.
- `p2-15`, which the criteria name, is done: an owner answer goes into [ANSWERS-F07-F12.md](../ANSWERS-F07-F12.md),
  as `p2-15`'s did. The cards themselves are in `board/done/` once released.

## Medium

### f1.m1-user-told-no-return
`p2-12-feature-11-admin.f1-rewrite-credits-twice.m1-user-told-no-return` · Medium · p2-12-feature-11-admin.f1-rewrite-credits-twice review round 1, 2026-12-22 (finding 2)
**Feature 11: what the user is told when a fix ends with nothing to pay back**

AC33 of `feature-11-admin.md` lets a fix end unfixed with nothing returned because the thing was already paid back, but only AC25 (an admin-triggered fix of a refunded book) says what the user is told. After `.f1`'s round-1 fix (AC34) the case may be reachable only through AC25; confirm, or state the message.

- [ ] AC1 — Every way a fix can end unfixed with nothing returned is listed, and for each the file states what the user is told, consistent with feature-10's failure notice.
- [ ] AC2 — Any choice with more than one real answer is asked of the owner (`spec-interview`), never guessed, and recorded on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are not edited here.

### f1.m3-ac34-book-window-return
`p2-12-feature-11-admin.f1-rewrite-credits-twice.m3-ac34-book-window-return` · Medium · p2-12-feature-11-admin.f1-rewrite-credits-twice review round 2, 2026-12-22 (finding 1)
**Feature 11: AC34 and a rewrite return during a book-window fix**

AC34 of `feature-11-admin.md` reads two ways when the admin returns a rewrite's credits while a fix in the book's window is running: its rule ("a run that may itself pay a thing back") lets the return go ahead, since by feature-10 O8 a book-window fix never returns rewrite credits; its list ("a fix covering the book or the rewrite") refuses it.

- [ ] AC1 — AC34 gives one outcome for a rewrite's credits returned by the admin while a fix in the book's window runs, and the same for a book refund while a fix in a rewrite's window runs, each traced.
- [ ] AC2 — Any choice with more than one real answer is asked of the owner (`spec-interview`), never guessed, and recorded on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are not edited here.

### m1-pack-plan-price-seen
`p2-12-feature-11-admin.m1-pack-plan-price-seen` · Medium · p2-12-feature-11-admin review round 1, 2026-12-22 (finding 5)
**Feature 11: a pack or plan price changed while a user is paying**

AC6 says a user is charged the per-book price they saw; AC8 and AC9 do not say what a user pays for a pack or a plan whose price the admin changes between showing it and payment.

- [ ] AC1 — A user shown a pack at ₹99 who pays after the admin raised it to ₹149 is charged an amount the file states, with its source (owner answer or SPEC).
- [ ] AC2 — Any choice with more than one real answer is asked of the owner (`spec-interview`), never guessed, and recorded on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are not edited here.

### m2-withdrawn-plan
`p2-12-feature-11-admin.m2-withdrawn-plan` · Medium · p2-12-feature-11-admin review round 1, 2026-12-22 (finding 6)
**Feature 11: what happens to subscribers of a plan the admin stops offering**

AC10 lets existing subscriptions of a withdrawn plan renew on their own terms until cancelled, carrying over the owner's answer about price changes (Q4) without its own answer; ending subscriptions at the end of the period is another real answer.

- [ ] AC1 — AC10 states what happens to existing subscribers of a withdrawn plan, traced to an owner answer (asked, or delegated and so marked).
- [ ] AC2 — Any choice with more than one real answer is asked of the owner (`spec-interview`), never guessed, and recorded on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are not edited here.

### m3-credit-kinds
`p2-12-feature-11-admin.m3-credit-kinds` · Medium · p2-12-feature-11-admin review round 1, 2026-12-22 (finding 7)
**Feature 11: credit kinds after admin grants, returns and refunds**

A4 says credits are whole numbers but the glossary it cites does not; A5 covers only AC22; AC23 does not say whether plan-allowance credits returned by an admin refund expire at the monthly reset (R22) or never (R44).

- [ ] AC1 — A4 cites a source that says it or becomes an owner answer; AC23 states the expiry of every kind of credit it returns, traced.
- [ ] AC2 — Any choice with more than one real answer is asked of the owner (`spec-interview`), never guessed, and recorded on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are not edited here.

### m4-admin-fix-after-7-days
`p2-12-feature-11-admin.m4-admin-fix-after-7-days` · Medium · p2-12-feature-11-admin review round 1, 2026-12-22 (finding 8)
**Feature 11: what a failed admin fix returns after the book's 7 days**

AC26's "returned as F10 and F3 say" is ambiguous after the book's 7 days, where F10 returns open-window rewrite credits and not the book's price (R41, R50), while the owner's Q2 answer says "what was paid returns".

- [ ] AC1 — AC26 states, for an admin fix after the book's 7 days that ends unfixed, exactly what returns (the book's price, or rewrite credits), traced to Q2 and R41/R50 without contradiction.
- [ ] AC2 — Any choice with more than one real answer is asked of the owner (`spec-interview`), never guessed, and recorded on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are not edited here.

### m5-credits-refund-c64
`p2-12-feature-11-admin.m5-credits-refund-c64` · Medium · p2-12-feature-11-admin review round 1, 2026-12-22 (finding 9)
**Feature 11: the credits refund of an old payment and RBI's original-method rule**

AC24's trace cites `payments-india` C6.4, which requires refunds to the original method unless the payer asks otherwise; AC24 returns credits without the payer asking, and the tension is not recorded for Phase 4's legal review.

- [ ] AC1 — AC24's trace no longer presents C6.4 as support, and the tension is recorded where Phase 4's legal questions are kept (for p2-15 to carry into SPEC §Left to Phase 4).
- [ ] AC2 — Any choice with more than one real answer is asked of the owner (`spec-interview`), never guessed, and recorded on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are not edited here.

## Low

### f1.m2-question-order
`p2-12-feature-11-admin.f1-rewrite-credits-twice.m2-question-order` · Low · p2-12-feature-11-admin.f1-rewrite-credits-twice review round 1, 2026-12-22 (finding 3)
**Feature 11: Open questions rows out of order**

The Open questions table of `feature-11-admin.md` lists rows 13, 15, 16, 14: a reader scanning by number may think Q14 is absent.

- [ ] AC1 — The Open questions rows are in number order.
- [ ] AC2 — Any choice with more than one real answer is asked of the owner (`spec-interview`), never guessed, and recorded on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are not edited here.

### m6-wording-observable
`p2-12-feature-11-admin.m6-wording-observable` · Low · p2-12-feature-11-admin review round 1, 2026-12-22 (finding 10)
**Feature 11: an observable test for "not made by translating another"**

AC28's "none is made by translating another" cannot be observed by a stranger with the app in front of them.

- [ ] AC1 — AC28 is stated as something a tester can observe (for example, saving one language's wording leaves the other eight unchanged).
- [ ] AC2 — Any choice with more than one real answer is asked of the owner (`spec-interview`), never guessed, and recorded on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are not edited here.

### m8-card-record
`p2-12-feature-11-admin.m8-card-record` · Low · p2-12-feature-11-admin review round 2, 2026-12-22 (finding 3)
**Feature 11: the parent card's AC3 evidence and its answers list**

The parent card's AC3 evidence row still says "Q1-Q11, or an assumption A1-A8" (A2 and A8 were removed; Q12-Q14 added), and two handoff-log lines sit between answer 11 and answer 12 under "Owner answers for p2-15".

- [ ] AC1 — `p2-15` reads all 14 owner answers of `p2-12` (11 owner, 3 delegated) from one unbroken list, and the AC3 evidence row names Q1-Q14 and A1, A3-A7.
- [ ] AC2 — Any choice with more than one real answer is asked of the owner (`spec-interview`), never guessed, and recorded on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are not edited here.
