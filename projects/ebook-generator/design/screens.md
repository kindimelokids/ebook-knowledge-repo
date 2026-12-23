# Screens — every screen, every user action, every state

> The list the three direction cards draw and a reviewer walks. Behaviour comes from the signed-off spec
> (`specs/SPEC.md`, `GLOSSARY.md`, `features/feature-01` to `feature-12`); nothing here is new behaviour.
> Written by `p3-01-screen-inventory`, 2026-12-23. Each source reads `f07 AC12` = feature-07, criterion 12.

## INDEX
1. [Cross-cutting rules](#cross-cutting-rules) — states, Urdu, phone-only, roles; read first
2. [Screen register](#screen-register) — the 38 screens, Part A and Part B
3. [Actions](#actions) — every user action, its source, its one screen: the checklist to tick, in [screens-actions.md](screens-actions.md)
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
| B14 | Admin users and books | admin | F11 | [part B](screens-part-b.md#b14-admin-users-and-books) |
| B15 | Admin book | admin | F11 | [part B](screens-part-b.md#b15-admin-book) |
| B16 | Admin payments and credits | admin | F11 | [part B](screens-part-b.md#b16-admin-payments-and-credits) |
| B17 | Admin costs | admin | F11 | [part B](screens-part-b.md#b17-admin-costs) |
| B18 | Admin overdue list | admin | F11 | [part B](screens-part-b.md#b18-admin-overdue-list) |
| B19 | Admin findings list | admin | F11 | [part B](screens-part-b.md#b19-admin-findings-list) |
| B20 | Admin disclaimer wording | admin | F11, F12 | [part B](screens-part-b.md#b20-admin-disclaimer-wording) |

## Actions

The 184 user actions, F1.01 to F12.08, each with its source and its one screen, are in
[screens-actions.md](screens-actions.md) (split from this file to keep it within 300 lines). Five are absences.

## Not screens

Spec items that are not a user action and get no screen: pre-launch checks (f12 AC26a, AC27, AC28; f04 AC30); the
validator, layout and image rules themselves (f04, f05, f06: what the user sees of them is on A10, A12, A14); the
book pages and covers (the book themes, `p3-08` to `p3-12`); email and SMS wording (listed as the A18 catalogue).
F2.26 is not used: it merged into F11.20.
