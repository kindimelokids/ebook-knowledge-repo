# Screens — every screen, every user action, every state

> The list the three direction cards draw and a reviewer walks. Behaviour comes from the signed-off spec
> (`specs/SPEC.md`, `GLOSSARY.md`, `features/feature-01` to `feature-12`); nothing here is new behaviour.
> Written by `p3-01-screen-inventory`, 2026-12-23. Each source reads `f07 AC12` = feature-07, criterion 12.

## INDEX
1. [Cross-cutting rules](#cross-cutting-rules) — states, Urdu, phone-only, roles; read first
2. [Screen register](#screen-register) — the 38 screens, Part A and Part B
3. [Actions](#actions) — every user action, its source, its one screen (the checklist to tick)
4. [Not screens](#not-screens) — spec items that need no screen
5. Per-screen detail with the six states: [screens-part-a.md](screens-part-a.md) (A01–A18), [screens-part-b.md](screens-part-b.md) (B01–B20)

## Cross-cutting rules

- **Six states.** Every screen names empty, loading, in progress, recoverable error, fatal error and success; one that
  cannot occur says "not applicable" and why. The spec's own tables use the same six (e.g. f03 States table).
- **Urdu (f12 AC8, AC17).** Every screen in the app language Urdu reads right to left, is right-aligned and has its
  layout mirrored; numbers and English words inside an Urdu line keep their left-to-right order; digits are 0–9 in all
  nine languages (AC9). The screen's language is the app language; a book's own text and titles show in the book's own
  script and direction whatever the app language (AC7). An Urdu book is a mirrored template that opens from the right.
- **Phone-only account (f01 AC17).** An account made by phone code has no email and no password: each message that
  others get by email arrives by SMS in the user's language, besides the in-app notice; email-link and password
  methods are not offered to it, and it is never merged with an email account (f01 AC9).
- **Roles.** Visitor: A01, A02, A03, A04, B01, A13. User: Part A and Part B screens B01–B09. Admin: everything a user
  has, plus B10–B20; the admin's own orders, rewrites and checks cost no credits (f11 AC19).
- **Two languages.** The app language (account setting, A05) and a book's language (chosen once on A07, never changed,
  f12 AC16) are separate; any screen can show both.
- **Shared parts** every direction draws once and reuses: the nine-language picker; the balance (allowance apart from
  never-expiring credits); the cost-and-confirm step for every paid AI action (f07 AC33); the "taking longer" notice at
  5 minutes (f07 AC35) and the "delayed" notice at 30 (f03 AC12); the refusal-with-reason message; the notice list.
- **Part A and Part B** is the split of the direction cards: Part A is F1–F8 and F12 (p3-02 to p3-04), Part B is F9–F11
  (p3-05 to p3-07). Screens meeting at the border: A08 hands a payment to B05; B05 returns to A08 or A10; the fix path
  starts from A12 and runs on B08 and B09.

## Screen register

| Id | Screen | Who | Flows | Detail |
|---|---|---|---|---|
| A01 | Public home, refused-topics list | visitor | F1, F12 | [part A](screens-part-a.md#a01-public-home) |
| A02 | Sign up | visitor | F1, F12 | [part A](screens-part-a.md#a02-sign-up) |
| A03 | Sign in | visitor | F1 | [part A](screens-part-a.md#a03-sign-in) |
| A04 | Links and password reset | visitor | F1 | [part A](screens-part-a.md#a04-links-and-password-reset) |
| A05 | Account settings | user | F1, F12 | [part A](screens-part-a.md#a05-account-settings) |
| A06 | Delete account | user | F1 | [part A](screens-part-a.md#a06-delete-account) |
| A07 | Order form | user | F2, F6, F12 | [part A](screens-part-a.md#a07-order-form) |
| A08 | Order summary and price | user | F2 | [part A](screens-part-a.md#a08-order-summary-and-price) |
| A09 | Free preview | user | F2 | [part A](screens-part-a.md#a09-free-preview) |
| A10 | Order progress | user | F3, F4 | [part A](screens-part-a.md#a10-order-progress) |
| A11 | My Library | user | F8, F3 | [part A](screens-part-a.md#a11-my-library) |
| A12 | Book page: versions, downloads | user | F8, F4 | [part A](screens-part-a.md#a12-book-page) |
| A13 | Link or access refused | any | F8, F7 | [part A](screens-part-a.md#a13-link-or-access-refused) |
| A14 | Editor | user | F7, F5, F12 | [part A](screens-part-a.md#a14-editor) |
| A15 | Image swap | user | F7, F6 | [part A](screens-part-a.md#a15-image-swap) |
| A16 | Rewrite with AI | user | F7 | [part A](screens-part-a.md#a16-rewrite-with-ai) |
| A17 | Check with AI and its report | user | F7 | [part A](screens-part-a.md#a17-check-with-ai-and-its-report) |
| A18 | Notices (in-app, email, SMS) | user | F1, F3, F7, F9, F10 | [part A](screens-part-a.md#a18-notices-in-app-email-and-sms) |
| B01 | Prices | visitor, user | F9 | [part B](screens-part-b.md#b01-prices) |
| B02 | Billing country | user | F9 | [part B](screens-part-b.md#b02-billing-country) |
| B03 | Credit packs | user | F9 | [part B](screens-part-b.md#b03-credit-packs) |
| B04 | Monthly plan | user | F9 | [part B](screens-part-b.md#b04-monthly-plan) |
| B05 | Pay | user | F9 | [part B](screens-part-b.md#b05-pay) |
| B06 | Receipt | user | F9 | [part B](screens-part-b.md#b06-receipt) |
| B07 | Billing and balance | user | F9 | [part B](screens-part-b.md#b07-billing-and-balance) |
| B08 | Request a fix | user | F10 | [part B](screens-part-b.md#b08-request-a-fix) |
| B09 | Fix progress and result | user | F10 | [part B](screens-part-b.md#b09-fix-progress-and-result) |
| B10 | Admin gate | any | F11 | [part B](screens-part-b.md#b10-admin-gate) |
| B11 | Admin home | admin | F11 | [part B](screens-part-b.md#b11-admin-home) |
| B12 | Admin prices, packs, plan | admin | F11 | [part B](screens-part-b.md#b12-admin-prices-packs-and-plan) |
| B13 | Admin settings: free credits, image styles | admin | F11 | [part B](screens-part-b.md#b13-admin-settings) |
| B14 | Admin users | admin | F11 | [part B](screens-part-b.md#b14-admin-users) |
| B15 | Admin book | admin | F11 | [part B](screens-part-b.md#b15-admin-book) |
| B16 | Admin payments and credits | admin | F11 | [part B](screens-part-b.md#b16-admin-payments-and-credits) |
| B17 | Admin costs | admin | F11 | [part B](screens-part-b.md#b17-admin-costs) |
| B18 | Admin overdue list | admin | F11 | [part B](screens-part-b.md#b18-admin-overdue-list) |
| B19 | Admin findings list | admin | F11 | [part B](screens-part-b.md#b19-admin-findings-list) |
| B20 | Admin disclaimer wording | admin | F11, F12 | [part B](screens-part-b.md#b20-admin-disclaimer-wording) |

## Actions

Ids run F`flow`.`n`. A row marked (absence) is a control the spec says must not exist; the screen shows none.

### F1 — Accounts (SPEC F1, f01)

| Id | Action | Source | Screen |
|---|---|---|---|
| F1.01 | View the public pages, the refused-topics list | f01 AC1 | A01 |
| F1.02 | Be asked to sign up or in when trying to order | f01 AC1; f02 AC2 | A01 |
| F1.03 | Switch language on public pages (nine offered) | f01 AC2; f12 AC2 | A01 |
| F1.04 | Sign up with Google | f01 AC3 | A02 |
| F1.05 | Sign up with email and a password of 8 or more | f01 AC3, AC5 | A02 |
| F1.06 | Sign up with a phone number and SMS code (request the code) | f01 AC8 | A02 |
| F1.07 | Sign up with an email link | f01 AC3 | A02 |
| F1.08 | Pick the app language at sign-up (preselected) | f01 AC2, AC3; f12 AC3 | A02 |
| F1.09 | Told the address has an account: sign in or reset | f01 AC9, AC10 | A02 |
| F1.10 | See a sign-up waiting for its verification link, ask a new one | f01 AC6, AC7, AC31 | A02 |
| F1.11 | See free credits and balance on first landing | f01 AC3, AC4 | A11 |
| F1.12 | Sign up afresh after a deletion | f01 AC29 | A02 |
| F1.13 | Sign in by any of the four methods | f01 AC11 | A03 |
| F1.14 | Enter a code or open a sign-in link; get a new one if refused | f01 AC13 | A03 |
| F1.15 | Wrong password: try again or reset | f01 AC12 | A03 |
| F1.16 | See the 15-minute pause and the time left | f01 AC15 | A03 |
| F1.17 | Return signed out after a cancelled Google sign-in | f01 AC16 | A03 |
| F1.18 | See library and balance in the saved app language | f01 AC11 | A11 |
| F1.19 | Ask for a password reset link | f01 AC14 | A04 |
| F1.20 | Set a new password of 8 or more | f01 AC14 | A04 |
| F1.21 | Open a verification link; refused if old or used | f01 AC6, AC7 | A04 |
| F1.22 | Change the app language when signed in | f12 AC4 | A05 |
| F1.23 | Sign out (implied: f01 AC23 "signed out everywhere"; f07 AC5) | f01 AC23 | A05 |
| F1.24 | Ask to delete the account; sign in again if over 10 minutes | f01 AC18 | A06 |
| F1.25 | Read what is given up and kept (credits, plan, running work, announced debit, pending payment) | f01 AC19, AC22, AC22a | A06 |
| F1.26 | Confirm the deletion | f01 AC21, AC23, AC24 | A06 |
| F1.27 | Leave the deletion screen without confirming | f01 AC20 | A06 |
| F1.28 | While waiting: watch work, download, cancel the deletion | f01 AC25, AC27 | A06 |
| F1.29 | Receive the final message | f01 AC28 | A18 |

### F2 — Order (SPEC F2, f02, f06 on the order form)

| Id | Action | Source | Screen |
|---|---|---|---|
| F2.01 | Start a new book (signed in) | f02 AC1 | A07 |
| F2.02 | Enter topic, type, book language, tier, pages | f02 AC1, AC3, AC4 | A07 |
| F2.03 | See a page count outside 24 to the tier's maximum refused | f02 AC5 | A07 |
| F2.04 | Choose a reader level, or take the type's default | f02 AC6, AC8 | A07 |
| F2.05 | Choose MCQs, QnA, checklist, tips, worksheets | f02 AC6 | A07 |
| F2.06 | No checklist offered for a picture book; dropped on switching | f02 AC7 | A07 |
| F2.07 | Tick "medical, legal or financial" | f02 AC6, AC12 | A07 |
| F2.08 | Pick one preset image style, each with a sample | f06 AC1 | A07 |
| F2.09 | Add an upload with rights tick, "keep original", chapter or cover, or words on where | f06 AC10, AC15, AC16, AC18, AC19 | A07 |
| F2.10 | Told of a refused, unreadable, oversize or surplus upload | f02 AC9; f06 AC9, AC12, AC13 | A07 |
| F2.11 | Told where uploads went or that one is unrestyled | f06 AC16, AC17, AC22 | A18 |
| F2.12 | Told a topic is refused, with the reason and the list | f02 AC10 | A07 |
| F2.13 | Tick, or confirm "not sensitive", before paying | f02 AC11, AC13 | A08 |
| F2.14 | See the price in credits and per book, in rupees or dollars | f02 AC14–AC17; f12 AC12 | A08 |
| F2.15 | Told an upload may print blurred; replace or go on | f06 AC14 | A08 |
| F2.16 | Review the order, its book language and recorded choices | f12 AC11; f02 AC29 | A08 |
| F2.17 | Ask for a free preview; see previews left | f02 AC18 | A08 |
| F2.18 | View the preview: contents page and chapter 1 | f02 AC18, AC22 | A09 |
| F2.19 | Wait, told "taking longer" after 5 minutes | f02 AC20 | A09 |
| F2.20 | Told a preview failed, or none are left this month | f02 AC19, AC21 | A09 |
| F2.21 | Told that changing a previewed order loses the preview | f02 AC24 | A08 |
| F2.22 | Spend credits on the order | f02 AC25 | A08 |
| F2.23 | Choose the per-book price (goes to the pay screen) | f02 AC26 | A08 |
| F2.24 | Too few credits: offered a pack, the plan or the per-book price | f02 AC27 | A08 |
| F2.25 | Payment failed: back to the order, fields kept | f02 AC28 | A08 |
| F2.27 | Attach an upload to a chapter or the cover from the preview's contents | f06 AC15 | A07 |
| F2.28 | Order a listed free preview | f08 AC5 | A11 |

### F3 to F6 — Progress, validator, templates, images (SPEC F3–F6)

| Id | Action | Source | Screen |
|---|---|---|---|
| F3.01 | Open the progress page: stages, counts | f03 AC1 | A10 |
| F3.02 | See stages change within 10 seconds without reloading | f03 AC2 | A10 |
| F3.03 | Leave, return, find the book "being made" with a link | f03 AC3 | A11 |
| F3.04 | No cancel, pause or change control; never asked anything (absence) | f03 AC4 | A10 |
| F3.05 | After a preview, contents and chapter 1 show done | f03 AC5 | A10 |
| F3.06 | See "attempt k of 4" after a failure | f03 AC11 | A10 |
| F3.07 | See the "delayed" notice at 30 minutes | f03 AC12 | A10 |
| F3.08 | See the failure: credits returned, or refund with bank time | f03 AC14–AC17 | A10 |
| F3.09 | See the book ready, with its validator pass | f03 AC6, AC7; f04 AC28 | A10 |
| F3.10 | Receive the book-ready notice | f03 AC8 | A18 |
| F3.11 | Told chapter 1 differs from the preview, and why | f03 AC10; f02 AC23 | A18 |
| F3.12 | Told a disclaimer page was added, and why | f04 AC24 | A18 |
| F3.13 | Receive delayed, refunded, credits-returned notices | f03 AC12, AC14, AC15 | A18 |
| F4.01 | See on a version that it passed the validator | f04 AC28 | A12 |
| F5.01 | Told an overflow in a fixed place, saved past it | f05 AC30 | A14 |
| F6.01 | Move a placed upload to another image place | f06 AC35 | A15 |
| F6.02 | Told before a swap that a retired model remakes every image | f06 AC36; f07 AC25a | A15 |
| F6.03 | Told a swap upload may print blurred | f06 AC14, AC30 | A15 |

### F7 — Editor (SPEC F7, f07; f12 on editing)

| Id | Action | Source | Screen |
|---|---|---|---|
| F7.01 | Choose a version to edit, to rewrite, to check, to fix | f07 AC1, AC4 | A12 |
| F7.02 | Open a version; see page count and N to N+2 | f07 AC1, AC11 | A14 |
| F7.03 | Edit title, subtitle, author, with the length limit shown | f07 AC7, AC9 | A14 |
| F7.04 | Edit chapter text, tips, worksheet, QnA, MCQs, checklist, back-cover description | f07 AC7 | A14 |
| F7.05 | Save: a new version, no credits, no AI | f07 AC2, AC3, AC10 | A14 |
| F7.06 | Be offered unsaved edits back; keep or discard | f07 AC5 | A14 |
| F7.07 | Told a count outside N to N+2 cannot be saved | f07 AC12 | A14 |
| F7.08 | See warnings; fix or save anyway | f07 AC13 | A14 |
| F7.09 | Told which unshowable characters and where | f12 AC23 | A14 |
| F7.10 | Warned of an English sentence in an Indian-language book | f12 AC24 | A14 |
| F7.11 | See no layout, cover, section or disclaimer controls (absence) | f07 AC8, AC15 | A14 |
| F7.12 | See the free-check result of the saved version | f07 AC14 | A14 |
| F7.13 | Swap an image for an upload marked "keep original" | f07 AC23 | A15 |
| F7.14 | Swap for a restyled upload: see the cost, confirm | f07 AC24, AC33 | A15 |
| F7.15 | Make a new AI image from a description: cost, confirm | f07 AC25, AC33 | A15 |
| F7.16 | Told an upload or description is refused | f07 AC26, AC27 | A15 |
| F7.17 | Too few credits for a swap: offered a pack or the plan | f06 AC34 | A15 |
| F7.18 | Told a swap is taking longer; failed: credits back | f06 AC32, AC33 | A15 |
| F7.19 | Rewrite with AI: pick a part, write instructions, see cost, confirm | f07 AC16, AC33 | A16 |
| F7.20 | Wait and keep editing; told "taking longer" | f07 AC19, AC35 | A16 |
| F7.21 | See the rewrite's result, or credits returned | f07 AC18, AC36, AC37 | A16 |
| F7.22 | Too few credits: offered a pack or the plan | f07 AC34 | A16 |
| F7.23 | Told sensitive content was found and a disclaimer added | f07 AC20 | A16 |
| F7.24 | Check with AI: see cost, confirm | f07 AC29, AC33 | A17 |
| F7.25 | Read the report; reopen it later | f07 AC29–AC31 | A17 |
| F7.26 | See a check that found problems is not a failure; a failed one returns credits | f07 AC32, AC36 | A17 |
| F7.27 | Refused another user's book | f07 AC6 | A13 |
| F7.28 | Receive the done or credits-returned notice | f07 AC37 | A18 |
| F7.29 | Told a check is taking longer | f07 AC35 | A17 |

### F8 and F12 — Library, downloads, languages (SPEC F8, F12; f08, f12)

| Id | Action | Source | Screen |
|---|---|---|---|
| F8.01 | Open My Library: books, versions, what made each | f08 AC1 | A11 |
| F8.02 | See an order being made, with a link to progress | f08 AC3 | A11 |
| F8.03 | See refunded orders and refunded books (still downloadable) | f08 AC4, AC6 | A11 |
| F8.04 | See a free preview and download its screen PDF | f08 AC5 | A11 |
| F8.05 | Download a version as screen PDF, print interior, wrap cover or EPUB | f08 AC7 | A12 |
| F8.06 | Download with no credits or a paused plan | f08 AC8 | A12 |
| F8.07 | Choose KDP or IngramSpark for the wrap cover | f08 AC19, AC20 | A12 |
| F8.08 | Told a file is being made again; ready, or "not available yet" | f08 AC22, AC23 | A12 |
| F8.09 | Delete a whole book after confirming; refused while work runs | f08 AC24, AC26, AC27 | A12 |
| F8.10 | No way to delete one version (absence) | f08 AC25 | A12 |
| F8.11 | Open the terms saying the user owns the book | f08 AC21 | A11 |
| F8.12 | Expired link: download again; visitor: sign in | f08 AC10–AC12 | A13 |
| F8.13 | Admin: see each version and format whose remade file was not ready at 30 minutes | f08 AC23 | B18 |
| F12.01 | Public pages open in the browser's language, else English | f12 AC1 | A01 |
| F12.02 | Pick one of nine book languages, apart from the app language | f12 AC11, AC13 | A07 |
| F12.03 | Choose Urdu: every screen mirrored right to left | f12 AC8 | A05 |
| F12.04 | Open an Urdu book mirrored, from the right; no change of book language | f12 AC17 | A12 |
| F12.05 | See titles in their own script in a library of mixed languages | f12 AC7 | A11 |
| F12.06 | Type rewrite instructions in any language | f12 AC13 | A16 |
| F12.07 | No way to change a book's language (absence) | f12 AC16 | A12 |
| F12.08 | Type a fix request in any language | f12 AC13 | B08 |

### F9 — Payments (SPEC F9, f09)

| Id | Action | Source | Screen |
|---|---|---|---|
| F9.01 | View prices in rupees and dollars | f09 AC1 | B01 |
| F9.02 | Pick the billing country once | f09 AC2 | B02 |
| F9.03 | See prices in the user's own currency | f09 AC2, AC3; f12 AC10 | B01 |
| F9.04 | See the billing country with no way to change it (absence) | f09 AC3 | B07 |
| F9.05 | Pay for a book; amount equals the amount shown | f09 AC4, AC5 | B05 |
| F9.06 | See and receive a receipt | f09 AC6 | B06 |
| F9.07 | Buy a credit pack | f09 AC7 | B03 |
| F9.08 | See that pack credits never expire | f09 AC8 | B07 |
| F9.09 | Subscribe, registering the method with extra authentication | f09 AC9, AC10 | B04 |
| F9.10 | See the plan's state and its renewal or end date | f09 AC11, AC12 | B04 |
| F9.11 | Receive the notice 24 hours before a debit, with how to cancel | f09 AC14 | A18 |
| F9.12 | Cancel the plan after seeing its end date and "nothing refunded" | f09 AC17 | B04 |
| F9.13 | Undo a cancel | f09 AC18 | B04 |
| F9.14 | Plan paused: pay now or change the method | f09 AC23–AC25 | B04 |
| F9.15 | Told a renewal failed and the plan is paused | f09 AC23 | A18 |
| F9.16 | Payment failed or cancelled: reason, try again | f09 AC20 | B05 |
| F9.17 | Payment pending: see "pending", pay again | f09 AC21 | B05 |
| F9.18 | Told an extra payment took nothing, or was refunded, with bank time | f09 AC20, AC22, AC29 | A18 |
| F9.19 | See a saved card's last four digits and issuer only | f09 AC27 | B07 |
| F9.20 | See allowance apart from never-expiring credits; allowance spent first | f09 AC13, AC15, AC16 | B07 |
| F9.21 | See payments and receipts | f09 AC6 | B07 |
| F9.22 | Cancel a paused plan | f09 AC26 | B04 |
| F9.23 | See own plan terms kept after an admin change | f09 AC19 | B04 |

### F10 — Fixes and F11 — Admin (SPEC F10, F11; f10, f11)

| Id | Action | Source | Screen |
|---|---|---|---|
| F10.01 | Ask for a fix of a version, saying what is wrong | f10 AC1, AC6 | B08 |
| F10.02 | After 7 days, choose parts with open rewrite windows | f10 AC2, AC3, AC5 | B08 |
| F10.03 | See why a request is refused (ended, no window, empty, running, 3 used, refunded) | f10 AC4–AC8, AC24, AC28 | B08 |
| F10.04 | See the running fix, the time asked, "within 24 hours" | f10 AC7, AC18 | B09 |
| F10.05 | Told a fix is delayed at 30 minutes | f10 AC19 | B09 |
| F10.06 | See the fixed version; ask again if still wrong | f10 AC14, AC16 | B09 |
| F10.07 | See a failed fix: credits or refund returned, with bank time | f10 AC20–AC27 | B09 |
| F10.08 | See each window's end time | f10 AC4, AC5 | B08 |
| F10.09 | Receive fixed, delayed and failed notices | f10 AC14, AC19, AC20 | A18 |
| F11.01 | Non-admin refused; visitor asked to sign in | f11 AC1–AC3 | B10 |
| F11.02 | Open the admin view with every part | f11 AC4 | B11 |
| F11.03 | Set per-book prices per tier in rupees and dollars | f11 AC5–AC7 | B12 |
| F11.04 | Add, change, stop packs | f11 AC8 | B12 |
| F11.05 | Change the plan's price and allowance, or stop offering it | f11 AC9, AC10 | B12 |
| F11.06 | Set the free sign-up credits | f11 AC11, AC12 | B13 |
| F11.07 | Add or retire a preset image style | SPEC F11; f06 AC4 | B13 |
| F11.08 | List and search users by email or phone | f11 AC13 | B14 |
| F11.09 | Change a user's billing country | SPEC F11; f09 AC3 | B14 |
| F11.10 | Grant credits with a note | f11 AC20, AC21 | B14 |
| F11.11 | Open a book: order record, versions, validator record, downloads | f11 AC14; f04 AC29; f08 AC13; f02 AC29 | B15 |
| F11.12 | Return a rewrite's or check's credits | f11 AC22, AC25, AC34 | B15 |
| F11.13 | Refund a book (credits, money, or credits when too old) | f11 AC23–AC25, AC33 | B15 |
| F11.14 | Trigger a fix, saying what is wrong | f11 AC26 | B15 |
| F11.15 | See payments, refunds and credit movements | f11 AC15 | B16 |
| F11.16 | See a book's costs, itemised and totalled | f11 AC16 | B17 |
| F11.17 | See the overdue list | f11 AC17 | B18 |
| F11.18 | See the findings list | f11 AC18 | B19 |
| F11.19 | Edit the 27 disclaimer wordings; approve or edit translations | f11 AC28–AC31; f12 AC25, AC26 | B20 |
| F11.20 | Order, rewrite or check on the admin's own account with no payment | f11 AC19 | A08 |
| F11.21 | List every book of every user, search it, and open one (B15) | SPEC F11 step 2; f11 AC4, Data out | B14 |

## Not screens

Spec items that are not a user action and get no screen: pre-launch checks (f12 AC26a, AC27, AC28; f04 AC30); the
validator, layout and image rules themselves (f04, f05, f06: what the user sees of them is on A10, A12, A14); the
book pages and covers (the book themes, `p3-08` to `p3-12`); email and SMS wording (listed as the A18 catalogue).
F2.26 is not used: it merged into F11.20.
