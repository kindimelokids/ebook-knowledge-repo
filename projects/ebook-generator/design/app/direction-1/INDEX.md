# Direction 1, Calm studio: every screen, A01 to B20

> The static mockups of all 38 screens: Part A (account, order, progress, library, editor, languages; A01 to A18) and Part B (payments, fixes and refunds, admin; B01 to B20), with `tokens.md`.
> Part A by `p3-02-direction-1-user-screens`, Part B by `p3-05-direction-1-money-admin-screens`. **This direction is complete: every one of the 184 actions in `screens-actions.md` has a path (checked below).**

## INDEX
1. [The idea](#the-idea) - two sentences
2. [Files](#files) - every file and folder here, with line counts
3. [State coverage](#state-coverage) - six states per screen, and the extra views
4. [Urdu and Hindi](#urdu-and-hindi) - Part A's language views
5. [Action checklist](#action-checklist) - all 184 actions ticked, screen by screen, with the state that draws each
6. [Absences](#absences) - controls the spec says must not exist
7. [Choices the spec does not settle](#choices-the-spec-does-not-settle)

## The idea

Calm studio is editorial and book-first: generous white space on warm paper, a serif face for headings, book titles and the numbers that matter over a plain sans for the interface, one quiet green accent, and the book's own covers and pages drawn large. Navigation is a single top bar with no sidebar, so every screen reads like a page in a quiet reading room, not a control panel.

## Files

| Path | Kind | Lines | What it holds |
|---|---|---|---|
| [INDEX.md](INDEX.md) | file | 175 | this index |
| [sample.md](sample.md) | file | 176 | the sample sheet: the accounts, balances, prices, books, every payment, refund and credit movement, and the table that shows each figure agrees on every screen that shows it |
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
| [a16-rewrite-with-ai.html](a16-rewrite-with-ai.html) | HTML, 7 views | 248 | A16 Rewrite with AI |
| [a17-check-with-ai.html](a17-check-with-ai.html) | HTML, 7 views | 248 | A17 Check with AI and its report |
| [a18-notices.html](a18-notices.html) | HTML, 8 views | 248 | A18 Notices (in-app, email, SMS) |
| [b01-prices.html](b01-prices.html) | HTML, 7 views | 270 | B01 Prices |
| [b02-billing-country.html](b02-billing-country.html) | HTML, 6 views | 270 | B02 Billing country |
| [b03-credit-packs.html](b03-credit-packs.html) | HTML, 6 views | 270 | B03 Credit packs |
| [b04-monthly-plan.html](b04-monthly-plan.html) | HTML, 6 views | 270 | B04 Monthly plan |
| [b05-pay.html](b05-pay.html) | HTML, 8 views | 270 | B05 Pay |
| [b06-receipt.html](b06-receipt.html) | HTML, 7 views | 270 | B06 Receipt |
| [b07-billing-and-balance.html](b07-billing-and-balance.html) | HTML, 7 views | 270 | B07 Billing and balance |
| [b08-request-a-fix.html](b08-request-a-fix.html) | HTML, 6 views | 270 | B08 Request a fix |
| [b09-fix-progress-and-result.html](b09-fix-progress-and-result.html) | HTML, 7 views | 270 | B09 Fix progress and result |
| [b10-admin-gate.html](b10-admin-gate.html) | HTML, 6 views | 270 | B10 Admin gate |
| [b11-admin-home.html](b11-admin-home.html) | HTML, 6 views | 270 | B11 Admin home |
| [b12-admin-prices-packs-and-plan.html](b12-admin-prices-packs-and-plan.html) | HTML, 7 views | 270 | B12 Admin: prices, packs and plan |
| [b13-admin-settings.html](b13-admin-settings.html) | HTML, 6 views | 270 | B13 Admin: settings |
| [b14-admin-users-and-books.html](b14-admin-users-and-books.html) | HTML, 7 views | 270 | B14 Admin: users and books |
| [b15-admin-book.html](b15-admin-book.html) | HTML, 8 views | 270 | B15 Admin: one book |
| [b16-admin-payments-and-credits.html](b16-admin-payments-and-credits.html) | HTML, 6 views | 270 | B16 Admin: payments and credits |
| [b17-admin-costs.html](b17-admin-costs.html) | HTML, 7 views | 270 | B17 Admin: costs |
| [b18-admin-overdue-list.html](b18-admin-overdue-list.html) | HTML, 6 views | 270 | B18 Admin: overdue list |
| [b19-admin-findings-list.html](b19-admin-findings-list.html) | HTML, 6 views | 270 | B19 Admin: findings list |
| [b20-admin-disclaimer-wording.html](b20-admin-disclaimer-wording.html) | HTML, 7 views | 270 | B20 Admin: disclaimer wording |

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
| A12 Book page: versions, downloads | Loading, In progress, Recoverable error, Fatal error, Success | Empty | The same page if this order were refunded (illustration: the sample's refunded book is The Little Lantern); An Urdu book opens mirrored, from the right |
| A13 Link or access refused | Recoverable error, Fatal error | Empty, Loading, In progress, Success | none |
| A14 Editor | Empty, Loading, In progress, Recoverable error, Fatal error, Success | none | none |
| A15 Image swap | Loading, In progress, Recoverable error, Fatal error, Success | Empty | none |
| A16 Rewrite with AI | Empty, Loading, In progress, Recoverable error, Fatal error, Success | none | The admin's own account: no cost |
| A17 Check with AI and its report | Empty, Loading, In progress, Recoverable error, Fatal error, Success | none | The admin's own account: no cost |
| A18 Notices (in-app, email, SMS) | Empty, Loading, In progress, Recoverable error, Fatal error, Success | none | Catalogue: the book-ready message and its notes; Catalogue: every other message |
| B01 Prices | Loading, Success | Empty, In progress, Recoverable error, Fatal error | A signed-in user: one currency |
| B02 Billing country | Empty, Loading, Success | In progress, Recoverable error, Fatal error | none |
| B03 Credit packs | Empty, Loading, In progress, Recoverable error, Success | Fatal error | none |
| B04 Monthly plan | Empty, Loading, In progress, Recoverable error, Success | Fatal error | none |
| B05 Pay | Empty, Loading, In progress, Recoverable error, Success | Fatal error | Success for a pack; Success for a plan month (the phone-only account, which has no plan) |
| B06 Receipt | Loading, Success | Empty, In progress, Recoverable error, Fatal error | A book in another script, and a phone-only account |
| B07 Billing and balance | Empty, Loading, In progress, Success | Recoverable error, Fatal error | Variant: phone-only account |
| B08 Request a fix | Empty, Loading, In progress, Recoverable error, Success | Fatal error | none |
| B09 Fix progress and result | Loading, In progress, Fatal error, Success | Empty, Recoverable error | Variant: phone-only account, Hindi |
| B10 Admin gate | Loading, Recoverable error, Fatal error, Success | Empty, In progress | none |
| B11 Admin home | Empty, Loading, In progress, Success | Recoverable error, Fatal error | none |
| B12 Admin: prices, packs and plan | Loading, In progress, Recoverable error, Success | Empty, Fatal error | No pack on sale: add a pack |
| B13 Admin: settings | Empty, Loading, Recoverable error, Success | In progress, Fatal error | none |
| B14 Admin: users and books | Empty, Loading, Recoverable error, Success | In progress, Fatal error | The book list |
| B15 Admin: one book | Loading, In progress, Recoverable error, Fatal error, Success | Empty | Refund: asked to confirm; Refund of a book paid in credits, and of an old payment |
| B16 Admin: payments and credits | Empty, Loading, In progress, Success | Recoverable error, Fatal error | none |
| B17 Admin: costs | Empty, Loading, In progress, Success | Recoverable error, Fatal error | The admin's own book |
| B18 Admin: overdue list | Empty, Loading, In progress, Success | Recoverable error, Fatal error | none |
| B19 Admin: findings list | Empty, Loading, Success | In progress, Recoverable error, Fatal error | none |
| B20 Admin: disclaimer wording | Loading, In progress, Recoverable error, Success | Empty, Fatal error | Urdu wording: edited right to left, with its page shown mirrored |

## Urdu and Hindi

- [a07-order-form.html](a07-order-form.html) views 7 and 8: the order form with the app in Hindi, and with the app in Urdu (right to left, whole frame mirrored, side column on the left, numbers and `+91`-style runs kept left to right). The book language is a separate choice: English under the Hindi app, Urdu under the Urdu app.
- [a11-my-library.html](a11-my-library.html) view 7: the library in Urdu, mirrored, with an English, an Urdu and a Hindi title each in its own script and direction.
- Also in Urdu, beyond the card: an Urdu book's preview pages (A09) and book page (A12), opening from the right. Fonts: Noto Nastaliq Urdu and Kohinoor Devanagari, both system fonts.

## Action checklist

All 184 actions of `screens-actions.md`, Part A (133 on A01 to A18) and Part B (51 on B01 to B20), each ticked against its one screen. The number in brackets is the section of that screen's page that draws it (the numbers are the same as the jump links at the top of each page). A coverage script (kept with the author's working files, not a deliverable), run over this checkout, reads every row of `screens-actions.md` and fails unless the action's id is in the "Actions shown here" line of a state on its own screen's file: it reports 184 of 184 with a path and none missing.

| Screen and file | Actions ticked (state section) |
|---|---|
| A01 a01-public-home.html | [x] F1.01 (6); [x] F1.02 (4); [x] F1.03 (2,6); [x] F12.01 (6) |
| A02 a02-sign-up.html | [x] F1.04 (1,2); [x] F1.05 (1); [x] F1.06 (1,2); [x] F1.07 (1,2); [x] F1.08 (1); [x] F1.09 (4); [x] F1.10 (3,4); [x] F1.12 (6) |
| A03 a03-sign-in.html | [x] F1.13 (1,2,6); [x] F1.14 (3,4); [x] F1.15 (4); [x] F1.16 (4); [x] F1.17 (4); [x] F1.30 (4); [x] F1.31 (1) |
| A04 a04-links-and-password-reset.html | [x] F1.19 (1,3); [x] F1.20 (2,4,6); [x] F1.21 (2,4,6) |
| A05 a05-account-settings.html | [x] F1.22 (2,6,7); [x] F1.23 (6,7); [x] F12.03 (6) |
| A06 a06-delete-account.html | [x] F1.24 (4,7); [x] F1.25 (7,8); [x] F1.26 (2,7); [x] F1.27 (4,7); [x] F1.28 (3) |
| A07 a07-order-form.html | [x] F2.01 (1); [x] F2.02 (1,6); [x] F2.03 (4); [x] F2.04 (3); [x] F2.05 (3); [x] F2.06 (3); [x] F2.07 (3,6); [x] F2.08 (1); [x] F2.09 (3); [x] F2.10 (4); [x] F2.12 (2,4); [x] F2.27 (3); [x] F12.02 (7,8) |
| A08 a08-order-summary-and-price.html | [x] F2.13 (4,6); [x] F2.14 (2,6); [x] F2.15 (4); [x] F2.16 (6); [x] F2.17 (3,6); [x] F2.21 (4); [x] F2.22 (6,7); [x] F2.23 (6,7); [x] F2.24 (4); [x] F2.25 (4); [x] F11.20 (8) |
| A09 a09-free-preview.html | [x] F2.18 (7,8); [x] F2.19 (2,3); [x] F2.20 (5) |
| A10 a10-order-progress.html | [x] F2.29 (2); [x] F3.01 (2,3); [x] F3.02 (3); [x] F3.04 (3); [x] F3.05 (5); [x] F3.06 (4); [x] F3.07 (6); [x] F3.08 (7); [x] F3.09 (8) |
| A11 a11-my-library.html | [x] F1.11 (1); [x] F1.18 (6,7); [x] F2.28 (6); [x] F3.03 (3); [x] F8.01 (1,2,6); [x] F8.02 (3); [x] F8.03 (6); [x] F8.04 (6); [x] F8.11 (6); [x] F12.05 (6,7) |
| A12 a12-book-page.html | [x] F2.29a (6,7); [x] F4.01 (6); [x] F7.01 (6); [x] F8.05 (2,6); [x] F8.06 (6); [x] F8.07 (4); [x] F8.08 (3,5); [x] F8.09 (4,6); [x] F8.10 (6); [x] F12.04 (8); [x] F12.07 (8) |
| A13 a13-link-or-access-refused.html | [x] F7.27 (5); [x] F8.12 (4) |
| A14 a14-editor.html | [x] F5.01 (4); [x] F7.02 (2,3); [x] F7.03 (3,4); [x] F7.04 (1,3); [x] F7.05 (6); [x] F7.06 (3); [x] F7.07 (4); [x] F7.08 (4); [x] F7.09 (4); [x] F7.10 (4); [x] F7.11 (6); [x] F7.12 (6) |
| A15 a15-image-swap.html | [x] F6.01 (6); [x] F6.02 (6); [x] F6.03 (4); [x] F6.04 (4); [x] F7.13 (3); [x] F7.14 (6); [x] F7.15 (6); [x] F7.16 (4); [x] F7.17 (4); [x] F7.18 (2,5) |
| A16 a16-rewrite-with-ai.html | [x] F7.19 (1,2,3); [x] F7.20 (4); [x] F7.21 (6,7); [x] F7.22 (5); [x] F7.23 (7); [x] F12.06 (7) |
| A17 a17-check-with-ai.html | [x] F7.24 (1,2); [x] F7.25 (7); [x] F7.26 (6,7); [x] F7.29 (3,4) |
| A18 a18-notices.html | [x] F1.29 (8); [x] F2.11 (7); [x] F3.10 (6,7); [x] F3.11 (7); [x] F3.12 (7); [x] F3.13 (7); [x] F7.28 (6); [x] F9.11 (8); [x] F9.15 (8); [x] F9.18 (8); [x] F10.09 (8); [x] F10.10 (8) |
| B01 b01-prices.html | [x] F9.01 (2,6); [x] F9.03 (6,7) |
| B02 b02-billing-country.html | [x] F9.02 (1,2,6) |
| B03 b03-credit-packs.html | [x] F9.07 (1,2,3,4,6) |
| B04 b04-monthly-plan.html | [x] F9.09 (1,2,6); [x] F9.10 (3); [x] F9.12 (6); [x] F9.13 (3); [x] F9.14 (3,4); [x] F9.22 (3); [x] F9.23 (6) |
| B05 b05-pay.html | [x] F9.05 (1,2,6,7,8); [x] F9.16 (4); [x] F9.17 (3) |
| B06 b06-receipt.html | [x] F9.06 (2,6,7) |
| B07 b07-billing-and-balance.html | [x] F9.04 (6); [x] F9.08 (6); [x] F9.19 (6,7); [x] F9.20 (1,6); [x] F9.21 (2,3,6,7) |
| B08 b08-request-a-fix.html | [x] F12.08 (3); [x] F10.01 (2,3,6); [x] F10.02 (3); [x] F10.03 (1,4); [x] F10.08 (3) |
| B09 b09-fix-progress-and-result.html | [x] F10.04 (2,3); [x] F10.05 (3,7); [x] F10.06 (6); [x] F10.07 (5,7); [x] F10.11 (6) |
| B10 b10-admin-gate.html | [x] F11.01 (2,4,5) |
| B11 b11-admin-home.html | [x] F11.02 (1,2,3,6) |
| B12 b12-admin-prices-packs-and-plan.html | [x] F11.03 (2,3,4,6); [x] F11.04 (6,7); [x] F11.05 (3,4) |
| B13 b13-admin-settings.html | [x] F11.06 (1,2,4,6); [x] F11.07 (1,6) |
| B14 b14-admin-users-and-books.html | [x] F11.08 (1,2,6); [x] F11.09 (6); [x] F11.10 (4,6); [x] F11.21 (6,7) |
| B15 b15-admin-book.html | [x] F11.11 (2,6); [x] F11.12 (3,4,6); [x] F11.13 (3,4,6,7,8); [x] F11.14 (4,5,6) |
| B16 b16-admin-payments-and-credits.html | [x] F11.15 (1,2,3,6) |
| B17 b17-admin-costs.html | [x] F11.16 (1,2,3,6,7) |
| B18 b18-admin-overdue-list.html | [x] F8.13 (1,3); [x] F11.17 (1,2,3,6) |
| B19 b19-admin-findings-list.html | [x] F11.18 (1,2,6) |
| B20 b20-admin-disclaimer-wording.html | [x] F11.19 (2,3,4,6,7) |

## Absences

F9.04 (no control on B07 to change the billing country), F3.04 (no cancel, pause or change control on A10), F7.11 (no layout, cover, section or disclaimer controls in the editor), F8.10 (no delete on a single version), F12.07 (no control to change a book's language) are drawn as the absence: the screens show none of those controls and say so in a note. F2.26 is not used (`screens.md`).

## Choices the spec does not settle

- Product name: the wordmark reads "Folio", a placeholder, not a naming decision.
- Prices, credit costs, image-style names and the per-tier image allowance are sample figures (the admin sets them, f11).
- Page widths: one desktop width only; a phone layout is not drawn in this card.
- Part B sample figures: prices (Basic from ₹249 or $4, Standard ₹499 or $7 for 24 to 100 pages, Premium from ₹999 or $14), packs of 20, 60 and 150 credits, the plan at ₹799 or $10 for 40 credits a month, 5 user accounts (the admin's account is not one of them) and 12 books: 11 belonging to those users and one test book of the admin's own; B11, B14 and B17 all count them this way. All of them, with every account, book, payment and balance, are written once in [sample.md](sample.md), which also holds the check that each figure agrees on every screen that shows it. They are examples; the admin sets the real ones (f11), and the page ranges per tier are drawn from f02's "tier and page range".
- Bank time: money refunds say "3-5 working days at the payment provider, then 5-7 at the bank", f03 AC15's figures for Razorpay with the provider's name left out, because the payment provider is Phase 4's.
- Admin screens are drawn in English with the same top bar and one extra row of part links; one Urdu view (B20, the Urdu wording) is drawn, other admin screens mirror by the same logical properties.
- Where a screen has two views of one state (for example a delayed order and a failed one), the second is stacked under the first inside the same state section.
