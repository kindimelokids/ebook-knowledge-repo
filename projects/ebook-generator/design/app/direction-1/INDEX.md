# Direction 1, Calm studio: Part A screens

> The static mockups of screens A01 to A18 (account, order, progress, library, editor, languages), with `tokens.md`.
> Written by `p3-02-direction-1-user-screens`. Part B (payments, fixes, admin) is the second card of this direction.

## INDEX
1. [The idea](#the-idea) - two sentences
2. [Files](#files) - every file and folder here, with line counts
3. [State coverage](#state-coverage) - six states per screen, and the extra views
4. [Urdu and Hindi](#urdu-and-hindi) - AC4
5. [Action checklist](#action-checklist) - every Part A action ticked, with its file and state
6. [Absences](#absences) - controls the spec says must not exist
7. [Choices the spec does not settle](#choices-the-spec-does-not-settle)

## The idea

Calm studio is editorial and book-first: generous white space on warm paper, a serif face for headings, book titles and the numbers that matter over a plain sans for the interface, one quiet green accent, and the book's own covers and pages drawn large. Navigation is a single top bar with no sidebar, so every screen reads like a page in a quiet reading room, not a control panel.

## Files

| Path | Kind | Lines | What it holds |
|---|---|---|---|
| [INDEX.md](INDEX.md) | file | 228 | this index |
| [tokens.md](tokens.md) | file | 163 | every named colour, type size, spacing step, radius, elevation and size |
| [a01-public-home.html](a01-public-home.html) | HTML, 6 views | 248 | A01 Public home, refused-topics list |
| [a02-sign-up.html](a02-sign-up.html) | HTML, 6 views | 248 | A02 Sign up |
| [a03-sign-in.html](a03-sign-in.html) | HTML, 6 views | 248 | A03 Sign in |
| [a04-links-and-password-reset.html](a04-links-and-password-reset.html) | HTML, 6 views | 248 | A04 Links and password reset |
| [a05-account-settings.html](a05-account-settings.html) | HTML, 7 views | 248 | A05 Account settings |
| [a06-delete-account.html](a06-delete-account.html) | HTML, 8 views | 248 | A06 Delete account |
| [a07-order-form.html](a07-order-form.html) | HTML, 8 views | 248 | A07 Order form |
| [a08-order-summary-and-price.html](a08-order-summary-and-price.html) | HTML, 8 views | 248 | A08 Order summary and price |
| [a09-free-preview.html](a09-free-preview.html) | HTML, 8 views | 248 | A09 Free preview |
| [a10-order-progress.html](a10-order-progress.html) | HTML, 9 views | 248 | A10 Order progress |
| [a11-my-library.html](a11-my-library.html) | HTML, 7 views | 248 | A11 My Library |
| [a12-book-page.html](a12-book-page.html) | HTML, 8 views | 248 | A12 Book page: versions, downloads |
| [a13-link-or-access-refused.html](a13-link-or-access-refused.html) | HTML, 6 views | 248 | A13 Link or access refused |
| [a14-editor.html](a14-editor.html) | HTML, 6 views | 248 | A14 Editor |
| [a15-image-swap.html](a15-image-swap.html) | HTML, 6 views | 248 | A15 Image swap |
| [a16-rewrite-with-ai.html](a16-rewrite-with-ai.html) | HTML, 6 views | 248 | A16 Rewrite with AI |
| [a17-check-with-ai.html](a17-check-with-ai.html) | HTML, 6 views | 248 | A17 Check with AI and its report |
| [a18-notices.html](a18-notices.html) | HTML, 8 views | 248 | A18 Notices (in-app, email, SMS) |

There are no sub-folders. HTML files list their lines for interest; only the Markdown counts are checked. Each HTML file is self-contained (inline CSS, system fonts, no script, no image, no network) and shows its states as stacked sections with a row of jump links at the top.

## State coverage

Every screen shows the six states in the order of `screens-part-a.md`. A state the spec marks not applicable is drawn as a dashed card with the spec's reason, so none is left unspecified. Extra views are variants the spec names (phone-only, admin, Urdu, after a failure).

| Screen | Drawn | Not applicable (reason on the page) | Extra views |
|---|---|---|---|
| A01 Public home, refused-topics list | Loading, Recoverable error, Success | Empty, In progress, Fatal error | none |
| A02 Sign up | Empty, Loading, In progress, Recoverable error, Success | Fatal error | none |
| A03 Sign in | Empty, Loading, In progress, Recoverable error, Success | Fatal error | none |
| A04 Links and password reset | Empty, Loading, In progress, Recoverable error, Success | Fatal error | none |
| A05 Account settings | Loading, Success | Empty, In progress, Recoverable error, Fatal error | Variant: phone-only account |
| A06 Delete account | Loading, In progress, Recoverable error, Fatal error, Success | Empty | The deletion screen (what is given up and kept); Variant: phone-only account |
| A07 Order form | Empty, Loading, In progress, Recoverable error, Success | Fatal error | Hindi: the order form with the app in Hindi; Urdu: the order form, right to left and mirrored |
| A08 Order summary and price | Loading, In progress, Recoverable error, Success | Empty, Fatal error | After payment: the order is accepted; Variant: the admin's own order |
| A09 Free preview | Loading, Recoverable error, Success | Empty, In progress, Fatal error | Loading, after 5 minutes; An Urdu book: pages mirrored, opening from the right |
| A10 Order progress | Loading, In progress, Recoverable error, Fatal error, Success | Empty | In progress, after a failure: attempt 2 of 4; In progress, after a preview; Variant: phone-only account |
| A11 My Library | Empty, Loading, In progress, Success | Recoverable error, Fatal error | Urdu: the library, right to left and mirrored |
| A12 Book page: versions, downloads | Loading, In progress, Recoverable error, Fatal error, Success | Empty | A refunded book: the same record; An Urdu book opens mirrored, from the right |
| A13 Link or access refused | Recoverable error, Fatal error | Empty, Loading, In progress, Success | none |
| A14 Editor | Empty, Loading, In progress, Recoverable error, Fatal error, Success | none | none |
| A15 Image swap | Loading, In progress, Recoverable error, Fatal error, Success | Empty | none |
| A16 Rewrite with AI | Empty, Loading, In progress, Recoverable error, Fatal error, Success | none | none |
| A17 Check with AI and its report | Empty, Loading, In progress, Recoverable error, Fatal error, Success | none | none |
| A18 Notices (in-app, email, SMS) | Empty, Loading, In progress, Recoverable error, Fatal error, Success | none | Catalogue: the book-ready message and its notes; Catalogue: every other message |

## Urdu and Hindi

- [a07-order-form.html](a07-order-form.html) views 7 and 8: the order form with the app in Hindi, and with the app in Urdu (right to left, whole frame mirrored, side column on the left, numbers and `+91`-style runs kept left to right). The book language is a separate choice: English under the Hindi app, Urdu under the Urdu app.
- [a11-my-library.html](a11-my-library.html) view 7: the library in Urdu, mirrored, with an English, an Urdu and a Hindi title each in its own script and direction.
- Also in Urdu, beyond the card: an Urdu book's preview pages (A09) and book page (A12), opening from the right. Fonts: Noto Nastaliq Urdu and Kohinoor Devanagari, both system fonts.

## Action checklist

All 133 actions of `screens-actions.md` whose screen is in A01 to A18 (184 rows in all, F2.29a included; the other 51 are on Part B screens). The state column is the number of the section on the page that draws it. A script checks every row against the "Actions shown here" lines of its screen file.

| Done | Action | File | State |
|---|---|---|---|
| [x] | F1.01 View the public pages, the refused-topics list | a01 | 6 |
| [x] | F1.02 Be asked to sign up or in when trying to order | a01 | 4 |
| [x] | F1.03 Switch language on public pages (nine offered) | a01 | 2, 6 |
| [x] | F1.04 Sign up with Google | a02 | 1, 2 |
| [x] | F1.05 Sign up with email and a password of 8 or more | a02 | 1 |
| [x] | F1.06 Sign up with a phone number and SMS code (request the code) | a02 | 1, 2 |
| [x] | F1.07 Sign up with an email link | a02 | 1, 2 |
| [x] | F1.08 Pick the app language at sign-up (preselected) | a02 | 1 |
| [x] | F1.09 Told the address has an account: sign in or reset | a02 | 4 |
| [x] | F1.10 See a sign-up waiting for its verification link, ask a new one | a02 | 3, 4 |
| [x] | F1.11 See free credits and balance on first landing | a11 | 1 |
| [x] | F1.12 Sign up afresh after a deletion | a02 | 6 |
| [x] | F1.13 Sign in by any of the four methods | a03 | 1, 2, 6 |
| [x] | F1.14 Enter a code or open a sign-in link; get a new one if refused | a03 | 3, 4 |
| [x] | F1.15 Wrong password: try again or reset | a03 | 4 |
| [x] | F1.16 See the 15-minute pause and the time left | a03 | 4 |
| [x] | F1.17 Return signed out after a cancelled Google sign-in | a03 | 4 |
| [x] | F1.18 See library and balance in the saved app language | a11 | 6, 7 |
| [x] | F1.19 Ask for a password reset link | a04 | 1, 3 |
| [x] | F1.20 Set a new password of 8 or more | a04 | 2, 4, 6 |
| [x] | F1.21 Open a verification link; refused if old or used | a04 | 2, 4, 6 |
| [x] | F1.22 Change the app language when signed in | a05 | 2, 6, 7 |
| [x] | F1.23 Sign out (implied: f01 AC23 "signed out everywhere"; f07 AC5) | a05 | 6, 7 |
| [x] | F1.24 Ask to delete the account; sign in again if over 10 minutes | a06 | 4, 7 |
| [x] | F1.25 Read what is given up and kept (credits, plan, running work, announced | a06 | 7, 8 |
| [x] | F1.26 Confirm the deletion | a06 | 2, 7 |
| [x] | F1.27 Leave the deletion screen without confirming | a06 | 4, 7 |
| [x] | F1.28 While waiting: watch work, download, cancel the deletion | a06 | 3 |
| [x] | F1.29 Receive the final message | a18 | 8 |
| [x] | F1.30 Sign in by email and password before the verification link is opened:  | a03 | 4 |
| [x] | F1.31 Pick one of the nine languages on the sign-in screen; it re-shows at o | a03 | 1 |
| [x] | F2.01 Start a new book (signed in) | a07 | 1 |
| [x] | F2.02 Enter topic, type, book language, tier, pages | a07 | 1, 6 |
| [x] | F2.03 See a page count outside 24 to the tier's maximum refused | a07 | 4 |
| [x] | F2.04 Choose a reader level, or take the type's default | a07 | 3 |
| [x] | F2.05 Choose MCQs, QnA, checklist, tips, worksheets | a07 | 3 |
| [x] | F2.06 No checklist offered for a picture book; dropped on switching | a07 | 3 |
| [x] | F2.07 Tick "medical, legal or financial" | a07 | 3, 6 |
| [x] | F2.08 Pick one preset image style, each with a sample | a07 | 1 |
| [x] | F2.09 Add an upload with rights tick, "keep original", chapter or cover, or  | a07 | 3 |
| [x] | F2.10 Told of a refused, unreadable, oversize or surplus upload | a07 | 4 |
| [x] | F2.11 Told where uploads went or that one is unrestyled | a18 | 7 |
| [x] | F2.12 Told a topic is refused, with the reason and the list | a07 | 2, 4 |
| [x] | F2.13 Tick, or confirm "not sensitive", before paying | a08 | 4, 6 |
| [x] | F2.14 See the price in credits and per book, in rupees or dollars | a08 | 2, 6 |
| [x] | F2.15 Told an upload may print blurred; replace or go on | a08 | 4 |
| [x] | F2.16 Review the order and its book language before paying | a08 | 6 |
| [x] | F2.17 Ask for a free preview; see previews left | a08 | 3, 6 |
| [x] | F2.18 View the preview: contents page and chapter 1 | a09 | 7, 8 |
| [x] | F2.19 Wait, told "taking longer" after 5 minutes | a09 | 2, 3 |
| [x] | F2.20 Told a preview failed, or none are left this month | a09 | 5 |
| [x] | F2.21 Told that changing a previewed order loses the preview | a08 | 4 |
| [x] | F2.22 Spend credits on the order | a08 | 6, 7 |
| [x] | F2.23 Choose the per-book price (goes to the pay screen) | a08 | 6, 7 |
| [x] | F2.24 Too few credits: offered a pack, the plan or the per-book price | a08 | 4 |
| [x] | F2.25 Payment failed: back to the order, fields kept | a08 | 4 |
| [x] | F2.27 Attach an upload to a chapter or the cover from the preview's contents | a07 | 3 |
| [x] | F2.28 Order a listed free preview | a11 | 6 |
| [x] | F2.29 While the book is being made, or after the order ended unmade and was  | a10 | 2 |
| [x] | F2.29a After delivery or a refund, see the same record on the book (every ord | a12 | 6, 7 |
| [x] | F3.01 Open the progress page: stages, counts | a10 | 2, 3 |
| [x] | F3.02 See stages change within 10 seconds without reloading | a10 | 3 |
| [x] | F3.03 Leave, return, find the book "being made" with a link | a11 | 3 |
| [x] | F3.04 No cancel, pause or change control; never asked anything (absence) | a10 | 3 |
| [x] | F3.05 After a preview, contents and chapter 1 show done | a10 | 5 |
| [x] | F3.06 See "attempt k of 4" after a failure | a10 | 4 |
| [x] | F3.07 See the "delayed" notice at 30 minutes | a10 | 6 |
| [x] | F3.08 See the failure: credits returned, or refund with bank time | a10 | 7 |
| [x] | F3.09 See the book ready, with its validator pass | a10 | 8 |
| [x] | F3.10 Receive the book-ready notice | a18 | 6, 7 |
| [x] | F3.11 Told chapter 1 differs from the preview, and why | a18 | 7 |
| [x] | F3.12 Told a disclaimer page was added, and why | a18 | 7 |
| [x] | F3.13 Receive delayed, refunded, credits-returned notices | a18 | 7 |
| [x] | F4.01 See on a version that it passed the validator | a12 | 6 |
| [x] | F5.01 Told an overflow in a fixed place, saved past it | a14 | 4 |
| [x] | F6.01 Move a placed upload to another image place | a15 | 6 |
| [x] | F6.02 Told before a swap that a retired model remakes every image | a15 | 6 |
| [x] | F6.03 Told a swap upload may print blurred | a15 | 4 |
| [x] | F6.04 Tick that the user owns or may use a swap upload; refused without it | a15 | 4 |
| [x] | F7.01 Choose a version to edit, to rewrite, to check, to fix | a12 | 6 |
| [x] | F7.02 Open a version; see page count and N to N+2 | a14 | 2, 3 |
| [x] | F7.03 Edit title, subtitle, author, with the length limit shown | a14 | 3, 4 |
| [x] | F7.04 Edit chapter text, tips, worksheet, QnA, MCQs, checklist, back-cover d | a14 | 1, 3 |
| [x] | F7.05 Save: a new version, no credits, no AI | a14 | 6 |
| [x] | F7.06 Be offered unsaved edits back; keep or discard | a14 | 3 |
| [x] | F7.07 Told a count outside N to N+2 cannot be saved | a14 | 4 |
| [x] | F7.08 See warnings; fix or save anyway | a14 | 4 |
| [x] | F7.09 Told which unshowable characters and where | a14 | 4 |
| [x] | F7.10 Warned of an English sentence in an Indian-language book | a14 | 4 |
| [x] | F7.11 See no layout, cover, section or disclaimer controls (absence) | a14 | 6 |
| [x] | F7.12 See the free-check result of the saved version | a14 | 6 |
| [x] | F7.13 Swap an image for an upload marked "keep original" | a15 | 3 |
| [x] | F7.14 Swap for a restyled upload: see the cost, confirm | a15 | 6 |
| [x] | F7.15 Make a new AI image from a description: cost, confirm | a15 | 6 |
| [x] | F7.16 Told an upload or description is refused | a15 | 4 |
| [x] | F7.17 Too few credits for a swap: offered a pack or the plan | a15 | 4 |
| [x] | F7.18 Told a swap is taking longer; failed: credits back | a15 | 2, 5 |
| [x] | F7.19 Rewrite with AI: pick a part, write instructions, see cost, confirm | a16 | 1, 2 |
| [x] | F7.20 Wait and keep editing; told "taking longer" | a16 | 3 |
| [x] | F7.21 See the rewrite's result, or credits returned | a16 | 5, 6 |
| [x] | F7.22 Too few credits: offered a pack or the plan | a16 | 4 |
| [x] | F7.23 Told sensitive content was found and a disclaimer added | a16 | 6 |
| [x] | F7.24 Check with AI: see cost, confirm | a17 | 1 |
| [x] | F7.25 Read the report; reopen it later | a17 | 6 |
| [x] | F7.26 See a check that found problems is not a failure; a failed one returns | a17 | 5, 6 |
| [x] | F7.27 Refused another user's book | a13 | 5 |
| [x] | F7.28 Receive the done or credits-returned notice of a rewrite, check or pai | a18 | 6 |
| [x] | F7.29 Told a check is taking longer | a17 | 2, 3 |
| [x] | F8.01 Open My Library: books, versions, what made each | a11 | 1, 2, 6 |
| [x] | F8.02 See an order being made, with a link to progress | a11 | 3 |
| [x] | F8.03 See refunded orders and refunded books (still downloadable) | a11 | 6 |
| [x] | F8.04 See a free preview and download its screen PDF | a11 | 6 |
| [x] | F8.05 Download a version as screen PDF, print interior, wrap cover or EPUB | a12 | 2, 6 |
| [x] | F8.06 Download with no credits or a paused plan | a12 | 6 |
| [x] | F8.07 Choose KDP or IngramSpark for the wrap cover | a12 | 4 |
| [x] | F8.08 Told a file is being made again; ready, or "not available yet" | a12 | 3, 5 |
| [x] | F8.09 Delete a whole book after confirming; refused while work runs | a12 | 4, 6 |
| [x] | F8.10 No way to delete one version (absence) | a12 | 6 |
| [x] | F8.11 Open the terms saying the user owns the book | a11 | 6 |
| [x] | F8.12 Expired link: download again; visitor: sign in | a13 | 4 |
| [x] | F12.01 Public pages open in the browser's language, else English | a01 | 6 |
| [x] | F12.02 Pick one of nine book languages, apart from the app language | a07 | 7, 8 |
| [x] | F12.03 Choose Urdu: every screen mirrored right to left | a05 | 6 |
| [x] | F12.04 Open an Urdu book mirrored, from the right; no change of book language | a12 | 8 |
| [x] | F12.05 See titles in their own script in a library of mixed languages | a11 | 6, 7 |
| [x] | F12.06 Type rewrite instructions in any language | a16 | 6 |
| [x] | F12.07 No way to change a book's language (absence) | a12 | 8 |
| [x] | F9.11 Receive the notice 24 hours before a debit, with how to cancel | a18 | 8 |
| [x] | F9.15 Told a renewal failed and the plan is paused | a18 | 8 |
| [x] | F9.18 Told an extra payment took nothing, or was refunded, with bank time | a18 | 8 |
| [x] | F10.09 Receive fixed, delayed and failed notices | a18 | 8 |
| [x] | F10.10 Told in a fix's notice that every AI image and restyled upload was rem | a18 | 8 |
| [x] | F11.20 Order, rewrite or check on the admin's own account with no payment | a08 | 8 |

File column: the screen id, i.e. the file `aNN-*.html` above.

## Absences

F3.04 (no cancel, pause or change control on A10), F7.11 (no layout, cover, section or disclaimer controls in the editor), F8.10 (no delete on a single version), F12.07 (no control to change a book's language) are drawn as the absence: the screens show none of those controls and say so in a note. F2.26 is not used (`screens.md`).

## Choices the spec does not settle

- Product name: the wordmark reads "Folio", a placeholder, not a naming decision.
- Prices, credit costs, image-style names and the per-tier image allowance are sample figures (the admin sets them, f11).
- Page widths: one desktop width only; a phone layout is not drawn in this card.
- Where a screen has two views of one state (for example a delayed order and a failed one), the second is stacked under the first inside the same state section.
