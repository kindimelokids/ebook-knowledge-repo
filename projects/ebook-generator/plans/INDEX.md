# plans/ — INDEX

> Phase 5: one plan per feature file, each a phase table of build cards, the module exclusivity map that lets them run
> side by side, and the account of every known-issues entry the plan loaded. Planned core first (owner 2026-12-23).

| # | File | Read it when | Planning card | Lines |
|---|---|---|---|---|
| 1 | [feature-02-order.md](feature-02-order.md) | You build, review or reorder an order card (`p6-f02-…`), or plan a feature whose cards touch `orders`, `catalog`, `content-policy`, `ai-text`, `metering`, `db`, `jobs`, `billing`, `accounts`, `languages`, `ui-kit` or `app` | `p5-01-plan-f02-order` | 178 |
| 2 | [feature-03-generation.md](feature-03-generation.md) | You build, review or reorder a generation card (`p6-f03-…`), build `p6-f02-13` to `-15` (its §Generation interface), or plan a feature whose cards touch `generation`, `writer`, `book-model`, `validator`, `layout`, `render`, `images`, `library`, `blob-store`, `notifications`, `messaging` or `accounts` | `p5-02-plan-f03-generation` | 226 |
| 3 | [feature-01-accounts.md](feature-01-accounts.md) | You build, review or reorder a sign-in card (`p6-f01-…`), build against `accounts` (its §Accounts interface: `session`, `profile`, `isAdmin`, `UserSignedUp`), or plan a feature whose cards touch `accounts`, `messaging`, `languages`, `ui-kit`, `orders` or `app` | `p5-07-plan-f01-accounts` | 197 |
| 4 | [feature-09-payments.md](feature-09-payments.md) | You build, review or reorder a payment card (`p6-f09-…`), build `p6-f02-13` or `-15` (its §Billing interface), or plan a feature whose cards touch `billing`, `jobs`, `catalog`, `orders`, `languages` or `app` (the admin's refunds and billing country: `p5-09`) | `p5-05-plan-f09-payments` | 193 |
| 5 | [feature-11-admin.md](feature-11-admin.md) | You build, review or reorder an admin card (`p6-f11-…`), build against its §Admin interface (`admin.guard`, `admin.act`, `catalog.setTier`, `orders.adminRefund`, `orders.notEnded`, `metering.itemsFor`, `billing.refundableNow`), or plan a feature whose cards touch `admin`, `catalog`, `orders`, `billing`, `metering`, `languages`, `ui-kit` or `app` | `p5-09-plan-f11-admin` | 208 |
