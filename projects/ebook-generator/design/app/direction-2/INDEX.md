# Direction 2 "Friendly workshop": Part A screens

## INDEX
1. [The idea](#the-idea): two sentences
2. [Files](#files): every file here, with line counts
3. [State coverage](#state-coverage): six states per screen, Part A
4. [Action checklist](#action-checklist): all 133 Part A actions, ticked, each with its screen and state
5. [How to open and read the mockups](#how-to-open-and-read-the-mockups)
6. [Choices the spec does not settle](#choices-the-spec-does-not-settle)

Card: `p3-03-direction-2-user-screens`. Screens from [../../screens-part-a.md](../../screens-part-a.md); actions from [../../screens-actions.md](../../screens-actions.md). Part B is the direction's second card.

## The idea

Friendly workshop is warm and guided: a cream page, two bright colours (tangerine and teal), big rounded cards and simple drawn icons, with every task run as a short wizard under a visible progress rail of numbered dots. On a small screen the top links become a bottom navigation bar, and a speech-bubble hint tells the user what the step is for.

## Files

| Path | Kind | Lines | What it holds |
|---|---|---|---|
| [INDEX.md](INDEX.md) | file | 221 | this index |
| [tokens.md](tokens.md) | file | 126 | every colour, type size, spacing step, radius, elevation and size, with its use |
| [a01-public-home.html](a01-public-home.html) | file | n/a | A01 Public home, refused-topics list: 7 state sections |
| [a02-sign-up.html](a02-sign-up.html) | file | n/a | A02 Sign up: 10 state sections |
| [a03-sign-in.html](a03-sign-in.html) | file | n/a | A03 Sign in: 8 state sections |
| [a04-links-and-password-reset.html](a04-links-and-password-reset.html) | file | n/a | A04 Links and password reset: 8 state sections |
| [a05-account-settings.html](a05-account-settings.html) | file | n/a | A05 Account settings: 9 state sections |
| [a06-delete-account.html](a06-delete-account.html) | file | n/a | A06 Delete account: 8 state sections |
| [a07-order-form.html](a07-order-form.html) | file | n/a | A07 Order form: 13 state sections |
| [a08-order-summary-and-price.html](a08-order-summary-and-price.html) | file | n/a | A08 Order summary and price: 9 state sections |
| [a09-free-preview.html](a09-free-preview.html) | file | n/a | A09 Free preview: 8 state sections |
| [a10-order-progress.html](a10-order-progress.html) | file | n/a | A10 Order progress: 11 state sections |
| [a11-my-library.html](a11-my-library.html) | file | n/a | A11 My Library: 8 state sections |
| [a12-book-page.html](a12-book-page.html) | file | n/a | A12 Book page: versions, downloads: 10 state sections |
| [a13-link-or-access-refused.html](a13-link-or-access-refused.html) | file | n/a | A13 Link or access refused: 7 state sections |
| [a14-editor.html](a14-editor.html) | file | n/a | A14 Editor: 9 state sections |
| [a15-image-swap.html](a15-image-swap.html) | file | n/a | A15 Image swap: 10 state sections |
| [a16-rewrite-with-ai.html](a16-rewrite-with-ai.html) | file | n/a | A16 Rewrite with AI: 9 state sections |
| [a17-check-with-ai.html](a17-check-with-ai.html) | file | n/a | A17 Check with AI and its report: 7 state sections |
| [a18-notices.html](a18-notices.html) | file | n/a | A18 Notices (in-app, email, SMS): 9 state sections |

No sub-folders. HTML files have no line limit; each has inline CSS only (no fonts, scripts, images or CDNs).

## State coverage

Every screen shows all six states as numbered sections (a state is either drawn or an explicit "Not applicable" card with the reason from `screens-part-a.md`). Extra sections show the screen's wizard pages, its phone view, and where asked, Urdu or Hindi. Across the 18 screens: 82 states drawn, 26 marked not applicable (total 108, which is 18 times 6).

| Screen | Name | States drawn | Not applicable | Sections on page |
|---|---|---|---|---|
| [A01](a01-public-home.html) | Public home, refused-topics list | 3 | empty, progress, fatal | 7 |
| [A02](a02-sign-up.html) | Sign up | 5 | fatal | 10 |
| [A03](a03-sign-in.html) | Sign in | 5 | fatal | 8 |
| [A04](a04-links-and-password-reset.html) | Links and password reset | 5 | fatal | 8 |
| [A05](a05-account-settings.html) | Account settings | 2 | empty, progress, recov, fatal | 9 |
| [A06](a06-delete-account.html) | Delete account | 5 | empty | 8 |
| [A07](a07-order-form.html) | Order form | 5 | fatal | 13 |
| [A08](a08-order-summary-and-price.html) | Order summary and price | 4 | empty, fatal | 9 |
| [A09](a09-free-preview.html) | Free preview | 3 | empty, progress, fatal | 8 |
| [A10](a10-order-progress.html) | Order progress | 5 | empty | 11 |
| [A11](a11-my-library.html) | My Library | 4 | recov, fatal | 8 |
| [A12](a12-book-page.html) | Book page: versions, downloads | 5 | empty | 10 |
| [A13](a13-link-or-access-refused.html) | Link or access refused | 2 | empty, loading, progress, success | 7 |
| [A14](a14-editor.html) | Editor | 6 | none | 9 |
| [A15](a15-image-swap.html) | Image swap | 5 | empty | 10 |
| [A16](a16-rewrite-with-ai.html) | Rewrite with AI | 6 | none | 9 |
| [A17](a17-check-with-ai.html) | Check with AI and its report | 6 | none | 7 |
| [A18](a18-notices.html) | Notices (in-app, email, SMS) | 6 | none | 9 |

Languages: A07 order form in Urdu (mirrored) and Hindi; A11 library in Urdu; A05 Urdu settings; A12 an Urdu book; A09 an Urdu book's preview; A14 Urdu editing. Right to left uses logical CSS properties and `dir="rtl"`; numbers and English stay left to right. Phone-only accounts are drawn on A05, A10, A16 and A18.

## Action checklist

All 133 actions of `screens-actions.md` whose screen is A01 to A18 (four absences included, F3.04, F7.11, F8.10 and F12.07: the screen shows no such control, and its row points at a screen where the control is missing). Each row links to the state section where it is drawn.

| Done | Id | Action | Screen | State |
|---|---|---|---|---|
| [x] | F1.01 | View the public pages, the refused-topics list | [A01](a01-public-home.html#s-success) | success |
| [x] | F1.02 | Be asked to sign up or in when trying to order | [A01](a01-public-home.html#s-recov) | recov |
| [x] | F1.03 | Switch language on public pages (nine offered) | [A01](a01-public-home.html#s-loading) | loading |
| [x] | F1.04 | Sign up with Google | [A02](a02-sign-up.html#s-empty) | empty |
| [x] | F1.05 | Sign up with email and a password of 8 or more | [A02](a02-sign-up.html#s-empty) | empty |
| [x] | F1.06 | Sign up with a phone number and SMS code (request the code) | [A02](a02-sign-up.html#s-code) | code |
| [x] | F1.07 | Sign up with an email link | [A02](a02-sign-up.html#s-code) | code |
| [x] | F1.08 | Pick the app language at sign-up (preselected) | [A02](a02-sign-up.html#s-lang) | lang |
| [x] | F1.09 | Told the address has an account: sign in or reset | [A02](a02-sign-up.html#s-recov) | recov |
| [x] | F1.10 | See a sign-up waiting for its verification link, ask a new one | [A02](a02-sign-up.html#s-progress) | progress |
| [x] | F1.11 | See free credits and balance on first landing | [A11](a11-my-library.html#s-empty) | empty |
| [x] | F1.12 | Sign up afresh after a deletion | [A02](a02-sign-up.html#s-again) | again |
| [x] | F1.13 | Sign in by any of the four methods | [A03](a03-sign-in.html#s-empty) | empty |
| [x] | F1.14 | Enter a code or open a sign-in link; get a new one if refused | [A03](a03-sign-in.html#s-recov) | recov |
| [x] | F1.15 | Wrong password: try again or reset | [A03](a03-sign-in.html#s-recov) | recov |
| [x] | F1.16 | See the 15-minute pause and the time left | [A03](a03-sign-in.html#s-recov) | recov |
| [x] | F1.17 | Return signed out after a cancelled Google sign-in | [A03](a03-sign-in.html#s-recov) | recov |
| [x] | F1.18 | See library and balance in the saved app language | [A11](a11-my-library.html#s-success) | success |
| [x] | F1.19 | Ask for a password reset link | [A04](a04-links-and-password-reset.html#s-empty) | empty |
| [x] | F1.20 | Set a new password of 8 or more | [A04](a04-links-and-password-reset.html#s-newpw) | newpw |
| [x] | F1.21 | Open a verification link; refused if old or used | [A04](a04-links-and-password-reset.html#s-recov) | recov |
| [x] | F1.22 | Change the app language when signed in | [A05](a05-account-settings.html#s-success) | success |
| [x] | F1.23 | Sign out (implied: f01 AC23 "signed out everywhere"; f07 AC5) | [A05](a05-account-settings.html#s-success) | success |
| [x] | F1.24 | Ask to delete the account; sign in again if over 10 minutes | [A06](a06-delete-account.html#s-recov) | recov |
| [x] | F1.25 | Read what is given up and kept (credits, plan, running work, announced debit, pending payment) | [A06](a06-delete-account.html#s-review) | review |
| [x] | F1.26 | Confirm the deletion | [A06](a06-delete-account.html#s-review) | review |
| [x] | F1.27 | Leave the deletion screen without confirming | [A06](a06-delete-account.html#s-review) | review |
| [x] | F1.28 | While waiting: watch work, download, cancel the deletion | [A06](a06-delete-account.html#s-progress) | progress |
| [x] | F1.29 | Receive the final message | [A18](a18-notices.html#s-catalogue) | catalogue |
| [x] | F1.30 | Sign in by email and password before the verification link is opened: refused with a message to open it | [A03](a03-sign-in.html#s-recov) | recov |
| [x] | F1.31 | Pick one of the nine languages on the sign-in screen; it re-shows at once | [A03](a03-sign-in.html#s-lang) | lang |
| [x] | F2.01 | Start a new book (signed in) | [A07](a07-order-form.html#s-empty) | empty |
| [x] | F2.02 | Enter topic, type, book language, tier, pages | [A07](a07-order-form.html#s-shape) | shape |
| [x] | F2.03 | See a page count outside 24 to the tier's maximum refused | [A07](a07-order-form.html#s-recov) | recov |
| [x] | F2.04 | Choose a reader level, or take the type's default | [A07](a07-order-form.html#s-shape) | shape |
| [x] | F2.05 | Choose MCQs, QnA, checklist, tips, worksheets | [A07](a07-order-form.html#s-extras) | extras |
| [x] | F2.06 | No checklist offered for a picture book; dropped on switching | [A07](a07-order-form.html#s-progress) | progress |
| [x] | F2.07 | Tick "medical, legal or financial" | [A07](a07-order-form.html#s-empty) | empty |
| [x] | F2.08 | Pick one preset image style, each with a sample | [A07](a07-order-form.html#s-pictures) | pictures |
| [x] | F2.09 | Add an upload with rights tick, "keep original", chapter or cover, or words on where | [A07](a07-order-form.html#s-pictures) | pictures |
| [x] | F2.10 | Told of a refused, unreadable, oversize or surplus upload | [A07](a07-order-form.html#s-recov) | recov |
| [x] | F2.11 | Told where uploads went or that one is unrestyled | [A18](a18-notices.html#s-catalogue) | catalogue |
| [x] | F2.12 | Told a topic is refused, with the reason and the list | [A07](a07-order-form.html#s-recov) | recov |
| [x] | F2.13 | Tick, or confirm "not sensitive", before paying | [A08](a08-order-summary-and-price.html#s-summary) | summary |
| [x] | F2.14 | See the price in credits and per book, in rupees or dollars | [A08](a08-order-summary-and-price.html#s-summary) | summary |
| [x] | F2.15 | Told an upload may print blurred; replace or go on | [A08](a08-order-summary-and-price.html#s-recov) | recov |
| [x] | F2.16 | Review the order and its book language before paying | [A08](a08-order-summary-and-price.html#s-summary) | summary |
| [x] | F2.17 | Ask for a free preview; see previews left | [A08](a08-order-summary-and-price.html#s-summary) | summary |
| [x] | F2.18 | View the preview: contents page and chapter 1 | [A09](a09-free-preview.html#s-success) | success |
| [x] | F2.19 | Wait, told "taking longer" after 5 minutes | [A09](a09-free-preview.html#s-loading) | loading |
| [x] | F2.20 | Told a preview failed, or none are left this month | [A09](a09-free-preview.html#s-recov) | recov |
| [x] | F2.21 | Told that changing a previewed order loses the preview | [A08](a08-order-summary-and-price.html#s-recov) | recov |
| [x] | F2.22 | Spend credits on the order | [A08](a08-order-summary-and-price.html#s-summary) | summary |
| [x] | F2.23 | Choose the per-book price (goes to the pay screen) | [A08](a08-order-summary-and-price.html#s-summary) | summary |
| [x] | F2.24 | Too few credits: offered a pack, the plan or the per-book price | [A08](a08-order-summary-and-price.html#s-recov) | recov |
| [x] | F2.25 | Payment failed: back to the order, fields kept | [A08](a08-order-summary-and-price.html#s-recov) | recov |
| [x] | F2.27 | Attach an upload to a chapter or the cover from the preview's contents | [A07](a07-order-form.html#s-attach) | attach |
| [x] | F2.28 | Order a listed free preview | [A11](a11-my-library.html#s-success) | success |
| [x] | F2.29 | While the book is being made, or after the order ended unmade and was returned (f03 AC14, AC15), see the accepted order's record: topic, type, language, tier, pages, extras, level, sensitive tick, preview kept, price paid; beside what was returned (f03 AC16) | [A10](a10-order-progress.html#s-progress) | progress |
| [x] | F2.29a | After delivery or a refund, see the same record on the book (every order has it: A10 while made or ended unmade, A12 after delivery or a refund of a delivered book) | [A12](a12-book-page.html#s-success) | success |
| [x] | F3.01 | Open the progress page: stages, counts | [A10](a10-order-progress.html#s-progress) | progress |
| [x] | F3.02 | See stages change within 10 seconds without reloading | [A10](a10-order-progress.html#s-progress) | progress |
| [x] | F3.03 | Leave, return, find the book "being made" with a link | [A11](a11-my-library.html#s-progress) | progress |
| [x] | F3.04 | No cancel, pause or change control; never asked anything (absence) | [A10](a10-order-progress.html#s-progress) | progress |
| [x] | F3.05 | After a preview, contents and chapter 1 show done | [A10](a10-order-progress.html#s-preview) | preview |
| [x] | F3.06 | See "attempt k of 4" after a failure | [A10](a10-order-progress.html#s-attempt) | attempt |
| [x] | F3.07 | See the "delayed" notice at 30 minutes | [A10](a10-order-progress.html#s-recov) | recov |
| [x] | F3.08 | See the failure: credits returned, or refund with bank time | [A10](a10-order-progress.html#s-fatal) | fatal |
| [x] | F3.09 | See the book ready, with its validator pass | [A10](a10-order-progress.html#s-success) | success |
| [x] | F3.10 | Receive the book-ready notice | [A18](a18-notices.html#s-success) | success |
| [x] | F3.11 | Told chapter 1 differs from the preview, and why | [A18](a18-notices.html#s-success) | success |
| [x] | F3.12 | Told a disclaimer page was added, and why | [A18](a18-notices.html#s-success) | success |
| [x] | F3.13 | Receive delayed, refunded, credits-returned notices | [A18](a18-notices.html#s-progress) | progress |
| [x] | F4.01 | See on a version that it passed the validator | [A12](a12-book-page.html#s-success) | success |
| [x] | F5.01 | Told an overflow in a fixed place, saved past it | [A14](a14-editor.html#s-recov) | recov |
| [x] | F6.01 | Move a placed upload to another image place | [A15](a15-image-swap.html#s-success) | success |
| [x] | F6.02 | Told before a swap that a retired model remakes every image | [A15](a15-image-swap.html#s-restyle) | restyle |
| [x] | F6.03 | Told a swap upload may print blurred | [A15](a15-image-swap.html#s-own) | own |
| [x] | F6.04 | Tick that the user owns or may use a swap upload; refused without it | [A15](a15-image-swap.html#s-recov) | recov |
| [x] | F7.01 | Choose a version to edit, to rewrite, to check, to fix | [A12](a12-book-page.html#s-success) | success |
| [x] | F7.02 | Open a version; see page count and N to N+2 | [A14](a14-editor.html#s-main) | main |
| [x] | F7.03 | Edit title, subtitle, author, with the length limit shown | [A14](a14-editor.html#s-main) | main |
| [x] | F7.04 | Edit chapter text, tips, worksheet, QnA, MCQs, checklist, back-cover description | [A14](a14-editor.html#s-main) | main |
| [x] | F7.05 | Save: a new version, no credits, no AI | [A14](a14-editor.html#s-success) | success |
| [x] | F7.06 | Be offered unsaved edits back; keep or discard | [A14](a14-editor.html#s-progress) | progress |
| [x] | F7.07 | Told a count outside N to N+2 cannot be saved | [A14](a14-editor.html#s-recov) | recov |
| [x] | F7.08 | See warnings; fix or save anyway | [A14](a14-editor.html#s-recov) | recov |
| [x] | F7.09 | Told which unshowable characters and where | [A14](a14-editor.html#s-recov) | recov |
| [x] | F7.10 | Warned of an English sentence in an Indian-language book | [A14](a14-editor.html#s-recov) | recov |
| [x] | F7.11 | See no layout, cover, section or disclaimer controls (absence) | [A14](a14-editor.html#s-main) | main |
| [x] | F7.12 | See the free-check result of the saved version | [A14](a14-editor.html#s-success) | success |
| [x] | F7.13 | Swap an image for an upload marked "keep original" | [A15](a15-image-swap.html#s-own) | own |
| [x] | F7.14 | Swap for a restyled upload: see the cost, confirm | [A15](a15-image-swap.html#s-restyle) | restyle |
| [x] | F7.15 | Make a new AI image from a description: cost, confirm | [A15](a15-image-swap.html#s-newai) | newai |
| [x] | F7.16 | Told an upload or description is refused | [A15](a15-image-swap.html#s-recov) | recov |
| [x] | F7.17 | Too few credits for a swap: offered a pack or the plan | [A15](a15-image-swap.html#s-recov) | recov |
| [x] | F7.18 | Told a swap is taking longer; failed: credits back | [A15](a15-image-swap.html#s-fatal) | fatal |
| [x] | F7.19 | Rewrite with AI: pick a part, write instructions, see cost, confirm | [A16](a16-rewrite-with-ai.html#s-empty) | empty |
| [x] | F7.20 | Wait and keep editing; told "taking longer" | [A16](a16-rewrite-with-ai.html#s-progress) | progress |
| [x] | F7.21 | See the rewrite's result, or credits returned | [A16](a16-rewrite-with-ai.html#s-success) | success |
| [x] | F7.22 | Too few credits: offered a pack or the plan | [A16](a16-rewrite-with-ai.html#s-recov) | recov |
| [x] | F7.23 | Told sensitive content was found and a disclaimer added | [A16](a16-rewrite-with-ai.html#s-success) | success |
| [x] | F7.24 | Check with AI: see cost, confirm | [A17](a17-check-with-ai.html#s-empty) | empty |
| [x] | F7.25 | Read the report; reopen it later | [A17](a17-check-with-ai.html#s-success) | success |
| [x] | F7.26 | See a check that found problems is not a failure; a failed one returns credits | [A17](a17-check-with-ai.html#s-fatal) | fatal |
| [x] | F7.27 | Refused another user's book | [A13](a13-link-or-access-refused.html#s-fatal) | fatal |
| [x] | F7.28 | Receive the done or credits-returned notice of a rewrite, check or paid swap | [A18](a18-notices.html#s-catalogue) | catalogue |
| [x] | F7.29 | Told a check is taking longer | [A17](a17-check-with-ai.html#s-loading) | loading |
| [x] | F8.01 | Open My Library: books, versions, what made each | [A11](a11-my-library.html#s-success) | success |
| [x] | F8.02 | See an order being made, with a link to progress | [A11](a11-my-library.html#s-progress) | progress |
| [x] | F8.03 | See refunded orders and refunded books (still downloadable) | [A11](a11-my-library.html#s-success) | success |
| [x] | F8.04 | See a free preview and download its screen PDF | [A11](a11-my-library.html#s-success) | success |
| [x] | F8.05 | Download a version as screen PDF, print interior, wrap cover or EPUB | [A12](a12-book-page.html#s-success) | success |
| [x] | F8.06 | Download with no credits or a paused plan | [A12](a12-book-page.html#s-success) | success |
| [x] | F8.07 | Choose KDP or IngramSpark for the wrap cover | [A12](a12-book-page.html#s-recov) | recov |
| [x] | F8.08 | Told a file is being made again; ready, or "not available yet" | [A12](a12-book-page.html#s-progress) | progress |
| [x] | F8.09 | Delete a whole book after confirming; refused while work runs | [A12](a12-book-page.html#s-delete) | delete |
| [x] | F8.10 | No way to delete one version (absence) | [A12](a12-book-page.html#s-success) | success |
| [x] | F8.11 | Open the terms saying the user owns the book | [A11](a11-my-library.html#s-success) | success |
| [x] | F8.12 | Expired link: download again; visitor: sign in | [A13](a13-link-or-access-refused.html#s-recov) | recov |
| [x] | F9.11 | Receive the notice 24 hours before a debit, with how to cancel | [A18](a18-notices.html#s-catalogue) | catalogue |
| [x] | F9.15 | Told a renewal failed and the plan is paused | [A18](a18-notices.html#s-recov) | recov |
| [x] | F9.18 | Told an extra payment took nothing, or was refunded, with bank time | [A18](a18-notices.html#s-catalogue) | catalogue |
| [x] | F10.09 | Receive fixed, delayed and failed notices | [A18](a18-notices.html#s-success) | success |
| [x] | F10.10 | Told in a fix's notice that every AI image and restyled upload was remade (retired image model) | [A18](a18-notices.html#s-catalogue) | catalogue |
| [x] | F11.20 | Order, rewrite or check on the admin's own account with no payment | [A08](a08-order-summary-and-price.html#s-admin) | admin |
| [x] | F12.01 | Public pages open in the browser's language, else English | [A01](a01-public-home.html#s-success) | success |
| [x] | F12.02 | Pick one of nine book languages, apart from the app language | [A07](a07-order-form.html#s-shape) | shape |
| [x] | F12.03 | Choose Urdu: every screen mirrored right to left | [A05](a05-account-settings.html#s-urdu) | urdu |
| [x] | F12.04 | Open an Urdu book mirrored, from the right; no change of book language | [A12](a12-book-page.html#s-urdu) | urdu |
| [x] | F12.05 | See titles in their own script in a library of mixed languages | [A11](a11-my-library.html#s-success) | success |
| [x] | F12.06 | Type rewrite instructions in any language | [A16](a16-rewrite-with-ai.html#s-typed) | typed |
| [x] | F12.07 | No way to change a book's language (absence) | [A12](a12-book-page.html#s-success) | success |

## How to open and read the mockups

- Open any `aNN-*.html` in a browser. The pills under the title jump to a state; the last pill lists the actions on that screen. Pages were rendered with headless Chrome and looked at.
- Screens link to each other (for example A08 "Use 18 credits" opens A10) so a reviewer can walk a path.
- Out of scope here: Part B screens (B05 payment, B08 fix request, admin), which the buttons "Pay for this book", "Buy a pack" and "Ask for a fix" hand on to.

## Choices the spec does not settle

- Product name "Book Workshop", all sample titles, prices (credits and rupees), previews left and page limits are made up for the mockup; the Standard tier's maximum is a sample ("150 pages", Phase 4 sets it).
- Order rail has five steps (Your idea, Price, Free preview, Making, Ready); the order form inside step 1 is four wizard pages (Topic, Shape, Extras, Pictures).
- "Ask for a fix" (A12), "Pay" and "Buy a pack" (A08 and others) point at Part B; no Part B screen is drawn here.
