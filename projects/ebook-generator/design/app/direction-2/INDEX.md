# Direction 2 "Friendly workshop": all screens, Part A and Part B

## INDEX
1. [Status](#status): the direction is complete
2. [The idea](#the-idea): two sentences
3. [Files](#files): every file here, with its line count and state coverage
4. [Action checklist](#action-checklist): all 184 actions ticked, each with its screen and state section
5. [How to read the mockups](#how-to-read-the-mockups)
6. [Choices the spec does not settle](#choices-the-spec-does-not-settle)

Cards: `p3-03-direction-2-user-screens` (Part A), `p3-06-direction-2-money-admin-screens` (Part B). Screens from [../../screens-part-a.md](../../screens-part-a.md) and [../../screens-part-b.md](../../screens-part-b.md); actions from [../../screens-actions.md](../../screens-actions.md).

## Status

**This direction is complete.** All 38 screens (A01 to A18, B01 to B20) are drawn, and every one of the 184 user actions in `screens-actions.md` has a path on a screen, ticked below. Across the 38 screens, 161 states are drawn and 67 are marked "not applicable" with the spec's reason (228 in all, which is 38 times 6). The tokens in [tokens.md](tokens.md) are the only values used; no external font, script, image or CDN appears in any file.

## The idea

Friendly workshop is warm and guided: a cream page, two bright colours (tangerine and teal), big rounded cards and simple drawn icons, with every task run as a short wizard under a visible progress rail of numbered dots. On a small screen the top links become a bottom navigation bar, and the admin view keeps the same look with a teal strip of parts under the title.

## Files

States drawn and not applicable count the six named states; "Sections" counts every section on the page (extra sections are wizard pages, phone views, Urdu and Hindi views).

| Path | Lines | Screen | Drawn | N/A | Sections |
|---|---|---|---|---|---|
| [INDEX.md](INDEX.md) | 279 | this index | n/a | n/a | n/a |
| [known-issues-direction-2.md](known-issues-direction-2.md) | 19 | Medium and Low review findings on this direction, kept instead of cards | n/a | n/a | n/a |
| [tokens.md](tokens.md) | 126 | the named values | n/a | n/a | n/a |
| [sample-sheet.md](sample-sheet.md) | 263 | every sample figure, the ledger, the starting balances, and where each appears | n/a | n/a | n/a |
| [checks/check2.py](checks/check2.py) | 46 | check: 184 actions, six states, tokens only, nothing external | n/a | n/a | n/a |
| [checks/check_sample.py](checks/check_sample.py) | 341 | check: sample figures, the ledger replay, the credits in every frame (own account, dated, alternatives labelled), order status, My Library items, links, spec ids | n/a | n/a | n/a |
| [checks/mutate.py](checks/mutate.py) | 71 | check of the checks: breaks one thing at a time in a temporary copy | n/a | n/a | n/a |
| [a01-public-home.html](a01-public-home.html) | 132 | A01 Public home, refused-topics list | 3 | 3 | 7 |
| [a02-sign-up.html](a02-sign-up.html) | 169 | A02 Sign up | 5 | 1 | 10 |
| [a03-sign-in.html](a03-sign-in.html) | 154 | A03 Sign in | 5 | 1 | 8 |
| [a04-links-and-password-reset.html](a04-links-and-password-reset.html) | 151 | A04 Links and password reset | 5 | 1 | 8 |
| [a05-account-settings.html](a05-account-settings.html) | 131 | A05 Account settings | 2 | 4 | 9 |
| [a06-delete-account.html](a06-delete-account.html) | 159 | A06 Delete account | 5 | 1 | 8 |
| [a07-order-form.html](a07-order-form.html) | 175 | A07 Order form | 5 | 1 | 13 |
| [a08-order-summary-and-price.html](a08-order-summary-and-price.html) | 158 | A08 Order summary and price | 4 | 2 | 9 |
| [a09-free-preview.html](a09-free-preview.html) | 160 | A09 Free preview | 3 | 3 | 8 |
| [a10-order-progress.html](a10-order-progress.html) | 161 | A10 Order progress | 5 | 1 | 13 |
| [a11-my-library.html](a11-my-library.html) | 147 | A11 My Library | 4 | 2 | 8 |
| [a12-book-page.html](a12-book-page.html) | 157 | A12 Book page: versions, downloads | 5 | 1 | 10 |
| [a13-link-or-access-refused.html](a13-link-or-access-refused.html) | 128 | A13 Link or access refused | 2 | 4 | 7 |
| [a14-editor.html](a14-editor.html) | 165 | A14 Editor | 6 | 0 | 9 |
| [a15-image-swap.html](a15-image-swap.html) | 164 | A15 Image swap | 5 | 1 | 10 |
| [a16-rewrite-with-ai.html](a16-rewrite-with-ai.html) | 160 | A16 Rewrite with AI | 6 | 0 | 9 |
| [a17-check-with-ai.html](a17-check-with-ai.html) | 155 | A17 Check with AI and its report | 6 | 0 | 7 |
| [a18-notices.html](a18-notices.html) | 142 | A18 Notices (in-app, email, SMS) | 6 | 0 | 9 |
| [b01-prices.html](b01-prices.html) | 138 | B01 Prices | 2 | 4 | 8 |
| [b02-billing-country.html](b02-billing-country.html) | 139 | B02 Billing country | 3 | 3 | 7 |
| [b03-credit-packs.html](b03-credit-packs.html) | 143 | B03 Credit packs | 5 | 1 | 8 |
| [b04-monthly-plan.html](b04-monthly-plan.html) | 146 | B04 Monthly plan | 5 | 1 | 9 |
| [b05-pay.html](b05-pay.html) | 162 | B05 Pay | 5 | 1 | 8 |
| [b06-receipt.html](b06-receipt.html) | 130 | B06 Receipt | 2 | 4 | 8 |
| [b07-billing-and-balance.html](b07-billing-and-balance.html) | 143 | B07 Billing and balance | 4 | 2 | 9 |
| [b08-request-a-fix.html](b08-request-a-fix.html) | 165 | B08 Request a fix | 5 | 1 | 8 |
| [b09-fix-progress-and-result.html](b09-fix-progress-and-result.html) | 156 | B09 Fix progress and result | 4 | 2 | 11 |
| [b10-admin-gate.html](b10-admin-gate.html) | 138 | B10 Admin gate | 4 | 2 | 7 |
| [b11-admin-home.html](b11-admin-home.html) | 136 | B11 Admin home | 4 | 2 | 7 |
| [b12-admin-prices-packs-and-plan.html](b12-admin-prices-packs-and-plan.html) | 153 | B12 Admin prices, packs and plan | 4 | 2 | 10 |
| [b13-admin-settings.html](b13-admin-settings.html) | 142 | B13 Admin settings: free credits, image styles | 4 | 2 | 7 |
| [b14-admin-users-and-books.html](b14-admin-users-and-books.html) | 149 | B14 Admin users and books | 4 | 2 | 8 |
| [b15-admin-book.html](b15-admin-book.html) | 159 | B15 Admin book | 5 | 1 | 12 |
| [b16-admin-payments-and-credits.html](b16-admin-payments-and-credits.html) | 134 | B16 Admin payments and credits | 4 | 2 | 7 |
| [b17-admin-costs.html](b17-admin-costs.html) | 140 | B17 Admin costs | 4 | 2 | 8 |
| [b18-admin-overdue-list.html](b18-admin-overdue-list.html) | 134 | B18 Admin overdue list | 4 | 2 | 7 |
| [b19-admin-findings-list.html](b19-admin-findings-list.html) | 127 | B19 Admin findings list | 3 | 3 | 7 |
| [b20-admin-disclaimer-wording.html](b20-admin-disclaimer-wording.html) | 155 | B20 Admin disclaimer wording | 4 | 2 | 8 |

One sub-folder, `checks/`, holds the scripts. Run them with `python3 checks/check2.py`, `python3 checks/check_sample.py` and `python3 checks/mutate.py` (Python 3 only; paths come from the script's own location). HTML files have no line limit.

## Action checklist

Four absences (F3.04, F7.11, F8.10, F12.07) and one more (F9.04) are controls the spec says must not exist; the screen shows none. Each row links to the state section where the action is drawn. Every state section of Part B (B01 to B20), drawn or not applicable, carries an "Actions shown here" line naming the action ids drawn in it (or "none"); Part A pages (A01 to A18) do not carry that line, and their action ids are listed at the foot of each page.

| Done | Id | Action | Screen and state |
|---|---|---|---|
| [x] | F1.01 | View the public pages, the refused-topics list | [A01 success](a01-public-home.html#s-success) |
| [x] | F1.02 | Be asked to sign up or in when trying to order | [A01 recov](a01-public-home.html#s-recov) |
| [x] | F1.03 | Switch language on public pages (nine offered) | [A01 loading](a01-public-home.html#s-loading) |
| [x] | F1.04 | Sign up with Google | [A02 empty](a02-sign-up.html#s-empty) |
| [x] | F1.05 | Sign up with email and a password of 8 or more | [A02 empty](a02-sign-up.html#s-empty) |
| [x] | F1.06 | Sign up with a phone number and SMS code (request the code) | [A02 code](a02-sign-up.html#s-code) |
| [x] | F1.07 | Sign up with an email link | [A02 code](a02-sign-up.html#s-code) |
| [x] | F1.08 | Pick the app language at sign-up (preselected) | [A02 lang](a02-sign-up.html#s-lang) |
| [x] | F1.09 | Told the address has an account: sign in or reset | [A02 recov](a02-sign-up.html#s-recov) |
| [x] | F1.10 | See a sign-up waiting for its verification link, ask a new one | [A02 progress](a02-sign-up.html#s-progress) |
| [x] | F1.11 | See free credits and balance on first landing | [A11 empty](a11-my-library.html#s-empty) |
| [x] | F1.12 | Sign up afresh after a deletion | [A02 again](a02-sign-up.html#s-again) |
| [x] | F1.13 | Sign in by any of the four methods | [A03 empty](a03-sign-in.html#s-empty) |
| [x] | F1.14 | Enter a code or open a sign-in link; get a new one if refused | [A03 recov](a03-sign-in.html#s-recov) |
| [x] | F1.15 | Wrong password: try again or reset | [A03 recov](a03-sign-in.html#s-recov) |
| [x] | F1.16 | See the 15-minute pause and the time left | [A03 recov](a03-sign-in.html#s-recov) |
| [x] | F1.17 | Return signed out after a cancelled Google sign-in | [A03 recov](a03-sign-in.html#s-recov) |
| [x] | F1.18 | See library and balance in the saved app language | [A11 success](a11-my-library.html#s-success) |
| [x] | F1.19 | Ask for a password reset link | [A04 empty](a04-links-and-password-reset.html#s-empty) |
| [x] | F1.20 | Set a new password of 8 or more | [A04 newpw](a04-links-and-password-reset.html#s-newpw) |
| [x] | F1.21 | Open a verification link; refused if old or used | [A04 recov](a04-links-and-password-reset.html#s-recov) |
| [x] | F1.22 | Change the app language when signed in | [A05 success](a05-account-settings.html#s-success) |
| [x] | F1.23 | Sign out (implied: f01 AC23 "signed out everywhere"; f07 AC5) | [A05 success](a05-account-settings.html#s-success) |
| [x] | F1.24 | Ask to delete the account; sign in again if over 10 minutes | [A06 recov](a06-delete-account.html#s-recov) |
| [x] | F1.25 | Read what is given up and kept (credits, plan, running work, announced debit, pending payment) | [A06 review](a06-delete-account.html#s-review) |
| [x] | F1.26 | Confirm the deletion | [A06 review](a06-delete-account.html#s-review) |
| [x] | F1.27 | Leave the deletion screen without confirming | [A06 review](a06-delete-account.html#s-review) |
| [x] | F1.28 | While waiting: watch work, download, cancel the deletion | [A06 progress](a06-delete-account.html#s-progress) |
| [x] | F1.29 | Receive the final message | [A18 catalogue](a18-notices.html#s-catalogue) |
| [x] | F1.30 | Sign in by email and password before the verification link is opened: refused with a message to open it | [A03 recov](a03-sign-in.html#s-recov) |
| [x] | F1.31 | Pick one of the nine languages on the sign-in screen; it re-shows at once | [A03 lang](a03-sign-in.html#s-lang) |
| [x] | F2.01 | Start a new book (signed in) | [A07 empty](a07-order-form.html#s-empty) |
| [x] | F2.02 | Enter topic, type, book language, tier, pages | [A07 shape](a07-order-form.html#s-shape) |
| [x] | F2.03 | See a page count outside 24 to the tier's maximum refused | [A07 recov](a07-order-form.html#s-recov) |
| [x] | F2.04 | Choose a reader level, or take the type's default | [A07 shape](a07-order-form.html#s-shape) |
| [x] | F2.05 | Choose MCQs, QnA, checklist, tips, worksheets | [A07 extras](a07-order-form.html#s-extras) |
| [x] | F2.06 | No checklist offered for a picture book; dropped on switching | [A07 progress](a07-order-form.html#s-progress) |
| [x] | F2.07 | Tick "medical, legal or financial" | [A07 empty](a07-order-form.html#s-empty) |
| [x] | F2.08 | Pick one preset image style, each with a sample | [A07 pictures](a07-order-form.html#s-pictures) |
| [x] | F2.09 | Add an upload with rights tick, "keep original", chapter or cover, or words on where | [A07 pictures](a07-order-form.html#s-pictures) |
| [x] | F2.10 | Told of a refused, unreadable, oversize or surplus upload | [A07 recov](a07-order-form.html#s-recov) |
| [x] | F2.11 | Told where uploads went or that one is unrestyled | [A18 catalogue](a18-notices.html#s-catalogue) |
| [x] | F2.12 | Told a topic is refused, with the reason and the list | [A07 recov](a07-order-form.html#s-recov) |
| [x] | F2.13 | Tick, or confirm "not sensitive", before paying | [A08 summary](a08-order-summary-and-price.html#s-summary) |
| [x] | F2.14 | See the price in credits and per book, in rupees or dollars | [A08 summary](a08-order-summary-and-price.html#s-summary) |
| [x] | F2.15 | Told an upload may print blurred; replace or go on | [A08 recov](a08-order-summary-and-price.html#s-recov) |
| [x] | F2.16 | Review the order and its book language before paying | [A08 summary](a08-order-summary-and-price.html#s-summary) |
| [x] | F2.17 | Ask for a free preview; see previews left | [A08 summary](a08-order-summary-and-price.html#s-summary) |
| [x] | F2.18 | View the preview: contents page and chapter 1 | [A09 success](a09-free-preview.html#s-success) |
| [x] | F2.19 | Wait, told "taking longer" after 5 minutes | [A09 loading](a09-free-preview.html#s-loading) |
| [x] | F2.20 | Told a preview failed, or none are left this month | [A09 recov](a09-free-preview.html#s-recov) |
| [x] | F2.21 | Told that changing a previewed order loses the preview | [A08 recov](a08-order-summary-and-price.html#s-recov) |
| [x] | F2.22 | Spend credits on the order | [A08 summary](a08-order-summary-and-price.html#s-summary) |
| [x] | F2.23 | Choose the per-book price (goes to the pay screen) | [A08 summary](a08-order-summary-and-price.html#s-summary) |
| [x] | F2.24 | Too few credits: offered a pack, the plan or the per-book price | [A08 recov](a08-order-summary-and-price.html#s-recov) |
| [x] | F2.25 | Payment failed: back to the order, fields kept | [A08 recov](a08-order-summary-and-price.html#s-recov) |
| [x] | F2.27 | Attach an upload to a chapter or the cover from the preview's contents | [A07 attach](a07-order-form.html#s-attach) |
| [x] | F2.28 | Order a listed free preview | [A11 success](a11-my-library.html#s-success) |
| [x] | F2.29 | While the book is being made, or after the order ended unmade and was returned (f03 AC14, AC15), see the accepted order's record: topic, type, language, tier, pages, extras, level, sensitive tick, preview kept, price paid; beside what was returned (f03 AC16) | [A10 progress](a10-order-progress.html#s-progress) |
| [x] | F2.29a | After delivery or a refund, see the same record on the book (every order has it: A10 while made or ended unmade, A12 after delivery or a refund of a delivered book) | [A12 success](a12-book-page.html#s-success) |
| [x] | F3.01 | Open the progress page: stages, counts | [A10 progress](a10-order-progress.html#s-progress) |
| [x] | F3.02 | See stages change within 10 seconds without reloading | [A10 progress](a10-order-progress.html#s-progress) |
| [x] | F3.03 | Leave, return, find the book "being made" with a link | [A11 progress](a11-my-library.html#s-progress) |
| [x] | F3.04 | No cancel, pause or change control; never asked anything (absence) | [A10 progress](a10-order-progress.html#s-progress) |
| [x] | F3.05 | After a preview, contents and chapter 1 show done | [A10 preview](a10-order-progress.html#s-preview) |
| [x] | F3.06 | See "attempt k of 4" after a failure | [A10 attempt](a10-order-progress.html#s-attempt) |
| [x] | F3.07 | See the "delayed" notice at 30 minutes | [A10 recov](a10-order-progress.html#s-recov) |
| [x] | F3.08 | See the failure: credits returned, or refund with bank time | [A10 fatal](a10-order-progress.html#s-fatal) |
| [x] | F3.09 | See the book ready, with its validator pass | [A10 success](a10-order-progress.html#s-success) |
| [x] | F3.10 | Receive the book-ready notice | [A18 success](a18-notices.html#s-success) |
| [x] | F3.11 | Told chapter 1 differs from the preview, and why | [A18 success](a18-notices.html#s-success) |
| [x] | F3.12 | Told a disclaimer page was added, and why | [A18 success](a18-notices.html#s-success) |
| [x] | F3.13 | Receive delayed, refunded, credits-returned notices | [A18 progress](a18-notices.html#s-progress) |
| [x] | F4.01 | See on a version that it passed the validator | [A12 success](a12-book-page.html#s-success) |
| [x] | F5.01 | Told an overflow in a fixed place, saved past it | [A14 recov](a14-editor.html#s-recov) |
| [x] | F6.01 | Move a placed upload to another image place | [A15 success](a15-image-swap.html#s-success) |
| [x] | F6.02 | Told before a swap that a retired model remakes every image | [A15 restyle](a15-image-swap.html#s-restyle) |
| [x] | F6.03 | Told a swap upload may print blurred | [A15 own](a15-image-swap.html#s-own) |
| [x] | F6.04 | Tick that the user owns or may use a swap upload; refused without it | [A15 recov](a15-image-swap.html#s-recov) |
| [x] | F7.01 | Choose a version to edit, to rewrite, to check, to fix | [A12 success](a12-book-page.html#s-success) |
| [x] | F7.02 | Open a version; see page count and N to N+2 | [A14 main](a14-editor.html#s-main) |
| [x] | F7.03 | Edit title, subtitle, author, with the length limit shown | [A14 main](a14-editor.html#s-main) |
| [x] | F7.04 | Edit chapter text, tips, worksheet, QnA, MCQs, checklist, back-cover description | [A14 main](a14-editor.html#s-main) |
| [x] | F7.05 | Save: a new version, no credits, no AI | [A14 success](a14-editor.html#s-success) |
| [x] | F7.06 | Be offered unsaved edits back; keep or discard | [A14 progress](a14-editor.html#s-progress) |
| [x] | F7.07 | Told a count outside N to N+2 cannot be saved | [A14 recov](a14-editor.html#s-recov) |
| [x] | F7.08 | See warnings; fix or save anyway | [A14 recov](a14-editor.html#s-recov) |
| [x] | F7.09 | Told which unshowable characters and where | [A14 recov](a14-editor.html#s-recov) |
| [x] | F7.10 | Warned of an English sentence in an Indian-language book | [A14 recov](a14-editor.html#s-recov) |
| [x] | F7.11 | See no layout, cover, section or disclaimer controls (absence) | [A14 main](a14-editor.html#s-main) |
| [x] | F7.12 | See the free-check result of the saved version | [A14 success](a14-editor.html#s-success) |
| [x] | F7.13 | Swap an image for an upload marked "keep original" | [A15 own](a15-image-swap.html#s-own) |
| [x] | F7.14 | Swap for a restyled upload: see the cost, confirm | [A15 restyle](a15-image-swap.html#s-restyle) |
| [x] | F7.15 | Make a new AI image from a description: cost, confirm | [A15 newai](a15-image-swap.html#s-newai) |
| [x] | F7.16 | Told an upload or description is refused | [A15 recov](a15-image-swap.html#s-recov) |
| [x] | F7.17 | Too few credits for a swap: offered a pack or the plan | [A15 recov](a15-image-swap.html#s-recov) |
| [x] | F7.18 | Told a swap is taking longer; failed: credits back | [A15 fatal](a15-image-swap.html#s-fatal) |
| [x] | F7.19 | Rewrite with AI: pick a part, write instructions, see cost, confirm | [A16 empty](a16-rewrite-with-ai.html#s-empty) |
| [x] | F7.20 | Wait and keep editing; told "taking longer" | [A16 progress](a16-rewrite-with-ai.html#s-progress) |
| [x] | F7.21 | See the rewrite's result, or credits returned | [A16 success](a16-rewrite-with-ai.html#s-success) |
| [x] | F7.22 | Too few credits: offered a pack or the plan | [A16 recov](a16-rewrite-with-ai.html#s-recov) |
| [x] | F7.23 | Told sensitive content was found and a disclaimer added | [A16 success](a16-rewrite-with-ai.html#s-success) |
| [x] | F7.24 | Check with AI: see cost, confirm | [A17 empty](a17-check-with-ai.html#s-empty) |
| [x] | F7.25 | Read the report; reopen it later | [A17 success](a17-check-with-ai.html#s-success) |
| [x] | F7.26 | See a check that found problems is not a failure; a failed one returns credits | [A17 fatal](a17-check-with-ai.html#s-fatal) |
| [x] | F7.27 | Refused another user's book | [A13 fatal](a13-link-or-access-refused.html#s-fatal) |
| [x] | F7.28 | Receive the done or credits-returned notice of a rewrite, check or paid swap | [A18 catalogue](a18-notices.html#s-catalogue) |
| [x] | F7.29 | Told a check is taking longer | [A17 loading](a17-check-with-ai.html#s-loading) |
| [x] | F8.01 | Open My Library: books, versions, what made each | [A11 success](a11-my-library.html#s-success) |
| [x] | F8.02 | See an order being made, with a link to progress | [A11 progress](a11-my-library.html#s-progress) |
| [x] | F8.03 | See refunded orders and refunded books (still downloadable) | [A11 success](a11-my-library.html#s-success) |
| [x] | F8.04 | See a free preview and download its screen PDF | [A11 success](a11-my-library.html#s-success) |
| [x] | F8.05 | Download a version as screen PDF, print interior, wrap cover or EPUB | [A12 success](a12-book-page.html#s-success) |
| [x] | F8.06 | Download with no credits or a paused plan | [A12 success](a12-book-page.html#s-success) |
| [x] | F8.07 | Choose KDP or IngramSpark for the wrap cover | [A12 recov](a12-book-page.html#s-recov) |
| [x] | F8.08 | Told a file is being made again; ready, or "not available yet" | [A12 progress](a12-book-page.html#s-progress) |
| [x] | F8.09 | Delete a whole book after confirming; refused while work runs | [A12 delete](a12-book-page.html#s-delete) |
| [x] | F8.10 | No way to delete one version (absence) | [A12 success](a12-book-page.html#s-success) |
| [x] | F8.11 | Open the terms saying the user owns the book | [A11 success](a11-my-library.html#s-success) |
| [x] | F8.12 | Expired link: download again; visitor: sign in | [A13 recov](a13-link-or-access-refused.html#s-recov) |
| [x] | F8.13 | Admin: see each version and format whose remade file was not ready at 30 minutes | [B18 progress](b18-admin-overdue-list.html#s-progress) |
| [x] | F9.01 | View prices in rupees and dollars | [B01 success](b01-prices.html#s-success) |
| [x] | F9.02 | Pick the billing country once | [B02 empty](b02-billing-country.html#s-empty) |
| [x] | F9.03 | See prices in the user's own currency | [B01 success](b01-prices.html#s-success) |
| [x] | F9.04 | See the billing country with no way to change it (absence) | [B07 success](b07-billing-and-balance.html#s-success) |
| [x] | F9.05 | Pay for a book; amount equals the amount shown | [B05 empty](b05-pay.html#s-empty) |
| [x] | F9.06 | See and receive a receipt | [B06 success](b06-receipt.html#s-success) |
| [x] | F9.07 | Buy a credit pack | [B03 list](b03-credit-packs.html#s-list) |
| [x] | F9.08 | See that pack credits never expire | [B07 success](b07-billing-and-balance.html#s-success) |
| [x] | F9.09 | Subscribe, registering the method with extra authentication | [B04 loading](b04-monthly-plan.html#s-loading) |
| [x] | F9.10 | See the plan's state and its renewal or end date | [B04 progress](b04-monthly-plan.html#s-progress) |
| [x] | F9.11 | Receive the notice 24 hours before a debit, with how to cancel | [A18 catalogue](a18-notices.html#s-catalogue) |
| [x] | F9.12 | Cancel the plan after seeing its end date and "nothing refunded" | [B04 success](b04-monthly-plan.html#s-success) |
| [x] | F9.13 | Undo a cancel: no payment taken; the method registered again with extra authentication | [B04 ending](b04-monthly-plan.html#s-ending) |
| [x] | F9.14 | Plan paused: pay now or change the method | [B04 paused](b04-monthly-plan.html#s-paused) |
| [x] | F9.15 | Told a renewal failed and the plan is paused | [A18 recov](a18-notices.html#s-recov) |
| [x] | F9.16 | Payment failed or cancelled: reason, try again | [B05 recov](b05-pay.html#s-recov) |
| [x] | F9.17 | Payment pending: see "pending", pay again | [B05 progress](b05-pay.html#s-progress) |
| [x] | F9.18 | Told an extra payment took nothing, or was refunded, with bank time | [A18 catalogue](a18-notices.html#s-catalogue) |
| [x] | F9.19 | See a saved card's last four digits and issuer only | [B07 success](b07-billing-and-balance.html#s-success) |
| [x] | F9.20 | See allowance apart from never-expiring credits; allowance spent first | [B07 success](b07-billing-and-balance.html#s-success) |
| [x] | F9.21 | See payments and receipts | [B07 success](b07-billing-and-balance.html#s-success) |
| [x] | F9.22 | Cancel a paused plan | [B04 paused](b04-monthly-plan.html#s-paused) |
| [x] | F9.23 | See own plan terms kept after an admin change | [B04 success](b04-monthly-plan.html#s-success) |
| [x] | F10.01 | Ask for a fix of a version, saying what is wrong | [B08 progress](b08-request-a-fix.html#s-progress) |
| [x] | F10.02 | After 7 days, choose parts with open rewrite windows | [B08 progress](b08-request-a-fix.html#s-progress) |
| [x] | F10.03 | See why a request is refused (ended, no window, empty, running, 3 used, refunded) | [B08 recov](b08-request-a-fix.html#s-recov) |
| [x] | F10.04 | See the running fix, the time asked, "within 24 hours" | [B09 progress](b09-fix-progress-and-result.html#s-progress) |
| [x] | F10.05 | Told a fix is delayed at 30 minutes | [B09 delayed](b09-fix-progress-and-result.html#s-delayed) |
| [x] | F10.06 | See the fixed version; ask again if still wrong | [B09 success](b09-fix-progress-and-result.html#s-success) |
| [x] | F10.07 | See a failed fix: credits or refund returned, with bank time | [B09 fatal](b09-fix-progress-and-result.html#s-fatal) and [B09 fatalr](b09-fix-progress-and-result.html#s-fatalr) |
| [x] | F10.08 | See each window's end time | [B08 progress](b08-request-a-fix.html#s-progress) |
| [x] | F10.09 | Receive fixed, delayed and failed notices | [A18 success](a18-notices.html#s-success) |
| [x] | F10.10 | Told in a fix's notice that every AI image and restyled upload was remade (retired image model) | [A18 catalogue](a18-notices.html#s-catalogue) |
| [x] | F10.11 | See warnings for a free-check failure found only in a part the fix may not change | [B09 success](b09-fix-progress-and-result.html#s-success) |
| [x] | F11.01 | Non-admin refused; visitor asked to sign in | [B10 recov](b10-admin-gate.html#s-recov) and [B10 fatal](b10-admin-gate.html#s-fatal) |
| [x] | F11.02 | Open the admin view with every part | [B11 success](b11-admin-home.html#s-success) |
| [x] | F11.03 | Set per-book prices per tier in rupees and dollars | [B12 recov](b12-admin-prices-packs-and-plan.html#s-recov) and [B12 success](b12-admin-prices-packs-and-plan.html#s-success) and [B12 phone](b12-admin-prices-packs-and-plan.html#s-phone) |
| [x] | F11.04 | Add, change, stop packs | [B12 success](b12-admin-prices-packs-and-plan.html#s-success) and [B12 packsaved](b12-admin-prices-packs-and-plan.html#s-packsaved) and [B12 newpack](b12-admin-prices-packs-and-plan.html#s-newpack) and [B12 phone](b12-admin-prices-packs-and-plan.html#s-phone) |
| [x] | F11.05 | Change the plan's price and allowance, or stop offering it | [B12 success](b12-admin-prices-packs-and-plan.html#s-success) |
| [x] | F11.06 | Set the free sign-up credits | [B13 recov](b13-admin-settings.html#s-recov) and [B13 success](b13-admin-settings.html#s-success) |
| [x] | F11.07 | Add or retire a preset image style | [B13 success](b13-admin-settings.html#s-success) |
| [x] | F11.08 | List and search users by email or phone | [B14 success](b14-admin-users-and-books.html#s-success) |
| [x] | F11.09 | Change a user's billing country | [B14 success](b14-admin-users-and-books.html#s-success) |
| [x] | F11.10 | Grant credits with a note | [B14 recov](b14-admin-users-and-books.html#s-recov) and [B14 success](b14-admin-users-and-books.html#s-success) |
| [x] | F11.11 | Open a book: order record, versions, validator record, downloads | [B15 success](b15-admin-book.html#s-success) |
| [x] | F11.12 | Return a rewrite's or check's credits | [B15 success](b15-admin-book.html#s-success) |
| [x] | F11.13 | Refund a book (credits, money, or credits when too old) | [B15 success](b15-admin-book.html#s-success) |
| [x] | F11.14 | Trigger a fix, saying what is wrong | [B15 recov](b15-admin-book.html#s-recov) and [B15 success](b15-admin-book.html#s-success) |
| [x] | F11.15 | See payments, refunds and credit movements | [B16 success](b16-admin-payments-and-credits.html#s-success) |
| [x] | F11.16 | See a book's costs, itemised and totalled | [B17 success](b17-admin-costs.html#s-success) |
| [x] | F11.17 | See the overdue list | [B18 progress](b18-admin-overdue-list.html#s-progress) |
| [x] | F11.18 | See the findings list | [B19 success](b19-admin-findings-list.html#s-success) |
| [x] | F11.19 | Edit the 27 disclaimer wordings; approve or edit translations | [B20 progress](b20-admin-disclaimer-wording.html#s-progress) |
| [x] | F11.20 | Order, rewrite or check on the admin's own account with no payment | [A08 admin](a08-order-summary-and-price.html#s-admin) |
| [x] | F11.21 | List every book of every user and open one (B15); no book search (f11 AC13 searches accounts only) | [B14 success](b14-admin-users-and-books.html#s-success) |
| [x] | F12.01 | Public pages open in the browser's language, else English | [A01 success](a01-public-home.html#s-success) |
| [x] | F12.02 | Pick one of nine book languages, apart from the app language | [A07 shape](a07-order-form.html#s-shape) |
| [x] | F12.03 | Choose Urdu: every screen mirrored right to left | [A05 urdu](a05-account-settings.html#s-urdu) |
| [x] | F12.04 | Open an Urdu book mirrored, from the right; no change of book language | [A12 urdu](a12-book-page.html#s-urdu) |
| [x] | F12.05 | See titles in their own script in a library of mixed languages | [A11 success](a11-my-library.html#s-success) |
| [x] | F12.06 | Type rewrite instructions in any language | [A16 typed](a16-rewrite-with-ai.html#s-typed) |
| [x] | F12.07 | No way to change a book's language (absence) | [A12 success](a12-book-page.html#s-success) |
| [x] | F12.08 | Type a fix request in any language | [B08 hindi](b08-request-a-fix.html#s-hindi) |

## How to read the mockups

- Open any file in a browser. The pills under the title jump to a state; the last pill lists the actions on that screen.
- Screens link to each other, so a reviewer can walk a path (A08 "Use 18 credits" opens A10; B04 "Pay now" opens B05).
- All amounts, names and dates are sample data. Amounts follow the billing country; the sample user is in India (rupees).
- Part B samples all come from [sample-sheet.md](sample-sheet.md): 5 accounts, 10 books, 16 ledger entries, 2 orders or fixes and 1 file overdue, 1 finding, 27 wordings; balance 42 = allowance 4 + credits that never expire 38, replayed from the ledger. Its last section lists each figure and the states where it must appear, checked by `checks/check_sample.py` against the built pages; every frame of a user screen carries its moment, its account and the credits it shows, and the script compares them with the replay of that account. A frame that is not "now" says its date in its caption; a frame that shows what did not happen on the sheet (a retry, a failure, a renewal that has not come) is marked "An alternative" in its caption and listed as one in section 6 of the sheet. Phone-only frames are drawn for the phone-only account +91 98765 43210 (balance 20), not for Maya. My Library lists the same items (books, an ended order, a free preview) in every state and language at one moment, checked against the sheet.
- Each page carries only the CSS its own markup uses.

## Choices the spec does not settle

- Product name "Book Workshop"; the price table (tiers by page range), packs (20, 60, 150 credits), plan (40 credits a month, ₹ 399 or $ 4.99) and the Standard tier's page limit are made up for the mockup.
- Bank times ("5 to 7 working days") are sample text; the real time is the payment provider's (Phase 4).
- The admin view uses a strip of parts under the title instead of a side menu, and the home page's counts on its cards are this direction's choice.
- Urdu views are drawn for the order form, library, settings, prices, billing, free preview, editor and disclaimer wording; the rest follow the same mirroring rule.
