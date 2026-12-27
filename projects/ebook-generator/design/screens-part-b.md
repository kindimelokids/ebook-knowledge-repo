# Screens, Part B — payments, fixes and refunds, admin (F9–F11)

> Each screen below carries the actions listed against it in [screens-actions.md](screens-actions.md), and shows all six states.
> Source ids read `f09 AC20` = feature-09 acceptance criterion 20. Written by `p3-01-screen-inventory`.

## INDEX
1. [Payments: B01 Prices](#b01-prices) · [B02 Billing country](#b02-billing-country) · [B03 Credit packs](#b03-credit-packs) · [B04 Monthly plan](#b04-monthly-plan) · [B05 Pay](#b05-pay) · [B06 Receipt](#b06-receipt) · [B07 Billing and balance](#b07-billing-and-balance)
2. [Fixes: B08 Request a fix](#b08-request-a-fix) · [B09 Fix progress and result](#b09-fix-progress-and-result)
3. [Admin: B10 Gate](#b10-admin-gate) · [B11 Home](#b11-admin-home) · [B12 Prices, packs, plan](#b12-admin-prices-packs-and-plan) · [B13 Settings](#b13-admin-settings) · [B14 Users and books](#b14-admin-users-and-books) · [B15 Book](#b15-admin-book) · [B16 Payments](#b16-admin-payments-and-credits) · [B17 Costs](#b17-admin-costs) · [B18 Overdue](#b18-admin-overdue-list) · [B19 Findings](#b19-admin-findings-list) · [B20 Disclaimer wording](#b20-admin-disclaimer-wording)

## How to read a screen

The six states are those of [screens-part-a.md](screens-part-a.md) §How to read a screen. Amounts come in rupees for a
billing country of India and US dollars for any other (f09 AC2); the app language never changes the currency (f12 AC10).
The admin view is in the app language too (f12 AC5), and Urdu mirrors it like any screen. A phone-only account gets by
SMS what other accounts get by email (f01 AC17). Which payment provider is used is Phase 4's; no screen depends on it.

## B01 Prices
Carries: F9.01, F9.03. Per-book prices by tier, every pack and the plan, in both currencies for a visitor, in the user's own for a signed-in user.
- Empty: not applicable: the admin must set prices above zero before launch (f11 AC7); an admin-stopped pack or plan is simply not listed.
- Loading: prices being fetched.
- In progress: not applicable: nothing runs on this page.
- Recoverable error: not applicable: no user input; reaching a buy button signed out goes to sign-up (f02 AC2).
- Fatal error: not applicable: the page only shows what the admin set.
- Success: a visitor sees rupees and dollars side by side, as set, no conversion (f09 AC1); a user with a billing country sees that one currency (AC2, AC3).
- Urdu / phone-only: Urdu mirrors the table; digits 0–9 and the currency sign keep their order (f12 AC9); phone-only: unchanged.

## B02 Billing country
Carries: F9.02. The one-time choice of India or another country, asked before a price is first shown.
- Empty: nothing chosen yet; both options offered (f09 AC2).
- Loading: the choice being saved.
- In progress: not applicable: a single choice, no running step.
- Recoverable error: not applicable: choosing one of two cannot fail.
- Fatal error: not applicable: nothing here can fail beyond the page's own reachability.
- Success: country saved; every price and payment after it in its currency (f09 AC2); no way to change it afterwards (AC3).
- Urdu / phone-only: Urdu mirrors it; phone-only: unchanged.

## B03 Credit packs
Carries: F9.07. The packs on sale, their credits and prices, buying one.
- Empty: no pack on sale: says so and offers per book or the plan (f11 AC8: the admin may stop offering a pack).
- Loading: packs being fetched.
- In progress: a purchase pending shows "pending", nothing added (f09 AC21).
- Recoverable error: a payment that failed or was cancelled: nothing charged, try again from B05 (AC20).
- Fatal error: not applicable: every failed payment may be tried again (f09 States table).
- Success: credits added to the balance at once, a receipt (B06), no recurring registration asked (AC7).
- Urdu / phone-only: Urdu mirrors it; phone-only: the receipt text arrives by SMS (preamble rule of SPEC §Core flows).

## B04 Monthly plan
Carries: F9.09, F9.10, F9.12–F9.14, F9.22, F9.23. One plan: subscribe, state, cancel, undo cancel (re-registering the method), pay a paused plan.
- Empty: no plan: the one plan with its price in the user's currency and its allowance, and "subscribe" (f09 AC9).
- Loading: the mandate being registered with extra authentication, then the first payment (AC10).
- In progress: active with the next renewal date and the 24-hour notice rule; ending with the end date, allowance usable until then and "undo cancel"; paused with "pay now" and the retries (AC11, AC12, AC17, AC24); "undo cancel" first registers the method again with extra authentication, takes no payment, and the plan renews at its old price and allowance (AC18, AC28).
- Recoverable error: renewal failed, plan paused, allowance removed, "pay now" or change method (AC23); a payment failed or cancelled: try again (AC20); a second plan is never offered (AC12).
- Fatal error: not applicable: a paused plan resumes when paid, or ends when cancelled (f09 States table, AC26).
- Success: subscribed, allowance added, plan active, renewal date shown, receipt (AC10); cancel confirmed with end date and "nothing refunded" shown before (AC17); an admin price change leaves a subscriber's terms (AC19).
- Urdu / phone-only: Urdu mirrors it, dates and amounts keep digits 0–9; phone-only: the renewal notice, paused notice and receipts come by SMS.

## B05 Pay
Carries: F9.05, F9.16, F9.17. The pay screen for a book, a pack or a plan month: method, amount, result.
- Empty: the purchase, the amount in the user's currency and the methods; a card never saved by default (f09 AC27).
- Loading: the payment in progress (f09 States table).
- In progress: pending: the result not yet known, shown as "pending" with no order accepted and nothing added; the user may pay again by the same or another method (AC21).
- Recoverable error: failed, declined or cancelled: nothing charged, the reason where given, try again without refilling the order (AC20); an extra payment for a purchase already paid: "took nothing, already paid", no try again (AC20, AC22).
- Fatal error: not applicable: no failed payment is final (f09 States table).
- Success: confirmed: the order accepted and generation started, or the credits or allowance added, a receipt (AC5–AC7); the amount charged is the amount shown (AC4).
- Urdu / phone-only: Urdu mirrors it; card number, amounts and dates stay left to right; phone-only: unchanged.

## B06 Receipt
Carries: F9.06. A receipt per confirmed payment: what was bought, amount, currency, date.
- Empty: not applicable: one exists only for a confirmed payment.
- Loading: the receipt being fetched when the user returns.
- In progress: not applicable: a receipt exists only once the payment is confirmed.
- Recoverable error: not applicable: nothing for the user to fix.
- Fatal error: not applicable: nothing here can fail beyond the page's own reachability.
- Success: on screen, or in the app if the user left, and by email (f09 AC6); names the book's topic and tier, the pack, or the plan month with its dates.
- Urdu / phone-only: Urdu mirrors it; the title of a book in another script shows in its own (f12 AC7); phone-only: by SMS, since no email exists.

## B07 Billing and balance
Carries: F9.04, F9.08, F9.19–F9.21. Balance split, billing country read-only, saved payment methods, payments and receipts.
- Empty: a balance of 0, no plan, no payments, and the ways to buy (f09 States table).
- Loading: the balance and history being fetched.
- In progress: a pending payment listed as "pending" (AC21).
- Recoverable error: not applicable: nothing here can be edited; a paused plan points to B04.
- Fatal error: not applicable: read-only history, nothing to fail.
- Success: allowance with its end date shown apart from credits that never expire, no expiry on packs (AC8); allowance spent first (AC16); the billing country with no way to change it (AC3); at most a card's last four digits and issuer (AC27); every payment and receipt.
- Urdu / phone-only: Urdu mirrors it, numbers keep digits 0–9; phone-only: no email shown, a phone number instead.

## B08 Request a fix
Carries: F10.01–F10.03, F10.08, F12.08. Choose a version, say what is wrong, after 7 days pick parts with open rewrite windows.
- Empty: no fix offered: no delivered book, a preview only, or every window ended (f10 States table).
- Loading: the request being sent.
- In progress: the request form: the version, what is wrong, and after the book's 7 days the parts with open windows and when each ends (AC1–AC5).
- Recoverable error: refused with the reason: 7 days ended on the date and time shown, part not in a window, empty complaint, a fix already running, 3 used in that window, book refunded or rewrite credits returned (AC4–AC8, AC24, AC28).
- Fatal error: not applicable: a refusal never changes the book (f10 AC4).
- Success: request accepted at no charge, taken to B09 (AC1, AC2).
- Urdu / phone-only: Urdu mirrors it; "what is wrong" may be typed in any language and the fix is in the book's language (f12 AC13); times show in the user's time zone (f10 AC4); phone-only: unchanged.

## B09 Fix progress and result
Carries: F10.04–F10.07, F10.11. The running fix, delay, the fixed version, warnings for parts it may not change, the failure with what came back.
- Empty: not applicable: reached only from an accepted request.
- Loading: the fix starting; stages as in the progress page of an order (f03 AC1 applied to a fix).
- In progress: running, the time asked, "ends within 24 hours"; "attempt k" after a failure; at 30 minutes "delayed, will end fixed or refunded within 24 hours" (f10 AC7, AC18, AC19).
- Recoverable error: not applicable as an error: another attempt starts by itself (AC18).
- Fatal error: ended unfixed: the credits returned or the per-book refund issued with the bank's time; a rewrite's credits only for its own window; no new version (AC20–AC27).
- Success: the fixed version in My Library with four files, the user told, any free-check failure found only in a part the fix may not change listed as a warning and not failing the fix (f10 AC13, AC33), nothing refunded, "still wrong" opens a new request while the window and its 3 requests last (AC14, AC16).
- Urdu / phone-only: Urdu mirrors it; phone-only: the delay, fixed and refund notices by SMS (f01 AC17).

## B10 Admin gate
Carries: F11.01. What anyone but the admin meets when opening the admin address.
- Empty: not applicable: no admin data is ever shown here.
- Loading: the sign-in check.
- In progress: not applicable: no work runs here.
- Recoverable error: a visitor is asked to sign in and sees no admin data (f11 AC1).
- Fatal error: a signed-in user who is not the admin is refused: "for the admin only", no data, and any action sent for them changes nothing (AC2, AC3).
- Success: the admin signed in reaches B11 (AC4).
- Urdu / phone-only: Urdu mirrors the message; phone-only: unchanged.

## B11 Admin home
Carries: F11.02. The way to every part: prices, users and books (both on B14), payments, costs, overdue, findings, disclaimer wording.
- Empty: no users, books or payments yet: each part says it has none; overdue and findings are empty lists (f11 States table).
- Loading: each part shows it is loading, no stale number shown as current.
- In progress: the overdue and findings parts shown as lists (f11 AC17, AC18); counts on this page, so what needs the owner shows at once, are the list author's choice, not the spec's.
- Recoverable error: not applicable: it only links; each part has its own errors.
- Fatal error: not applicable: only the gate (B10) refuses.
- Success: every part reachable (f11 AC4).
- Urdu / phone-only: Urdu mirrors it; phone-only: the admin is a user who may use any method.

## B12 Admin prices, packs and plan
Carries: F11.03–F11.05. Per-book price per tier, packs, the one plan, each in rupees and dollars.
- Empty: not applicable: prices exist before launch (f11 States table); no pack on sale shows an "add a pack" state.
- Loading: the save being applied.
- In progress: saved changes take effect on orders priced after them; existing subscribers keep their terms (f11 AC5, AC9).
- Recoverable error: a missing, zero, negative or non-number amount refused naming the field, old price in force (AC7); a stopped plan stays for existing subscribers (AC10).
- Fatal error: not applicable: a refused save never changes anything.
- Success: the saved value shown as current, with the date it took effect (f11 Persisted).
- Urdu / phone-only: Urdu mirrors it; amounts keep digits 0–9; phone-only: not applicable: the admin screen has no channel of its own.

## B13 Admin settings
Carries: F11.06, F11.07. Free sign-up credits, preset image styles (add, retire, with samples).
- Empty: a free-credits amount of 0 is valid; the style list always has 4 to 6 at launch (f06 Terms).
- Loading: the save being applied.
- In progress: not applicable: no running work.
- Recoverable error: a negative or non-whole credit amount refused, old amount stays (f11 AC12).
- Fatal error: not applicable: a refused save changes nothing.
- Success: new accounts get the new amount, none existing changes (AC11); an added style is offered on the order form, a retired one is no longer offered and books keep it (f06 AC4).
- Urdu / phone-only: Urdu mirrors it; phone-only: not applicable: admin only.

## B14 Admin users and books
Carries: F11.08–F11.10, F11.21. Every account, search of accounts, one account's detail, billing country, a credit grant; and
B14 is also the book list: every book of every user (SPEC F11 step 2: the admin "sees every user, book, payment"), each opening B15.
- Empty: no accounts, or no books: "none" (f11 States table); an account search with no match says so (f11 AC13 searches accounts by email or phone; no source asks for a book search).
- Loading: the list being fetched.
- In progress: not applicable: a grant is applied at once.
- Recoverable error: a grant of zero, negative or non-whole refused with the reason (AC21); no password shown anywhere (AC13).
- Fatal error: not applicable: no failure ends the screen.
- Success: each account with email or phone, creation date, app language, balance, plan and status, book count; the book list shows each book's owner, title, type, tier, language and status, and opening one leads to
  B15 (F11.21); a grant raises the balance at once, never expires, noted to the user (AC13, AC20); nothing lowers a balance (AC27); a deleted account is gone (f01 AC30).
- Urdu / phone-only: Urdu mirrors it; a phone-only account shows its phone number where others show an email; search is by either (AC13).

## B15 Admin book
Carries: F11.11–F11.14. One book: versions, validator records, downloads, return credits, refund, trigger a fix.
- Empty: not applicable: a listed book has at least one version.
- Loading: the book and its record being fetched.
- In progress: a run that may itself pay back (an order, rewrite, check or fix) is shown, and refund or return is refused until it ends (f11 AC34).
- Recoverable error: refund refused: already refunded, an admin's own book, run still going (AC25, AC34); credits already returned (AC25); a fix needs what is wrong written (AC26).
- Fatal error: a fix of a book after every window that ends unfixed: shown as failed, nothing returned, the admin decides (AC26).
- Success: type, tier, language, pages, versions with what made each and their validator results, files downloadable, the book unchangeable (AC14); refunded as credits, money or, for an old payment, never-expiring credits, user told (AC23, AC24); a rewrite's credits returned and its window closed (AC22).
- Urdu / phone-only: Urdu mirrors it; titles in their own script; phone-only: the user's notice goes by SMS (f01 AC17).

## B16 Admin payments and credits
Carries: F11.15. Every payment, refund and credit movement.
- Empty: no payments yet: "none" (f11 States table).
- Loading: the list being fetched.
- In progress: a refund issued shows with the bank's time (f11 States table).
- Recoverable error: not applicable: read-only.
- Fatal error: not applicable: read-only.
- Success: every per-book payment, pack, plan payment, renewal (succeeded, failed, cancelled), refund, and each credit added, spent, returned or granted, with user, date, amount, currency or credit kind, status (AC15).
- Urdu / phone-only: Urdu mirrors it; amounts keep digits 0–9; phone-only: the user shown by phone number.

## B17 Admin costs
Carries: F11.16. A book's costs, one per item and total, beside what the user paid.
- Empty: a book with no costs yet shows none and a total of 0.
- Loading: costs being fetched.
- In progress: costs of a running attempt appear as they are incurred: the list author's choice, not the spec's (f11 AC16 lists costs of a book, with no live view).
- Recoverable error: not applicable: read-only.
- Fatal error: not applicable: read-only.
- Success: preview, every attempt, fix, rewrite and check listed and totalled next to the price paid (AC16); an edit shows no AI cost (f07 AC3); the admin's own books show their cost (AC19).
- Urdu / phone-only: Urdu mirrors it; phone-only: unchanged.

## B18 Admin overdue list
Carries: F11.17, F8.13. Orders and fixes 30 minutes or more old and not yet ended; and each version and format
whose remade file was still not ready 30 minutes after the request (f08 AC23).
- Empty: "nothing overdue" (f11 AC17, States table); no file waiting: that list says so.
- Loading: the list being fetched on open or reload.
- In progress: each entry with user, book, start, time elapsed, current attempt number (AC17); each file entry with
  user, book, version and format (f08 AC23).
- Recoverable error: not applicable: read-only.
- Fatal error: not applicable: read-only.
- Success: an entry leaves the list once it is delivered, fixed or refunded; a delivered order never appears (AC17); a failed admin-triggered fix after all windows is shown as failed (f10 AC30).
- Urdu / phone-only: Urdu mirrors it; phone-only: unchanged.

## B19 Admin findings list
Carries: F11.18. Books whose user confirmed "not sensitive" and where the AI judge found sensitive content.
- Empty: "no findings".
- Loading: the list being fetched.
- In progress: not applicable: findings are recorded once, no running work.
- Recoverable error: not applicable: read-only; the list offers no action on the book (AC18).
- Fatal error: not applicable: read-only.
- Success: each finding with book, version, what was found, the user's recorded confirmation (AC18).
- Urdu / phone-only: Urdu mirrors it; phone-only: unchanged.

## B20 Admin disclaimer wording
Carries: F11.19. 27 wordings (3 topics by 9 languages), the offered translations to approve or edit.
- Empty: not applicable: the app does not open to users until all 27 have an approved wording (f12 AC26a); a translation not yet approved shows as "waiting".
- Loading: the save and the translation offers being made.
- In progress: translations offered for the other eight, each awaiting approve or edit; books use the last approved wording meanwhile (f12 AC25, AC26).
- Recoverable error: an empty wording refused, the previous stays (f11 AC30).
- Fatal error: not applicable: a refused save changes nothing.
- Success: a saved wording applies to books ordered after it; existing books keep the wording of their order (AC29, AC31).
- Urdu / phone-only: Urdu wording is edited right to left and the Urdu page is mirrored (f12 AC17); the admin edits in any of the nine; phone-only: not applicable: admin only.
