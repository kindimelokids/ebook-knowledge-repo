# Direction 3, "Pro dashboard": Part A and Part B screens

## INDEX
1. [The idea](#the-idea) - what makes this direction different from 1 and 2
2. [Files](#files) - every file and folder here, with line counts
3. [Action checklist](#action-checklist) - all 184 actions of the list ticked (the Part A card counts 133 of them on Part A screens; Part B screens add the rest), each with where to see it
4. [State coverage](#state-coverage) - the six states per screen, plus the extra views
5. [How to read a screen file](#how-to-read-a-screen-file) - state bar, dark toggle, action tags
6. [Choices the spec does not settle](#choices-the-spec-does-not-settle) - for the owner
7. [Checks run](#checks-run) - what was scanned and rendered

## The idea

The figures on every money and admin screen come from one [sample sheet](sample.md).

Pro dashboard treats the app as a workspace for people who make many books: a permanent left sidebar, dense tables with status chips, 13px type and 28px controls, and a neutral grey palette whose only signal colour is one blue, with a dark variant defined in the tokens. Orders, versions, files, payments and admin lists are rows you scan and open, and the order form, price and progress screens are split panes with a live summary beside the work.

## Files

| Path | Kind | Lines | What it holds |
|---|---|---|---|
| [INDEX.md](INDEX.md) | file | 288 | this index |
| [sample.md](sample.md) | file | 175 | the sample sheet: the accounts, balances, prices, books with topics, versions with their kinds, fix and order attempts, the 27-row ledger, the overdue list and counts every money, admin and order screen is drawn from, with the table that shows each figure agrees across screens |
| [agree.py](agree.py) | file | 490 | the agreement script: reads the sheet and the rendered HTML, tests every figure on every screen that shows it, the 184 action ids and these line counts; `python3 -I agree.py` |
| [tokens.md](tokens.md) | file | 119 | every colour (light and dark), type size, space step, radius, elevation, border and size |
| [a01-public-home.html](a01-public-home.html) | HTML | 165 | A01 Public home, refused-topics list: 3 states drawn, 3 n/a with reason; extra views: Hindi (browser prefers Hindi) |
| [a02-sign-up.html](a02-sign-up.html) | HTML | 165 | A02 Sign up: 5 states drawn, 1 n/a with reason |
| [a03-sign-in.html](a03-sign-in.html) | HTML | 165 | A03 Sign in: 5 states drawn, 1 n/a with reason |
| [a04-links-and-reset.html](a04-links-and-reset.html) | HTML | 165 | A04 Links and password reset: 5 states drawn, 1 n/a with reason |
| [a05-account-settings.html](a05-account-settings.html) | HTML | 165 | A05 Account settings: 2 states drawn, 4 n/a with reason; extra views: Urdu chosen: whole app mirrored, Phone-only account |
| [a06-delete-account.html](a06-delete-account.html) | HTML | 165 | A06 Delete account: 5 states drawn, 1 n/a with reason; extra views: Default view: what is given up, then confirm, Urdu |
| [a07-order-form.html](a07-order-form.html) | HTML | 165 | A07 Order form: 5 states drawn, 1 n/a with reason; extra views: Urdu (app language, right to left, mirrored), Hindi (app language) |
| [a08-order-summary.html](a08-order-summary.html) | HTML | 165 | A08 Order summary and price: 4 states drawn, 2 n/a with reason; extra views: Admin account, Urdu, Hindi |
| [a09-free-preview.html](a09-free-preview.html) | HTML | 165 | A09 Free preview: 3 states drawn, 3 n/a with reason; extra views: Urdu book in an English app |
| [a10-order-progress.html](a10-order-progress.html) | HTML | 165 | A10 Order progress: 4 states drawn, 2 n/a with reason; extra views: Attempt after a failure, Delayed at 30 minutes, After a preview |
| [a11-my-library.html](a11-my-library.html) | HTML | 165 | A11 My Library: 4 states drawn, 2 n/a with reason; extra views: Urdu (mirrored; titles in their own script) |
| [a12-book-page.html](a12-book-page.html) | HTML | 165 | A12 Book page: versions, downloads: 5 states drawn, 1 n/a with reason; extra views: Delete the whole book: confirm, Refunded delivered book, Urdu book |
| [a13-access-refused.html](a13-access-refused.html) | HTML | 165 | A13 Link or access refused: 2 states drawn, 4 n/a with reason; extra views: Visitor asking for a file |
| [a14-editor.html](a14-editor.html) | HTML | 165 | A14 Editor: 6 states drawn, 0 n/a with reason; extra views: MCQs and checklist editor, Back-cover description editor, Urdu book in the editor |
| [a15-image-swap.html](a15-image-swap.html) | HTML | 165 | A15 Image swap: 5 states drawn, 1 n/a with reason; extra views: Before confirming: retired model |
| [a16-rewrite-with-ai.html](a16-rewrite-with-ai.html) | HTML | 165 | A16 Rewrite with AI: 6 states drawn, 0 n/a with reason; extra views: Instructions in Hindi |
| [a17-check-with-ai.html](a17-check-with-ai.html) | HTML | 165 | A17 Check with AI and its report: 6 states drawn, 0 n/a with reason; extra views: Reopened from the book page |
| [a18-notices.html](a18-notices.html) | HTML | 165 | A18 Notices (in-app, email, SMS): 6 states drawn, 0 n/a with reason; extra views: Final message, Phone-only account, Message catalogue |
| [b01-prices.html](b01-prices.html) | HTML | 165 | B01 Prices: 2 states drawn, 4 n/a with reason |
| [b02-billing-country.html](b02-billing-country.html) | HTML | 165 | B02 Billing country: 3 states drawn, 3 n/a with reason |
| [b03-credit-packs.html](b03-credit-packs.html) | HTML | 165 | B03 Credit packs: 5 states drawn, 1 n/a with reason |
| [b04-monthly-plan.html](b04-monthly-plan.html) | HTML | 165 | B04 Monthly plan: 5 states drawn, 1 n/a with reason; extra views: Success: just subscribed, In progress: cancelled, still running, In progress: paused |
| [b05-pay.html](b05-pay.html) | HTML | 165 | B05 Pay: 5 states drawn, 1 n/a with reason; extra views: Recoverable error: purchase already paid (case 2 of 2) |
| [b06-receipt.html](b06-receipt.html) | HTML | 165 | B06 Receipt: 2 states drawn, 4 n/a with reason; extra views: Success: a pack receipt (phone-only account), Success: a plan month receipt |
| [b07-billing-and-balance.html](b07-billing-and-balance.html) | HTML | 165 | B07 Billing and balance: 4 states drawn, 2 n/a with reason |
| [b08-request-a-fix.html](b08-request-a-fix.html) | HTML | 165 | B08 Request a fix: 5 states drawn, 1 n/a with reason; extra views: In progress: what is wrong typed in Hindi |
| [b09-fix-progress.html](b09-fix-progress.html) | HTML | 165 | B09 Fix progress and result: 4 states drawn, 2 n/a with reason; extra views: Fatal error: per-book payment (alternative 2), In progress: delayed at 30 minutes |
| [b10-admin-gate.html](b10-admin-gate.html) | HTML | 165 | B10 Admin gate: 4 states drawn, 2 n/a with reason |
| [b11-admin-home.html](b11-admin-home.html) | HTML | 165 | B11 Admin home: 4 states drawn, 2 n/a with reason |
| [b12-admin-prices.html](b12-admin-prices.html) | HTML | 165 | B12 Admin prices, packs and plan: 4 states drawn, 2 n/a with reason; extra views: Empty: no pack on sale |
| [b13-admin-settings.html](b13-admin-settings.html) | HTML | 165 | B13 Admin settings: free credits, image styles: 4 states drawn, 2 n/a with reason |
| [b14-admin-users-books.html](b14-admin-users-books.html) | HTML | 165 | B14 Admin users and books: 4 states drawn, 2 n/a with reason; extra views: Success: the Books tab |
| [b15-admin-book.html](b15-admin-book.html) | HTML | 165 | B15 Admin book: 5 states drawn, 1 n/a with reason; extra views: Success: the three refund outcomes |
| [b16-admin-payments.html](b16-admin-payments.html) | HTML | 165 | B16 Admin payments and credits: 4 states drawn, 2 n/a with reason |
| [b17-admin-costs.html](b17-admin-costs.html) | HTML | 165 | B17 Admin costs: 4 states drawn, 2 n/a with reason |
| [b18-admin-overdue.html](b18-admin-overdue.html) | HTML | 165 | B18 Admin overdue list: 4 states drawn, 2 n/a with reason |
| [b19-admin-findings.html](b19-admin-findings.html) | HTML | 165 | B19 Admin findings list: 3 states drawn, 3 n/a with reason |
| [b20-admin-disclaimer.html](b20-admin-disclaimer.html) | HTML | 165 | B20 Admin disclaimer wording: 4 states drawn, 2 n/a with reason; extra views: Urdu wording, page mirrored |

No sub-folders. The mockups are static HTML with inline CSS: no external font, script, image or CDN.

**This direction is complete:** all 38 screens (A01 to A18, B01 to B20) are drawn, and every one of the 184 actions in `screens-actions.md` has a path (ticked below).

## Action checklist

Source: [screens-actions.md](../../screens-actions.md). Five of the 184 are absences (F3.04, F7.11, F8.10, F9.04, F12.07): the screen shows no such control and says so in a note; the link goes to the state that carries the note.

| Done | Id | Action | Where |
|---|---|---|---|
| [x] | F1.01 | View the public pages, the refused-topics list | [A01 #success](a01-public-home.html#s-success) |
| [x] | F1.02 | Be asked to sign up or in when trying to order | [A01 #recoverable](a01-public-home.html#s-recoverable) |
| [x] | F1.03 | Switch language on public pages (nine offered) | [A01 #loading](a01-public-home.html#s-loading) |
| [x] | F1.04 | Sign up with Google | [A02 #empty](a02-sign-up.html#s-empty) |
| [x] | F1.05 | Sign up with email and a password of 8 or more | [A02 #empty](a02-sign-up.html#s-empty) |
| [x] | F1.06 | Sign up with a phone number and SMS code (request the code) | [A02 #empty](a02-sign-up.html#s-empty) |
| [x] | F1.07 | Sign up with an email link | [A02 #empty](a02-sign-up.html#s-empty) |
| [x] | F1.08 | Pick the app language at sign-up (preselected) | [A02 #empty](a02-sign-up.html#s-empty) |
| [x] | F1.09 | Told the address has an account: sign in or reset | [A02 #recoverable](a02-sign-up.html#s-recoverable) |
| [x] | F1.10 | See a sign-up waiting for its verification link, ask a new one | [A02 #progress](a02-sign-up.html#s-progress) |
| [x] | F1.11 | See free credits and balance on first landing | [A11 #empty](a11-my-library.html#s-empty) |
| [x] | F1.12 | Sign up afresh after a deletion | [A02 #empty](a02-sign-up.html#s-empty) |
| [x] | F1.13 | Sign in by any of the four methods | [A03 #empty](a03-sign-in.html#s-empty) |
| [x] | F1.14 | Enter a code or open a sign-in link; get a new one if refused | [A03 #loading](a03-sign-in.html#s-loading) |
| [x] | F1.15 | Wrong password: try again or reset | [A03 #recoverable](a03-sign-in.html#s-recoverable) |
| [x] | F1.16 | See the 15-minute pause and the time left | [A03 #recoverable](a03-sign-in.html#s-recoverable) |
| [x] | F1.17 | Return signed out after a cancelled Google sign-in | [A03 #recoverable](a03-sign-in.html#s-recoverable) |
| [x] | F1.18 | See library and balance in the saved app language | [A11 #success](a11-my-library.html#s-success) |
| [x] | F1.19 | Ask for a password reset link | [A04 #empty](a04-links-and-reset.html#s-empty) |
| [x] | F1.20 | Set a new password of 8 or more | [A04 #loading](a04-links-and-reset.html#s-loading) |
| [x] | F1.21 | Open a verification link; refused if old or used | [A04 #loading](a04-links-and-reset.html#s-loading) |
| [x] | F1.22 | Change the app language when signed in | [A05 #loading](a05-account-settings.html#s-loading) |
| [x] | F1.23 | Sign out (implied: f01 AC23 "signed out everywhere"; f07 AC5) | [A05 #success](a05-account-settings.html#s-success) |
| [x] | F1.24 | Ask to delete the account; sign in again if over 10 minutes | [A06 #recoverable](a06-delete-account.html#s-recoverable) |
| [x] | F1.25 | Read what is given up and kept (credits, plan, running work, announced debit, pending payment) | [A06 #main](a06-delete-account.html#s-main) |
| [x] | F1.26 | Confirm the deletion | [A06 #loading](a06-delete-account.html#s-loading) |
| [x] | F1.27 | Leave the deletion screen without confirming | [A06 #recoverable](a06-delete-account.html#s-recoverable) |
| [x] | F1.28 | While waiting: watch work, download, cancel the deletion | [A06 #progress](a06-delete-account.html#s-progress) |
| [x] | F1.29 | Receive the final message | [A18 #empty](a18-notices.html#s-empty) |
| [x] | F1.30 | Sign in by email and password before the verification link is opened: refused with a message to open it | [A03 #recoverable](a03-sign-in.html#s-recoverable) |
| [x] | F1.31 | Pick one of the nine languages on the sign-in screen; it re-shows at once | [A03 #empty](a03-sign-in.html#s-empty) |
| [x] | F2.01 | Start a new book (signed in) | [A07 #empty](a07-order-form.html#s-empty) |
| [x] | F2.02 | Enter topic, type, book language, tier, pages | [A07 #empty](a07-order-form.html#s-empty) |
| [x] | F2.03 | See a page count outside 24 to the tier's maximum refused | [A07 #recoverable](a07-order-form.html#s-recoverable) |
| [x] | F2.04 | Choose a reader level, or take the type's default | [A07 #empty](a07-order-form.html#s-empty) |
| [x] | F2.05 | Choose MCQs, QnA, checklist, tips, worksheets | [A07 #empty](a07-order-form.html#s-empty) |
| [x] | F2.06 | No checklist offered for a picture book; dropped on switching | [A07 #progress](a07-order-form.html#s-progress) |
| [x] | F2.07 | Tick "medical, legal or financial" | [A07 #empty](a07-order-form.html#s-empty) |
| [x] | F2.08 | Pick one preset image style, each with a sample | [A07 #empty](a07-order-form.html#s-empty) |
| [x] | F2.09 | Add an upload with rights tick, "keep original", chapter or cover, or words on where | [A07 #loading](a07-order-form.html#s-loading) |
| [x] | F2.10 | Told of a refused, unreadable, oversize or surplus upload | [A07 #loading](a07-order-form.html#s-loading) |
| [x] | F2.11 | Told where uploads went or that one is unrestyled | [A18 #success](a18-notices.html#s-success) |
| [x] | F2.12 | Told a topic is refused, with the reason and the list | [A07 #recoverable](a07-order-form.html#s-recoverable) |
| [x] | F2.13 | Tick, or confirm "not sensitive", before paying | [A08 #recoverable](a08-order-summary.html#s-recoverable) |
| [x] | F2.14 | See the price in credits and per book, in rupees or dollars | [A08 #progress](a08-order-summary.html#s-progress) |
| [x] | F2.15 | Told an upload may print blurred; replace or go on | [A08 #recoverable](a08-order-summary.html#s-recoverable) |
| [x] | F2.16 | Review the order and its book language before paying | [A08 #progress](a08-order-summary.html#s-progress) |
| [x] | F2.17 | Ask for a free preview; see previews left | [A08 #progress](a08-order-summary.html#s-progress) |
| [x] | F2.18 | View the preview: contents page and chapter 1 | [A09 #success](a09-free-preview.html#s-success) |
| [x] | F2.19 | Wait, told "taking longer" after 5 minutes | [A09 #loading](a09-free-preview.html#s-loading) |
| [x] | F2.20 | Told a preview failed, or none are left this month | [A09 #recoverable](a09-free-preview.html#s-recoverable) |
| [x] | F2.21 | Told that changing a previewed order loses the preview | [A08 #recoverable](a08-order-summary.html#s-recoverable) |
| [x] | F2.22 | Spend credits on the order | [A08 #loading](a08-order-summary.html#s-loading) |
| [x] | F2.23 | Choose the per-book price (goes to the pay screen) | [A08 #loading](a08-order-summary.html#s-loading) |
| [x] | F2.24 | Too few credits: offered a pack, the plan or the per-book price | [A08 #recoverable](a08-order-summary.html#s-recoverable) |
| [x] | F2.25 | Payment failed: back to the order, fields kept | [A08 #recoverable](a08-order-summary.html#s-recoverable) |
| [x] | F2.27 | Attach an upload to a chapter or the cover from the preview's contents | [A07 #progress](a07-order-form.html#s-progress) |
| [x] | F2.28 | Order a listed free preview | [A11 #success](a11-my-library.html#s-success) |
| [x] | F2.29 | While the book is being made, or after the order ended unmade and was returned (f03 AC14, AC15), see the accepted order's record: topic, type, language, tier, pages, extras, level, sensitive tick, preview kept, price paid; beside what was returned (f03 AC16) | [A10 #loading](a10-order-progress.html#s-loading) |
| [x] | F2.29a | After delivery or a refund, see the same record on the book (every order has it: A10 while made or ended unmade, A12 after delivery or a refund of a delivered book) | [A12 #success](a12-book-page.html#s-success) |
| [x] | F3.01 | Open the progress page: stages, counts | [A10 #loading](a10-order-progress.html#s-loading) |
| [x] | F3.02 | See stages change within 10 seconds without reloading | [A10 #progress](a10-order-progress.html#s-progress) |
| [x] | F3.03 | Leave, return, find the book "being made" with a link | [A11 #progress](a11-my-library.html#s-progress) |
| [x] | F3.04 | No cancel, pause or change control; never asked anything (absence) | [A10 #progress](a10-order-progress.html#s-progress) |
| [x] | F3.05 | After a preview, contents and chapter 1 show done | [A10 #loading](a10-order-progress.html#s-loading) |
| [x] | F3.06 | See "attempt k of 4" after a failure | [A10 #attempt](a10-order-progress.html#s-attempt) |
| [x] | F3.07 | See the "delayed" notice at 30 minutes | [A10 #delayed](a10-order-progress.html#s-delayed) |
| [x] | F3.08 | See the failure: credits returned, or refund with bank time | [A10 #fatal](a10-order-progress.html#s-fatal) |
| [x] | F3.09 | See the book ready, with its validator pass | [A10 #success](a10-order-progress.html#s-success) |
| [x] | F3.10 | Receive the book-ready notice | [A18 #success](a18-notices.html#s-success) |
| [x] | F3.11 | Told chapter 1 differs from the preview, and why | [A18 #success](a18-notices.html#s-success) |
| [x] | F3.12 | Told a disclaimer page was added, and why | [A18 #success](a18-notices.html#s-success) |
| [x] | F3.13 | Receive delayed, refunded, credits-returned notices | [A18 #progress](a18-notices.html#s-progress) |
| [x] | F4.01 | See on a version that it passed the validator | [A12 #success](a12-book-page.html#s-success) |
| [x] | F5.01 | Told an overflow in a fixed place, saved past it | [A14 #recoverable](a14-editor.html#s-recoverable) |
| [x] | F6.01 | Move a placed upload to another image place | [A15 #success](a15-image-swap.html#s-success) |
| [x] | F6.02 | Told before a swap that a retired model remakes every image | [A15 #retired](a15-image-swap.html#s-retired) |
| [x] | F6.03 | Told a swap upload may print blurred | [A15 #recoverable](a15-image-swap.html#s-recoverable) |
| [x] | F6.04 | Tick that the user owns or may use a swap upload; refused without it | [A15 #recoverable](a15-image-swap.html#s-recoverable) |
| [x] | F7.01 | Choose a version to edit, to rewrite, to check, to fix | [A12 #success](a12-book-page.html#s-success) |
| [x] | F7.02 | Open a version; see page count and N to N+2 | [A14 #empty](a14-editor.html#s-empty) |
| [x] | F7.03 | Edit title, subtitle, author, with the length limit shown | [A14 #progress](a14-editor.html#s-progress) |
| [x] | F7.04 | Edit chapter text, tips, worksheet, QnA, MCQs, checklist, back-cover description | [A14 #progress](a14-editor.html#s-progress) |
| [x] | F7.05 | Save: a new version, no credits, no AI | [A14 #progress](a14-editor.html#s-progress) |
| [x] | F7.06 | Be offered unsaved edits back; keep or discard | [A14 #progress](a14-editor.html#s-progress) |
| [x] | F7.07 | Told a count outside N to N+2 cannot be saved | [A14 #recoverable](a14-editor.html#s-recoverable) |
| [x] | F7.08 | See warnings; fix or save anyway | [A14 #recoverable](a14-editor.html#s-recoverable) |
| [x] | F7.09 | Told which unshowable characters and where | [A14 #recoverable](a14-editor.html#s-recoverable) |
| [x] | F7.10 | Warned of an English sentence in an Indian-language book | [A14 #recoverable](a14-editor.html#s-recoverable) |
| [x] | F7.11 | See no layout, cover, section or disclaimer controls (absence) | [A14 #progress](a14-editor.html#s-progress) |
| [x] | F7.12 | See the free-check result of the saved version | [A14 #progress](a14-editor.html#s-progress) |
| [x] | F7.13 | Swap an image for an upload marked "keep original" | [A15 #progress](a15-image-swap.html#s-progress) |
| [x] | F7.14 | Swap for a restyled upload: see the cost, confirm | [A15 #progress](a15-image-swap.html#s-progress) |
| [x] | F7.15 | Make a new AI image from a description: cost, confirm | [A15 #progress](a15-image-swap.html#s-progress) |
| [x] | F7.16 | Told an upload or description is refused | [A15 #recoverable](a15-image-swap.html#s-recoverable) |
| [x] | F7.17 | Too few credits for a swap: offered a pack or the plan | [A15 #recoverable](a15-image-swap.html#s-recoverable) |
| [x] | F7.18 | Told a swap is taking longer; failed: credits back | [A15 #loading](a15-image-swap.html#s-loading) |
| [x] | F7.19 | Rewrite with AI: pick a part, write instructions, see cost, confirm | [A16 #empty](a16-rewrite-with-ai.html#s-empty) |
| [x] | F7.20 | Wait and keep editing; told "taking longer" | [A16 #progress](a16-rewrite-with-ai.html#s-progress) |
| [x] | F7.21 | See the rewrite's result, or credits returned | [A16 #fatal](a16-rewrite-with-ai.html#s-fatal) |
| [x] | F7.22 | Too few credits: offered a pack or the plan | [A16 #recoverable](a16-rewrite-with-ai.html#s-recoverable) |
| [x] | F7.23 | Told sensitive content was found and a disclaimer added | [A16 #success](a16-rewrite-with-ai.html#s-success) |
| [x] | F7.24 | Check with AI: see cost, confirm | [A17 #empty](a17-check-with-ai.html#s-empty) |
| [x] | F7.25 | Read the report; reopen it later | [A17 #success](a17-check-with-ai.html#s-success) |
| [x] | F7.26 | See a check that found problems is not a failure; a failed one returns credits | [A17 #fatal](a17-check-with-ai.html#s-fatal) |
| [x] | F7.27 | Refused another user's book | [A13 #fatal](a13-access-refused.html#s-fatal) |
| [x] | F7.28 | Receive the done or credits-returned notice of a rewrite, check or paid swap | [A18 #success](a18-notices.html#s-success) |
| [x] | F7.29 | Told a check is taking longer | [A17 #progress](a17-check-with-ai.html#s-progress) |
| [x] | F8.01 | Open My Library: books, versions, what made each | [A11 #empty](a11-my-library.html#s-empty) |
| [x] | F8.02 | See an order being made, with a link to progress | [A11 #progress](a11-my-library.html#s-progress) |
| [x] | F8.03 | See refunded orders and refunded books (still downloadable) | [A11 #success](a11-my-library.html#s-success) |
| [x] | F8.04 | See a free preview and download its screen PDF | [A11 #success](a11-my-library.html#s-success) |
| [x] | F8.05 | Download a version as screen PDF, print interior, wrap cover or EPUB | [A12 #success](a12-book-page.html#s-success) |
| [x] | F8.06 | Download with no credits or a paused plan | [A12 #success](a12-book-page.html#s-success) |
| [x] | F8.07 | Choose KDP or IngramSpark for the wrap cover | [A12 #recoverable](a12-book-page.html#s-recoverable) |
| [x] | F8.08 | Told a file is being made again; ready, or "not available yet" | [A12 #loading](a12-book-page.html#s-loading) |
| [x] | F8.09 | Delete a whole book after confirming; refused while work runs | [A12 #progress](a12-book-page.html#s-progress) |
| [x] | F8.10 | No way to delete one version (absence) | [A12 #success](a12-book-page.html#s-success) |
| [x] | F8.11 | Open the terms saying the user owns the book | [A11 #success](a11-my-library.html#s-success) |
| [x] | F8.12 | Expired link: download again; visitor: sign in | [A13 #recoverable](a13-access-refused.html#s-recoverable) |
| [x] | F8.13 | Admin: see each version and format whose remade file was not ready at 30 minutes | [B18 #empty](b18-admin-overdue.html#s-empty) |
| [x] | F12.01 | Public pages open in the browser's language, else English | [A01 #success](a01-public-home.html#s-success) |
| [x] | F12.02 | Pick one of nine book languages, apart from the app language | [A07 #empty](a07-order-form.html#s-empty) |
| [x] | F12.03 | Choose Urdu: every screen mirrored right to left | [A05 #success](a05-account-settings.html#s-success) |
| [x] | F12.04 | Open an Urdu book mirrored, from the right; no change of book language | [A12 #urdubook](a12-book-page.html#s-urdubook) |
| [x] | F12.05 | See titles in their own script in a library of mixed languages | [A11 #success](a11-my-library.html#s-success) |
| [x] | F12.06 | Type rewrite instructions in any language | [A16 #hindiinstr](a16-rewrite-with-ai.html#s-hindiinstr) |
| [x] | F12.07 | No way to change a book's language (absence) | [A12 #success](a12-book-page.html#s-success) |
| [x] | F12.08 | Type a fix request in any language | [B08 #progress](b08-request-a-fix.html#s-progress) |
| [x] | F9.01 | View prices in rupees and dollars | [B01 #loading](b01-prices.html#s-loading) |
| [x] | F9.02 | Pick the billing country once | [B02 #empty](b02-billing-country.html#s-empty) |
| [x] | F9.03 | See prices in the user's own currency | [B01 #success](b01-prices.html#s-success) |
| [x] | F9.04 | See the billing country with no way to change it (absence) | [B07 #empty](b07-billing-and-balance.html#s-empty) |
| [x] | F9.05 | Pay for a book; amount equals the amount shown | [B05 #empty](b05-pay.html#s-empty) |
| [x] | F9.06 | See and receive a receipt | [B06 #loading](b06-receipt.html#s-loading) |
| [x] | F9.07 | Buy a credit pack | [B03 #empty](b03-credit-packs.html#s-empty) |
| [x] | F9.08 | See that pack credits never expire | [B07 #success](b07-billing-and-balance.html#s-success) |
| [x] | F9.09 | Subscribe, registering the method with extra authentication | [B04 #empty](b04-monthly-plan.html#s-empty) |
| [x] | F9.10 | See the plan's state and its renewal or end date | [B04 #progress](b04-monthly-plan.html#s-progress) |
| [x] | F9.11 | Receive the notice 24 hours before a debit, with how to cancel | [A18 #success](a18-notices.html#s-success) |
| [x] | F9.12 | Cancel the plan after seeing its end date and "nothing refunded" | [B04 #success](b04-monthly-plan.html#s-success) |
| [x] | F9.13 | Undo a cancel: no payment taken; the method registered again with extra authentication | [B04 #ending](b04-monthly-plan.html#s-ending) |
| [x] | F9.14 | Plan paused: pay now or change the method | [B04 #recoverable](b04-monthly-plan.html#s-recoverable) |
| [x] | F9.15 | Told a renewal failed and the plan is paused | [A18 #recoverable](a18-notices.html#s-recoverable) |
| [x] | F9.16 | Payment failed or cancelled: reason, try again | [B05 #recoverable](b05-pay.html#s-recoverable) |
| [x] | F9.17 | Payment pending: see "pending", pay again | [B05 #progress](b05-pay.html#s-progress) |
| [x] | F9.18 | Told an extra payment took nothing, or was refunded, with bank time | [A18 #recoverable](a18-notices.html#s-recoverable) |
| [x] | F9.19 | See a saved card's last four digits and issuer only | [B07 #success](b07-billing-and-balance.html#s-success) |
| [x] | F9.20 | See allowance apart from never-expiring credits; allowance spent first | [B07 #success](b07-billing-and-balance.html#s-success) |
| [x] | F9.21 | See payments and receipts | [B07 #empty](b07-billing-and-balance.html#s-empty) |
| [x] | F9.22 | Cancel a paused plan | [B04 #paused](b04-monthly-plan.html#s-paused) |
| [x] | F9.23 | See own plan terms kept after an admin change | [B04 #success](b04-monthly-plan.html#s-success) |
| [x] | F10.01 | Ask for a fix of a version, saying what is wrong | [B08 #empty](b08-request-a-fix.html#s-empty) |
| [x] | F10.02 | After 7 days, choose parts with open rewrite windows | [B08 #progress](b08-request-a-fix.html#s-progress) |
| [x] | F10.03 | See why a request is refused (ended, no window, empty, running, 3 used, refunded) | [B08 #recoverable](b08-request-a-fix.html#s-recoverable) |
| [x] | F10.04 | See the running fix, the time asked, "within 24 hours" | [B09 #loading](b09-fix-progress.html#s-loading) |
| [x] | F10.05 | Told a fix is delayed at 30 minutes | [B09 #progress](b09-fix-progress.html#s-progress) |
| [x] | F10.06 | See the fixed version; ask again if still wrong | [B09 #success](b09-fix-progress.html#s-success) |
| [x] | F10.07 | See a failed fix: credits or refund returned, with bank time | [B09 #fatal](b09-fix-progress.html#s-fatal) |
| [x] | F10.08 | See each window's end time | [B08 #progress](b08-request-a-fix.html#s-progress) |
| [x] | F10.09 | Receive fixed, delayed and failed notices | [A18 #fatal](a18-notices.html#s-fatal) |
| [x] | F10.10 | Told in a fix's notice that every AI image and restyled upload was remade (retired image model) | [A18 #success](a18-notices.html#s-success) |
| [x] | F10.11 | See warnings for a free-check failure found only in a part the fix may not change | [B09 #success](b09-fix-progress.html#s-success) |
| [x] | F11.01 | Non-admin refused; visitor asked to sign in | [B10 #loading](b10-admin-gate.html#s-loading) |
| [x] | F11.02 | Open the admin view with every part | [B11 #empty](b11-admin-home.html#s-empty) |
| [x] | F11.03 | Set per-book prices per tier in rupees and dollars | [B12 #loading](b12-admin-prices.html#s-loading) |
| [x] | F11.04 | Add, change, stop packs | [B12 #progress](b12-admin-prices.html#s-progress) |
| [x] | F11.05 | Change the plan's price and allowance, or stop offering it | [B12 #progress](b12-admin-prices.html#s-progress) |
| [x] | F11.06 | Set the free sign-up credits | [B13 #empty](b13-admin-settings.html#s-empty) |
| [x] | F11.07 | Add or retire a preset image style | [B13 #empty](b13-admin-settings.html#s-empty) |
| [x] | F11.08 | List and search users by email or phone | [B14 #empty](b14-admin-users-books.html#s-empty) |
| [x] | F11.09 | Change a user's billing country | [B14 #success](b14-admin-users-books.html#s-success) |
| [x] | F11.10 | Grant credits with a note | [B14 #recoverable](b14-admin-users-books.html#s-recoverable) |
| [x] | F11.11 | Open a book: order record, versions, validator record, downloads | [B15 #loading](b15-admin-book.html#s-loading) |
| [x] | F11.12 | Return a rewrite's or check's credits | [B15 #progress](b15-admin-book.html#s-progress) |
| [x] | F11.13 | Refund a book (credits, money, or credits when too old) | [B15 #progress](b15-admin-book.html#s-progress) |
| [x] | F11.14 | Trigger a fix, saying what is wrong | [B15 #recoverable](b15-admin-book.html#s-recoverable) |
| [x] | F11.15 | See payments, refunds and credit movements | [B16 #empty](b16-admin-payments.html#s-empty) |
| [x] | F11.16 | See a book's costs, itemised and totalled | [B17 #empty](b17-admin-costs.html#s-empty) |
| [x] | F11.17 | See the overdue list | [B18 #empty](b18-admin-overdue.html#s-empty) |
| [x] | F11.18 | See the findings list | [B19 #empty](b19-admin-findings.html#s-empty) |
| [x] | F11.19 | Edit the 27 disclaimer wordings; approve or edit translations | [B20 #loading](b20-admin-disclaimer.html#s-loading) |
| [x] | F11.20 | Order, rewrite or check on the admin's own account with no payment | [A08 #admin](a08-order-summary.html#s-admin) |
| [x] | F11.21 | List every book of every user and open one (B15); no book search (f11 AC13 searches accounts only) | [B14 #empty](b14-admin-users-books.html#s-empty) |

## State coverage

Each screen file has a sticky state bar: Empty, Loading, In progress, Recoverable error, Fatal error, Success. A state that cannot occur is a dashed box that says "Not applicable" with the reason from [screens-part-a.md](../../screens-part-a.md) or [screens-part-b.md](../../screens-part-b.md). The Files table counts the states drawn per screen; extra views (Urdu, Hindi, admin, phone-only, alternatives) follow the six.

AC4 of the Part A card: A07 (order form) and A08 (order summary) are drawn in Urdu (right to left, mirrored) and Hindi, A11 (library) in Urdu. Part B has one mirrored view (B20, Urdu wording); its other Urdu lines ("mirrors it") are the general rule and are not redrawn. Numbers, emails and file sizes stay left to right inside Urdu lines; digits are 0-9 everywhere.

## How to read a screen file

- The bar under the title jumps to each state; "(n/a)" marks a state the spec says cannot occur.
- Each state header names its sources (for example `f02 AC10`) and, at the right, the action ids drawn in it.
- The "Dark variant" toggle at the top right switches to the dark token set.
- The frame is the app: sidebar (nav, balance) on the left, top bar, content. Visitor screens use the same frame with a public nav and the nine-language picker.

## Choices the spec does not settle

- The product name "Ebook maker", the example prices (42 credits, 499 rupees), the mock page counts and the five image-style names are placeholders; the admin and Phase 4 set the real ones.
- Status chips use green, amber and red beside the one signal blue. The brief says one signal colour; the status hues are reserved for chips and banners and always carry a word and a glyph.
- The "ask for a free preview" button is on A08, as the screen list has it, not on the order form A07.
- The default deletion view of A06, the attempt and delayed views of A10, and the retired-model notice of A15 are extra views, because the six states do not hold them.
- Dark-theme contrast was chosen, not measured (UNVERIFIED).
- Part B choices: the sample date is 18 Dec; the plan on offer is 120 credits for 899 rupees or 12 dollars, and the two subscribers (Asha and Ravi) keep 100 credits for 799; the admin's menu, headings and buttons are in Urdu in the mirrored Urdu view (f12 AC5); the sample refund outcome is credits, with the money and too-old outcomes drawn as alternatives; live costs of a running attempt (B17) and counts on the admin home (B11) are the list author's choice, as the spec says.

## Checks run

- Every action id of the list (184 in all; 133 of them on Part A screens, as the Part A card counts) is in the `acts` header of the state named above (scripted; 0 missing).
- Sample agreement: the figures of B01 to B20 and A10 to A12 are drawn from [sample.md](sample.md); [agree.py](agree.py) reads the sheet and the generated HTML and tests each figure (counts, balances, prices, plan terms, dates, refunds, statuses, and now each book's topic, versions and their kinds, fix and order attempts, the overdue list with its attempt numbers and sidebar badges, and all 27 ledger rows) across the screens that show it. Its output is the last table of the sheet; it also checks the 184 action ids and the line counts in the Files table.
- CSS and markup scanned for raw colours, lengths, durations and inline styles outside the token block (0 found); no `http`, `<script>`, `<link>`, `@import` or `url(` in any file.
- All 38 files were rendered with headless Chrome and at least one state of each was looked at, with the Urdu views of A05, A06, A07, A08 and A11, the dark variant (A11) and the extra views of A09, A10, A12, A15 and A18. Not every state of every file was looked at; the Hindi views of A01, A07 and A08 were checked by the scans only. Part B: a sample was looked at (B01, B04, B05, B08, B12, B14, B15, B18, B20 and the A10 and A12 changes).
- Card `p3-07-direction-3-money-admin-screens.m3-sample-depth`: the ten round-1 findings of `m2-sample-agreement` were each re-checked on the rendered screen (headless Chrome: B15 fatal, A12 fatal and Urdu book, B18 reload, B14 empty looked at; the others by `agree.py`, which fails on the pre-card files for every one of them). The sheet now also holds each book's topic, versions and kinds, fix and order attempts, the overdue list with attempts and the 27-row ledger; `agree.py` passes (see the last table of the sheet). Not rendered one by one: the B16 rows, the A11 progress rows and the B09, B11, B17 and A10 text changes (scripted only).
