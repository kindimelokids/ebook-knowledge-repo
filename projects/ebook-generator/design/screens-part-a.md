# Screens, Part A — account, order, progress, library, editor, languages (F1–F8, F12)

> Each screen below carries the actions listed against it in [screens-actions.md](screens-actions.md), and shows all six states.
> Source ids read `f07 AC12` = feature-07 acceptance criterion 12. Written by `p3-01-screen-inventory`.

## INDEX
1. [How to read a screen](#how-to-read-a-screen)
2. [A01 Public home](#a01-public-home) · [A02 Sign up](#a02-sign-up) · [A03 Sign in](#a03-sign-in) · [A04 Links and reset](#a04-links-and-password-reset) — before signing in
3. [A05 Account settings](#a05-account-settings) · [A06 Delete account](#a06-delete-account)
4. [A07 Order form](#a07-order-form) · [A08 Order summary](#a08-order-summary-and-price) · [A09 Free preview](#a09-free-preview) — ordering
5. [A10 Order progress](#a10-order-progress) · [A11 My Library](#a11-my-library) · [A12 Book page](#a12-book-page) · [A13 Link or access refused](#a13-link-or-access-refused)
6. [A14 Editor](#a14-editor) · [A15 Image swap](#a15-image-swap) · [A16 Rewrite with AI](#a16-rewrite-with-ai) · [A17 Check with AI](#a17-check-with-ai-and-its-report)
7. [A18 Notices](#a18-notices-in-app-email-and-sms)

## How to read a screen

Six states every screen names: **Empty**, **Loading**, **In progress**, **Recoverable error** (the user can act and go
on), **Fatal error** (no way on from this screen), **Success**. "Not applicable" always carries its reason. The last
line, **Urdu / phone-only**, says what changes on that screen in Urdu (mirrored, right to left; the general rule is in
[screens.md](screens.md) §Cross-cutting rules) and for an account with a phone number and no email (SMS where others get email, f01 AC17).

## A01 Public home
Carries: F1.01–F1.03, F12.01. For a visitor: public pages, prices link (B01), refused-topics list, sign-up and sign-in, language switcher.
- Empty: not applicable: the page always has fixed content; the refused-topics list is never empty (f02 AC10 names four topics).
- Loading: page and language switch re-render at once (f01 AC2); no data to wait for.
- In progress: not applicable: a visitor has no running work.
- Recoverable error: a visitor starts an order and is asked to sign up or sign in; nothing generated (f01 AC1, f02 AC2).
- Fatal error: not applicable: public pages need no account; an unreachable page is the host's, not a spec state.
- Success: page in the browser's language if one of the nine, else English; the switcher lists nine and the choice holds on every public page (f12 AC1, AC2).
- Urdu / phone-only: Urdu mirrors the page and the switcher; phone-only does not apply to a visitor.

## A02 Sign up
Carries: F1.04–F1.10, F1.12. Four methods (Google, email and password, phone and code, email link), language step, new-account landing.
- Empty: the method choice with the language already set from A01 or the browser (f12 AC3); password field empty.
- Loading: waiting for Google, the SMS code (10 minutes) or the emailed link (1 hour) (f01 AC8, AC13).
- In progress: email-and-password sign-up waiting for its verification link: no sign-in, no credits until opened (f01 AC6).
- Recoverable error: password under 8 characters refused (AC5); address already has an account: offer to sign in or reset (AC10); verification waiting but address got an account by another method: link void (AC31).
- Fatal error: not applicable: every failure has a way to try again or sign in (f01 States table).
- Success: account created in the chosen app language; free credits given once; lands on A11 empty with the balance, 0 if the admin set 0 (f01 AC3).
- Urdu / phone-only: Urdu mirrors the form and keeps the email, phone number and code left to right; the phone method creates a phone-only account (own account, never merged, f01 AC9).

## A03 Sign in
Carries: F1.13–F1.17, F1.30, F1.31. Methods, language picker, code and link entry steps, lockout, Google cancelled, sign-in before the verification link is opened.
- Empty: the four methods; no field filled; shown in the browser's language or English, with the picker of the nine, picking one re-shows the screen at once (f01 AC2).
- Loading: waiting for code, link or Google (f01 AC8, AC13).
- In progress: code entry step with its 10-minute life; email-link sent with its 1-hour life (f01 AC13).
- Recoverable error: wrong password with retry and reset (AC12); wrong, expired or used code or link with a new one offered (AC13); 5 wrong in a row: refused 15 minutes with the time left and a reset offered (AC15); Google cancelled: back here, signed out, every method offered (AC16); email and password before the verification link is opened: refused with a message to open the link (AC6).
- Fatal error: not applicable: no sign-in failure is final (f01 States table).
- Success: library and balance in the app language saved on the account (f01 AC11).
- Urdu / phone-only: Urdu mirrors it, codes and addresses stay left to right; a phone-only account uses code sign-in only, so password reset does not apply to it.

## A04 Links and password reset
Carries: F1.19–F1.21. The page behind a verification, sign-in or reset link, and the reset request.
- Empty: the reset request with the address field empty.
- Loading: the link being checked; the new password being saved.
- In progress: a reset link emailed, valid 1 hour and once (f01 AC14).
- Recoverable error: link expired or already used, with the reason and an offer to send a new one (AC7, AC13); new password under 8 characters.
- Fatal error: not applicable: an expired link always offers a new one.
- Success: verification link opened: account usable, credits given (AC6); new password set, old one refused, new one signs in (AC14).
- Urdu / phone-only: Urdu mirrors it; phone-only accounts have no email or password, so the screen is not reached by them, they get a new code on A03 instead.

## A05 Account settings
Carries: F1.22, F1.23, F12.03. App language, sign out, entry to deleting the account (the billing country is shown on B07).
- Empty: not applicable: every account has a language, a method and a balance (f01 AC3).
- Loading: the new language applying: every screen opened afterwards is in it (f12 AC4).
- In progress: not applicable: no action here takes time; deleting the account is A06.
- Recoverable error: not applicable: choosing one of nine cannot fail.
- Fatal error: not applicable: nothing here can fail beyond the page's own reachability.
- Success: the language changed; books, book languages and credits unchanged (f12 AC4).
- Urdu / phone-only: choosing Urdu mirrors the whole app at once; a phone-only account sees its number, not an email.

## A06 Delete account
Carries: F1.24–F1.28. Re-sign-in, the deletion screen, the waiting state, cancel deletion, the final message.
- Empty: not applicable: the screen always lists what is given up, the user's unspent credits, including what remains of this month's plan allowance (0 when none), and any active plan (f01 AC19).
- Loading: confirming; deletion running once nothing is running (f01 AC23).
- In progress: waiting for running work: read-only, running work watchable, files downloadable, "cancel deletion"; ordering, packs, plan, fixes, rewrites and checks refused with a pointer to cancelling (AC24, AC25).
- Recoverable error: last sign-in over 10 minutes ago: sign in again first (AC18); user leaves without confirming: nothing changes (AC20); an action refused while waiting (AC25).
- Fatal error: the deletion is final once done; nothing remains to download, a later sign-in finds no account (AC23, AC29).
- Success: account, books, files and credits deleted, signed out everywhere; the final message sent (AC23, AC28).
- Urdu / phone-only: Urdu mirrors the lists and keeps amounts left to right; a phone-only account gets the final message by SMS, and the announced-debit and pending-payment refund wording is shown in advance (AC22, AC22a, AC28).

## A07 Order form
Carries: F2.01–F2.10, F2.12, F2.27, F12.02. Topic, type, language, tier, pages, reader level, extras, image style, uploads, sensitive tick; topic check.
- Empty: no topic; type, language, tier, pages to choose; extras off; the type's default style chosen; no uploads (f02 AC1; f06 AC1).
- Loading: topic check and an upload being checked, before any price, preview or charge (f02 AC9, AC10).
- In progress: a partly filled form; picture-book type hides the checklist and drops it if chosen (f02 AC7); uploads counted against the tier's image number (f06 AC9).
- Recoverable error: a missing field named (f02 AC3); pages outside "24 to the tier's maximum", range shown (AC5); topic refused with reason and link to A01's list (AC10); upload unreadable, wrong type, over 20 MB, or refused content (f06 AC12, AC13); more uploads than the tier allows (f06 AC9).
- Fatal error: not applicable: every refusal keeps the rest of the form (f06 AC12).
- Success: a complete, in-range, checked order goes on to A08 (f02 AC4).
- Urdu / phone-only: Urdu mirrors the form; the topic and upload words are shown as typed; the book language is a separate choice and may differ (f12 AC11); phone-only: unchanged.

## A08 Order summary and price
Carries: F2.13–F2.17, F2.21–F2.25, F11.20. Price in credits and per book, sensitive confirm, preview request, spend credits, choose per-book, too few credits.
- Empty: not applicable: reached only with a complete order; leaving and returning shows the current price again (f02 AC17).
- Loading: the price being shown; a payment handed to B05; credits being spent.
- In progress: a seen price held while the order is open and unchanged (f02 AC16); a preview request counted from the ask (AC18).
- Recoverable error: sensitive topic unticked: pay not offered until ticked or confirmed not (AC11); too few credits: offered a pack, the plan (if none active) or the per-book price (AC27); payment failed: nothing charged, fields kept (AC28); upload may print blurred: replace or go on (f06 AC14); changing a previewed order: told the preview is lost (f02 AC24).
- Fatal error: not applicable: no failure here ends the order; every one returns to the form.
- Success: credits spent or payment confirmed, order accepted, taken to A10 (f02 AC25, AC26).
- Urdu / phone-only: Urdu mirrors it; prices, credits and dates keep digits 0–9 (f12 AC9); currency by billing country, not language (f12 AC10); admin variant: no credits or payment asked, no preview limit (f11 AC19).

## A09 Free preview
Carries: F2.18–F2.20. The contents page and chapter 1 with its extras and images, previews left.
- Empty: not applicable: the screen opens only when a preview was asked for; no previews left is its error.
- Loading: the preview being made; "taking longer" after 5 minutes (f02 AC20).
- In progress: not applicable: a preview is shown whole or not at all (f04 AC6).
- Recoverable error: it failed or took 30 minutes: told, not counted, ask again or order without (f02 AC21); 3 used this month: told previews reset on the 1st, may still order (AC19).
- Fatal error: not applicable: a failed preview never blocks ordering.
- Success: the contents page and chapter 1 in the book's language, previews left shown, and the way on to A08 (f02 AC18).
- Urdu / phone-only: an Urdu book shows mirrored pages, opening from the right, whatever the app language (f12 AC17); the app language mirrors the surrounding screen only.

## A10 Order progress
Carries: F2.29 (while made, and after a failed order ended), F3.01, F3.02, F3.04–F3.09. The accepted order's record, stages, counts, attempt number, delay, final failure.
- Empty: not applicable: reached only from an accepted order (f03 States table).
- Loading: all stages "to come" at the start (f03 AC1).
- In progress: the order's record while the book is made: topic, type, language, tier, pages, extras, reader level, the sensitive tick or confirmation, whether previewed and kept, price paid in credits or money (f02 AC29), with the stages, done, in progress or to come: contents, chapters "k of n", images "k of m" (none if m = 0), checking, making files, ready; updates within 10 seconds without reload; "attempt k of 4" after a failure; no cancel or change control (AC1, AC2, AC4, AC11); after a preview the first two show done (AC5).
- Recoverable error: not applicable as an error: another attempt starts by itself; at 30 minutes "delayed, will arrive or be refunded within 24 hours" (AC12).
- Fatal error: ended: "could not be made", credits returned, or full refund issued with the bank's time, beside the same order record as in In progress (f02 AC29; f03 AC16); no further stage or attempt shown, and no book in My Library (f03 AC14–AC17).
- Success: every stage done and "ready", the validator pass shown, a link to the book (AC6, AC7).
- Urdu / phone-only: Urdu mirrors the stage list, counts keep digits 0–9; phone-only: the ready, delayed and refund notices arrive by SMS besides here (f01 AC17).

## A11 My Library
Carries: F1.11, F1.18, F2.28, F3.03, F8.01–F8.04, F8.11, F12.05. Books with versions, being-made and refunded entries, previews, balance, terms.
- Empty: no books, previews or orders, a way to start a book, the balance (f08 States table; f01 AC3).
- Loading: the library being fetched; no book or file offered yet (f08 States table).
- In progress: an order being made, with a link to A10 and no file (f08 AC3); a file being made again (AC22).
- Recoverable error: not applicable: the list itself has no user-fixable failure; a signed-out visitor is sent to sign in (f08 AC12).
- Fatal error: not applicable on the list; another user's books are never listed (f08 AC11).
- Success: every book with every version, when and by what made (order, edit, rewrite, fix); refunded orders marked, refunded books still downloadable; a preview with its screen PDF only (f08 AC1, AC4–AC6).
- Urdu / phone-only: each title shows in its own script and direction in any app language (f12 AC7); Urdu mirrors the list; phone-only: unchanged.

## A12 Book page
Carries: F2.29a, F4.01, F7.01, F8.05–F8.10, F12.04, F12.07. Versions, validator result, downloads, printer choice, delete whole book, file remade.
- Empty: not applicable: a book has at least one version (f08 AC1).
- Loading: a download link being made; a file made again from stored content (f08 AC22).
- In progress: fix, rewrite or check running on the book: delete refused until it ends (AC26); a missing file "being made again", ready within 5 minutes with an in-app notice (AC22).
- Recoverable error: wrap cover with no printer chosen: asked to choose KDP or IngramSpark (AC20); delete refused while an order is made or an action runs (AC26, AC27).
- Fatal error: a file still not made 30 minutes after the request: "not available yet", and the admin view lists it (B18); a later request tries again (f08 States table, AC23); the book itself stays downloadable (AC6).
- Success: the order's record, kept for a delivered or a refunded book: topic, type, language, tier, pages, extras, reader level, the sensitive tick or confirmation, whether previewed and kept, price paid in credits or money (f02 AC29; a refunded book is still reached here, f08 AC6); the file of the chosen version and format downloads, even with no credits or a paused plan (AC7, AC8); the validator pass and any added disclaimer page explained (f04 AC24, AC28); delete confirmed: "cannot be undone, nothing returned, any 7-day fix ends" (AC24); no per-version delete (AC25).
- Urdu / phone-only: an Urdu book's files open mirrored; the screen follows the app language; phone-only: the "ready again" notice is in-app only (f08 AC22).

## A13 Link or access refused
Carries: F7.27, F8.12. Expired download link, another user's book, a visitor asking for a file.
- Empty: not applicable: reached only through a refused request.
- Loading: not applicable: the page is a static answer.
- In progress: not applicable: nothing runs here.
- Recoverable error: expired link (over 15 minutes): "download again from My Library" (f08 AC10); a visitor: asked to sign in (AC12).
- Fatal error: another user's book: refused, nothing of it shown (f08 AC11; f07 AC6); an account deleted: nothing to download (f08 AC28).
- Success: not applicable: it is only an answer; a good link downloads and shows no page.
- Urdu / phone-only: Urdu mirrors it; phone-only: unchanged.

## A14 Editor
Carries: F5.01, F7.02–F7.12. Text parts, covers fields, page count, warnings, saving, unsaved edits.
- Empty: parts the book does not have are not offered (no checklist in a picture book, no unordered extras) (f07 AC7).
- Loading: the version's content opening, then its page count (f07 AC1).
- In progress: unsaved edits, offered back after leaving and kept until saved or discarded (AC5); the live page count against N to N+2 (AC11); a rewrite running while the user edits (AC19).
- Recoverable error: outside N to N+2 pages: cannot save, count and range shown, edits kept (AC12); other failed checks listed as warnings, fix or save anyway (AC13); a character the language cannot show: named with its place, no save (f12 AC23); an English sentence in an Indian-language book: saves with a warning (f12 AC24); overflow in a fixed place: warning naming it (f05 AC30); cover field at its limit takes no more (f07 AC9).
- Fatal error: another user's book refused (f07 AC6, shown by A13).
- Success: a new version with its four files in My Library, earlier versions unchanged, no credits taken, free-check result only (AC2, AC3, AC14).
- Urdu / phone-only: Urdu mirrors the editor and an Urdu book's text edits right to left, with numbers and English left to right (f12 AC8, AC17); no layout, cover or disclaimer controls in any language (f07 AC8); phone-only: unchanged.

## A15 Image swap
Carries: F6.01–F6.04, F7.13–F7.18. Swap, new AI image, move an upload, retired-model notice, cost.
- Empty: not applicable: opened from a chosen image.
- Loading: an upload being read; a paid swap being made, "taking longer" after 5 minutes (f06 AC32).
- In progress: keep-original swap joins unsaved edits (f07 AC23); a paid swap running, saved by itself as its own version (AC24, AC25).
- Recoverable error: unreadable or refused upload, refused description: reason, nothing charged (f07 AC26, AC27); an upload without the tick that the user owns or may use it is not accepted (f06 AC30, AC10); too few credits: pack or plan (f06 AC34); blurred upload warning (f06 AC14).
- Fatal error: a paid swap that failed after 3 more attempts or 30 minutes: credits back, version unchanged (f06 AC33).
- Success: image in place, layout unchanged; keep-original free; others show the cost first and take it on confirming (f06 AC27–AC29); for a book whose image model is retired, the notice appears on this panel before the swap is confirmed: it remakes every AI image and restyled upload, for the swap's price alone, and the user can cancel at no cost (f06 AC36; f07 AC25a); once a retired-model swap is confirmed, the saved version has every AI image and restyled upload remade with the tier's current model (f07 AC25a; f06 AC36); moved upload trades places, no cost (AC35).
- Urdu / phone-only: Urdu mirrors the panel; captions are in the book's language, nothing lettered in the picture (f06 AC6); phone-only: unchanged.

## A16 Rewrite with AI
Carries: F7.19–F7.23, F12.06. One chapter or its tips, worksheet or QnA, instructions, cost, running, result.
- Empty: the part chosen, instructions empty and the cost shown (f07 AC16, AC33); on the admin's own account no credits are taken (f11 AC19).
- Loading: the rewrite started after confirming; the cost taken on confirming (AC33).
- In progress: running; "taking longer" after 5 minutes; the user may keep editing; each attempt up to 3 more (AC19, AC35, AC36).
- Recoverable error: too few credits: nothing started, pack or plan offered (AC34); a part saved past a warning is not judged, shown as a warning (AC38).
- Fatal error: failed after 3 more attempts or at 30 minutes: credits returned at once, version unchanged, notice (AC36, AC37).
- Success: a new version that passed the validator, its MCQs and checklist remade, balance lower by the cost only; sensitive content explained (AC17, AC18, AC20, AC22).
- Urdu / phone-only: instructions may be typed in any language and the result is in the book's language (f12 AC13); Urdu mirrors the panel; phone-only: the result notice by SMS (AC37, f01 AC17).

## A17 Check with AI and its report
Carries: F7.24–F7.26, F7.29. Cost, confirm, running, the findings report, reopening it.
- Empty: the version chosen and the cost shown (f07 AC33); on the admin's own account no credits are taken (f11 AC19).
- Loading: running after confirming; "taking longer" after 5 minutes (AC35).
- In progress: running, up to 3 more attempts (AC36).
- Recoverable error: too few credits: pack or plan (AC34).
- Fatal error: failed after 3 more attempts or at 30 minutes: credits back, nothing changed (AC36).
- Success: a report naming the part each finding concerns, kept with the version and reopenable; nothing changed, no disclaimer added (AC29–AC31); a report listing problems is a finished check, not a failure: credits kept (AC32).
- Urdu / phone-only: report and findings follow the app language, the book's own text as typed; phone-only: result notice by SMS.

## A18 Notices (in-app, email and SMS)
Carries: F1.29, F2.11, F3.10–F3.13, F7.28, F9.11, F9.15, F9.18, F10.09, F10.10. The notice list, banners and toasts, and the message catalogue below. A phone-only account gets each by SMS in place of email.
- Empty: no notices yet; a clear list.
- Loading: the list being fetched.
- In progress: a banner while something runs or is late (delayed order, running fix).
- Recoverable error: a notice that asks for action: payment failed, plan paused "pay now" (f09 AC23), too few credits with a pack or the plan offered (f02 AC27; f07 AC34; f06 AC34).
- Fatal error: a notice of a failure that ends something: book could not be made, fix failed, with what was returned (f03 AC14, AC15).
- Success: ready, fixed, receipt, credits returned, deletion done.
- Urdu / phone-only: every subject and body in the app language whatever the book's, titles in their own script (f12 AC6); Urdu mirrors; phone-only gets SMS for what others get by email (f01 AC17).

Catalogue (each also an email, or an SMS): book ready, with notes of a changed chapter 1, added disclaimer, uploads moved or unrestyled (f03 AC8, AC10; f04 AC24; f06 AC16, AC17, AC22);
delayed (f03 AC12; f10 AC19); order or fix refunded, credits returned, with the bank's time (f03 AC14, AC15; f10 AC20); preview ready; receipt (f09 AC6);
renewal notice 24 hours before, with how to cancel (f09 AC14); plan paused (AC23); extra payment refunded or took nothing (AC20, AC22); plan cancelled-payment refund (AC29);
rewrite, check or paid image swap done or credits returned (f07 AC37); a fix notice saying every AI image and restyled upload was remade because the image model is retired (f10 AC13a; f06 AC36 says a fix tells the user in its notice; the notice before a swap is confirmed is on A15, and no notice after a swap is listed); grant, return, refund, fix by the admin (f11 AC20–AC26); verification, sign-in, reset links and codes (f01); deletion done (f01 AC28).
