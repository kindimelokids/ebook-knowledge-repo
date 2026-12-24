# Module map — the ebook generator app

> Which module owns which behaviour and which data, which calls between modules are allowed, and what the
> core-first launch needs. Phase 5 cards name modules from this map in `modules:`; Phase 6 code obeys it.
> Written for `p4-01-module-map`, 2026-12-23, by the architect session. Every choice here not traced to
> SPEC.md, a KICKOFF decision or HANDOFF §Decisions is the author's, listed in [Choices](#choices-this-map-makes).

## INDEX
1. [Modules](#modules) — before writing or planning any code: one responsibility, one interface, the data each owns
2. [Allowed calls](#allowed-calls) — before adding an import, an event or a job between two modules
3. [Flows to modules](#flows-to-modules) — when planning or testing one of F1-F12
4. [Account deletion](#account-deletion) — when a module gains a table or prefix, or when building F1's deletion
5. [Core-first slice](#core-first-slice) — when planning Phase 5's first slice, or what a later feature adds
6. [Ports the map does not decide](#ports-the-map-does-not-decide) — when choosing a vendor, or writing an adapter
7. [Boundary test](#boundary-test) — when a change seems to need two modules
8. [Rules every module keeps](#rules-every-module-keeps) — when reviewing code against the map
9. [Choices this map makes](#choices-this-map-makes) — the author's choices, for the reviewer and the owner
10. [Gaps](#gaps) — what no card covers yet

## Modules

A module is the directory `ebook-app/src/modules/<name>/` with one entry file `index.ts`, its public interface;
everything else in it is internal (`factory/standards/design-principles.md` §Module boundaries). Next.js keeps
route files in `app/` and lets project code live outside it, in `src/` ([Next.js, project structure][nx], read
2026-12-23). The rank orders the [allowed calls](#allowed-calls). Data is owned by exactly one module: each table, storage
prefix and job queue below appears in one row only, and a module's tables share a prefix no other module uses.

| Rank | Module | Responsibility (one sentence) | Public interface (`index.ts`) | Owns (tables · storage · queues) |
|---|---|---|---|---|
| 0 | `db` | Gives every module a connection, transactions and a migration runner, and owns no table. | `tx(fn)`, `query(sql, args)`, `migrate(moduleName, dir)` | nothing |
| 0 | `jobs` | Runs named background queues durably, with delays and resumable steps, behind the job-runner port. | `defineQueue(name, owner, handler)`, `enqueue(name, payload, {runAt?})`, `step(name, fn)`; the port deletes an entry's payload once it is done or abandoned (a requirement on `p4-06`) | nothing; each queue belongs to the module that defines it |
| 0 | `blob-store` | Stores and serves files under a prefix behind the storage port, and owns no prefix itself. | `put(prefix, key, bytes, {expiresInDays?})`, `get(prefix, key)`, `signedUrl(prefix, key, ttl)`, `remove(prefix, key)` | nothing; each prefix belongs to one module |
| 0 | `book-model` | Defines a book's structured content (from `architecture/book-schema.json`, `p4-02`), the four types' section lists and order, and validates content against them. | types `BookContent`, `Part`, `BookType`, `SectionList`; `validate(content)`, `sectionsOf(type)`, `pageRange(n) → [n, n+2]` | nothing |
| 0 | `languages` | Knows the nine languages (script, direction, allowed characters) and holds every word the app shows or sends, in all nine. | `LANGS`, `dir(lang)`, `badChars(text, lang)`, `t(key, lang, params)`, `sms(kind, lang, params) → {text, dltTemplateId}` | the message catalogue files, each SMS wording beside its DLT template id (ADR 0008) |
| 0 | `ui-kit` | Turns the Phase 3 design tokens into shared screen components. | components, `tokens` | the token files |
| 1 | `metering` | Records what each AI call, image and render cost, per book and per attempt. | `record(ref, kind, units, costMinor)`, `totalFor(bookId)`, `eraseUser(userId, bookIds)` (anonymises) | `metering_usage` |
| 1 | `catalog` | Holds what is for sale and at what price: tiers, per-book prices, packs, the plan, sign-up credits, and quotes a price. | `tier(id)`, `quote(userId, orderSpec, currency) → Quote` (stored with `userId`), `packs()`, `plan()`, `signUpCredits()`, setters for the admin, `eraseUser(userId, bookIds)` | `catalog_tiers`, `catalog_prices`, `catalog_packs`, `catalog_plan`, `catalog_quotes` |
| 1 | `messaging` | Sends one email or text, worded by `languages`, to a contact it is given, behind the messaging port, and keeps nothing once it is sent. | `send(contact, lang, kind, params)`; a text's words and DLT template id come from `languages.sms`, the DLT entity id and header from its own config | queue `messaging.send` (an entry holds the contact until it is sent, then is deleted) |
| 2 | `accounts` | Signs people in and out (sending codes and links through `messaging`), keeps their profile, app language, role and whether a deletion is waiting. | `signUp`, `signIn(method, proof)`, `handle(request) → Response` (the sign-in routes, ADR 0007), `session(req)`, `profile(userId)`, `setAppLanguage`, `isAdmin`, `users(filter)`, `setClosing(userId, on)`, `isClosing(userId)` (a deletion is waiting, f01 AC25), `eraseUser(userId, bookIds)`; event `UserSignedUp` | `accounts_users`, `accounts_identities`, `accounts_sessions`, `accounts_verifications`, `accounts_rate_limits`; queue `accounts.events` |
| 2 | `ai-text` | Sends a prompt to the text model chosen for a purpose and tier, and returns JSON and its usage, behind the text-AI port. | `complete({purpose, tier, prompt, schema, costRef}) → {json, usage}` | the routing table purpose × tier → model |
| 3 | `notifications` | Keeps a user's in-app notices and hands each email or text to `messaging` with the user's contact and app language, read when the notice is made. | `notify(userId, kind, params)`, `notices(userId)`, `markRead`, `eraseUser(userId, bookIds)` | `notifications_notices`, `notifications_sent` (kind and time, no address) |
| 3 | `ledger` | Keeps every user's credits: allowance and never-expiring credits, spends, returns and grants. | `balance(userId)`, `spend(userId, n, ref) → SpendId`, `returnSpend(SpendId)`, `addCredits(userId, n, source)`, `startAllowanceMonth`, `endAllowanceMonth`, `eraseUser(userId, bookIds)` (forfeits every credit) | `ledger_entries` |
| 3 | `content-policy` | Decides what may be written: the refused-topics list, the order-time topic check, and the disclaimer wording per kind and language. | `checkTopic(topic, lang) → {refused, reason?, kind?}`, `disclaimer(kind, lang, at)` (the wording in force at `at`, f04 AC12, D2), `setDisclaimer` (adds a dated wording, never overwrites) | `policy_refused_topics`, `policy_disclaimers` |
| 3 | `writer` | Writes and regenerates a book's parts as structured content, per type, from an order, a rewrite instruction or a fix request. | `outline(spec)`, `writePart(spec, partRef, feedback?)` | the prompt files |
| 3 | `layout` | Turns content into a printable document by the type's fixed template and theme, for each file format, and owns limits a theme sets. | `compose(content, format) → RenderInput`, `fieldLimits(type)` (the back-cover cap among them), `spineFrom(pages)` | the four templates, themes and fonts |
| 4 | `billing` | Takes and refunds money and runs the plan: payments, receipts, mandates, renewals, billing country, behind the payment port. | `pay(purpose, ref, Quote)`, `refund(paymentId)`, `subscribe`, `cancelPlan`, `closeAccount(userId)` (cancel every mandate, refund any plan payment confirmed later), `currencyFor(userId)`, `setBillingCountry`, `handleProviderEvent`, `payments(filter)`, `finalNoticeFacts(userId)` (an announced debit, a pending payment, the bank's refund time: f01 AC22, AC22a), `eraseUser(userId, bookIds)`; events `PaymentConfirmed`, `PaymentFailed` | `billing_payments`, `billing_refunds`, `billing_plans`, `billing_mandates`, `billing_country`; queues `billing.renewals`, `billing.events` |
| 4 | `images` | Makes, restyles and checks a book's images in its one style guide, behind the image-AI port, and keeps the preset styles and the image model per tier. | `styleGuide(bookId, presetId)`, `make(guide, prompt, costRef)`, `checkUpload(bytes)`, `restyle(upload, guide)`, `presets()`, `deleteForBook(bookId)`, `eraseUser(userId, bookIds)` | the routing table tier → image model; `images_presets`, `images_assets`, `images_guides`; storage `images/` |
| 4 | `validator` | Judges a draft or version: the free checks, the AI judge, the readability limits per level and language. | `freeChecks(content, pageCounts)`, `judge(content, parts?, costRef) → Report`, `reports(filter)`, `eraseUser(userId, bookIds)` | `validator_reports`, `validator_readability_limits` |
| 4 | `render` | Makes a file from a composed document and counts its pages, behind the renderer port. | `render(content, format) → {bytes, pages}` | nothing |
| 5 | `library` | Keeps every user's books, versions and version files, enforces the rules across versions, and serves downloads. | `createBook`, `addVersion(bookId, content, files, origin, madeFrom)` (refuses a version that breaks a [cross-version rule](#rules-every-module-keeps)), `version(id)`, `disclaimerOf(bookId)`, `list(userId)`, `download(versionId, format)`, `books(filter)`, `deleteBook`, `eraseUser(userId, bookIds)`, `replayErasures()` | `library_books`, `library_versions`, `library_files`; storage `library/`, its erasure records `library/erasures/`; queue `library.remake` |
| 6 | `generation` | Runs attempts to make content (an order, a preview, a rewrite, a check, a fix) to a caller's retry and deadline policy, and saves a passing result. | `start(jobSpec, policy{maxAttempts, lateAt, endAt}) → JobId`, `stop(JobId)` (no attempt starts or saves after the mark; `JobEnded` follows), `status(JobId)`, `eraseUser(userId, bookIds)`; events `JobLate`, `JobSucceeded`, `JobEnded` | `generation_jobs`, `generation_attempts`; queues `generation.attempts`, `generation.events` |
| 7 | `orders` | Takes an order from form to delivered or refunded: topic check, price, payment or credits, free previews, the order's deadlines and refunds. | `draft(form)`, `preview(orderId)`, `accept(orderId, payWith)`, `order(id)`, `notEnded(age)`, `running(userId)` (a preview counts only while being stopped, until its `JobEnded`), `stopPreviews(userId)`, `eraseUser(userId, bookIds)`, screens | `orders_orders`, `orders_previews` |
| 7 | `edits` | Changes a version the user owns: text edits, image swaps, paid rewrite with AI and paid check with AI. | `saveEdit(versionId, patch)`, `swapImage`, `rewrite(versionId, partRef, instructions)`, `check(versionId)`, `running(userId)`, `eraseUser(userId, bookIds)`, screens | `edits_requests` |
| 8 | `fixes` | Handles a fix request within its window, and the refund of a fix that fails. | `request(versionId, what)`, `adminFix(versionId)`, `windowOf(versionId)`, `notEnded(age)`, `running(userId)`, `eraseUser(userId, bookIds)`, screens | `fixes_requests` |
| 9 | `admin` | Gives the owner the admin view over prices, styles, users, books, payments, costs, fixes, refunds and disclaimers. | screens and actions, each guarded by `accounts.isAdmin`; `eraseUser(userId, bookIds)` (anonymises the log) | `admin_actions` (audit log) |
| 10 | `account-closure` | Deletes an account: shows what is given up, cancels the plan, waits for running work to end, then has every module erase it ([Account deletion](#account-deletion)). | `preview(userId)`, `close(userId)`, `cancel(userId)` (only while `waiting`), `replayErasures()`, screens | `closure_requests` (state `waiting` → `erasing`; the contact, language and final-notice facts until the last step); storage `closure/`, its erasure records `closure/erasures/`; queue `closure.steps` |
| 11 | `app` | Wires everything: route files, adapters chosen by configuration, event subscriptions; no behaviour of its own. | Next.js route files in `src/app/` | route files only |

## Allowed calls

**The rule:** a module may import only from modules of a **strictly lower rank**, and only through their
`index.ts`. Every arrow below points down, so no cycle can exist. A lower module tells a higher one about
something only by an **event** it publishes; the higher one subscribes (`app` wires it), so the dependency still
points down. Events go through `jobs`, at least once, on the publisher's own queue `<module>.events`; handlers
are idempotent.

| Module (rank) | May call | Subscribes to |
|---|---|---|
| `db`, `jobs`, `blob-store`, `book-model`, `languages`, `ui-kit` (0) | none | none |
| `metering` (1) | `db` | none |
| `catalog` (1) | `db` | none |
| `messaging` (1) | `languages`, `jobs` | none |
| `accounts` (2) | `messaging`, `languages`, `jobs` (its events), `db` | none |
| `ai-text` (2) | `metering` | none |
| `notifications` (3) | `accounts`, `messaging`, `languages`, `db` | none |
| `ledger` (3) | `accounts`, `catalog`, `db` | `accounts.UserSignedUp` (sign-up credits) |
| `content-policy` (3) | `ai-text`, `languages`, `db` | none |
| `writer` (3) | `ai-text`, `book-model`, `languages` | none |
| `layout` (3) | `book-model`, `languages` | none |
| `billing` (4) | `catalog`, `ledger`, `notifications`, `accounts` (`isClosing`), `jobs`, `db` | none |
| `images` (4) | `content-policy`, `blob-store`, `metering`, `book-model`, `db` | none |
| `validator` (4) | `ai-text`, `content-policy`, `layout` (template values, N5), `book-model`, `languages`, `db` | none |
| `render` (4) | `layout`, `metering`, `book-model` | none |
| `library` (5) | `render`, `images`, `content-policy` (order-time wording), `notifications` (file ready, F8), `ledger` (balance on the library screen), `jobs`, `blob-store`, `book-model`, `db` | none |
| `generation` (6) | `writer`, `images`, `validator`, `render`, `library`, `content-policy`, `metering`, `jobs`, `db` | none |
| `orders` (7) | `generation`, `library`, `images` (preset styles on the form), `billing`, `ledger`, `catalog`, `content-policy`, `notifications`, `accounts`, `db` | `billing.PaymentConfirmed`/`PaymentFailed`; `generation.*` for its own jobs |
| `edits` (7) | `generation`, `library`, `validator`, `render`, `images`, `layout`, `ledger`, `notifications`, `accounts` (`isClosing`), `book-model`, `db` | `generation.*` for its own jobs |
| `fixes` (8) | `orders`, `edits`, `generation`, `library`, `billing`, `ledger`, `notifications`, `accounts` (`isClosing`), `db` | `generation.*` for its own jobs |
| `admin` (9) | `accounts`, `catalog`, `images`, `billing`, `content-policy`, `ledger`, `orders`, `fixes`, `validator`, `metering`, `library`, `db` | none |
| `account-closure` (10) | `accounts`, `catalog`, `metering`, `messaging`, `notifications`, `ledger`, `billing`, `images`, `validator`, `library`, `generation`, `orders`, `edits`, `fixes`, `admin`, `blob-store`, `jobs`, `db` | none; its queue asks `running(userId)` of `orders`, `edits` and `fixes` until all are false |
| `app` (11) | every module's `index.ts` | wires all subscriptions |

Each `generation` job carries its owner (`orders`, `edits` or `fixes`); a subscriber acts only on its own jobs.

## Flows to modules

Owner first (it holds the flow's rules and data), then the modules that carry it. `+` = in the core-first slice.

| Flow | Owner | Carried by |
|---|---|---|
| F1 Sign up, sign in, delete | `accounts`+ | `ledger` (sign-up credits), `account-closure` (deletion: every data-holding module's `eraseUser`, [Account deletion](#account-deletion)), `messaging`+ (codes, links, resets) |
| F2 Order a book | `orders`+ | `catalog`+, `content-policy`+ (refusal, sensitive kind, disclaimer tick), `billing`+, `ledger`, `library`+ (`createBook`), `generation` (preview), `accounts`+ |
| F3 Generate, with progress | `orders`+ (deadlines, delay notice, refunds) | `generation`+ (attempts, stop at the end), `writer`+, `images`+, `validator`+, `render`+, `library`+, `notifications`+, `billing`+/`ledger` (refunds) |
| F4 Validate | `validator`+ | `generation`+ (2 regenerations per part inside an attempt; adds the disclaimer page), `content-policy`+ (wording), `ai-text`+ |
| F5 Lay out by type | `layout`+ | `book-model`+ (sections and order), `render`+ |
| F6 Images | `images`+ | `generation`+, `edits` (swaps), `content-policy`+ (refused uploads) |
| F7 Edit | `edits` | `library`, `render` (live page count), `validator`, `generation` (rewrite, check), `ledger`, `images`, `layout` (field caps) |
| F8 Library, downloads | `library`+ | `render`+ (remake a missing file from stored content, C2, on `library.remake`), `notifications`+ (file ready), `blob-store`+ |
| F9 Pay | `billing`+ (per book in the core) | `ledger` (packs, allowance), `catalog`+, `notifications`+ (receipts, the 24-hour renewal notice, C7) |
| F10 Fix or refund | `fixes` | `orders` (delivery date, payment), `edits` (rewrite windows), `generation`, `billing`, `ledger`, `notifications` |
| F11 Admin | `admin`+ (prices, not-ended list, cost per book, refunds, disclaimer wording) | `catalog`+, `metering`+, `orders`+, `billing`+, `content-policy`+, `validator`+, `images`, `ledger`, `fixes`, `accounts`+ |
| F12 Languages | `languages`+ (English, Hindi first) | `layout`+ (fonts per script, right-to-left), `validator`+ (characters, readability limits), `accounts`+, `notifications`+, `messaging`+ |

## Account deletion

F1 deletes "the account, books, files and credits", keeping "only the payment records the law requires"
(SPEC F1, R14, R48); afterwards the admin finds "no user, book, file or credit balance of it" and nothing that
leads to its books (feature-01 AC23, AC28-AC30). **How:** every module that holds a user's or a book's data
has `eraseUser(userId, bookIds)`, idempotent; `account-closure` (rank 10) calls them, so every call points down.
`close` writes the `closure_requests` row (`waiting`) and enqueues `closure.steps`; a sweep of that queue restarts
any row whose steps are not done. Each step is its own `jobs.step`, in order, and first stops if the row is cancelled:
1. `accounts.setClosing(userId, true)`: `orders`, `billing`, `edits`, `fixes` read `isClosing` and refuse new work (AC25).
2. `billing.closeAccount` (AC21). 3. `orders.stopPreviews` (AC24): nothing is charged or returned, and the preview
   counts in `orders.running` until its `JobEnded`, so no attempt saves after the erase begins (AC23, AC30).
4. Wait until `running(userId)` is false in `orders`, `edits` and `fixes` (AC24). Until then `cancel` may move the
   row from `waiting` to cancelled and clear the flag (AC27).
5. Read the contact and language (`accounts.profile`), the book ids (`library.books`) and `billing.finalNoticeFacts`
   (the final message's AC22, AC22a text); then, in one `db.tx` on its own row, a compare-and-set moves it from
   `waiting` to `erasing` and stores them, so a racing `cancel` wins or loses whole; after it `cancel` is refused.
6. Write `closure/erasures/<closureId>.json` (user and book ids only, expires after 8 days, ADR 0006 proposed).
7. `eraseUser` on `fixes`, `edits`, `orders`, `generation`, `library`, `validator`, `images`, `metering`, `ledger`,
   `billing`, `catalog`, `notifications`, `admin`, `accounts`.
8. `messaging.send` the final message from the row (AC28); then erase the row, the last copy of the contact.

A refund notice made by the last failing work (AC26) was handed to `messaging`, with its contact, before that
work counted as ended, so it is still sent; `jobs` deletes each sent entry's payload. After a database restore,
before the app serves a request, the runbook calls `account-closure.replayErasures()` and
`library.replayErasures()`, which repeat the idempotent erasures for every record still stored (ADR 0006).

Every item §Modules lists as owned, checked:

| Owned item | At deletion | Why |
|---|---|---|
| `accounts_users` (with the closing flag), `accounts_identities`, `accounts_sessions`, `accounts_verifications` | erased | AC23 (signed out everywhere), AC29 (no account found) |
| `accounts_rate_limits` | rows keyed by the user or its contact erased; the rest expire with their window | AC30; ADR 0007 (proposed) |
| `catalog_quotes` | the user's erased, found by `userId` | AC30 |
| `catalog_tiers`, `_prices`, `_packs`, `_plan`; `policy_refused_topics`, `policy_disclaimers`; `images_presets`; `validator_readability_limits`; prompt, template, theme, catalogue, token and both routing files | nothing to erase | admin or product data; no user or book in them |
| `metering_usage` | anonymised: user and book removed, cost and date kept | AC30; the owner's cost totals stay right (author's choice) |
| `notifications_notices`, `notifications_sent` | erased (neither holds an address) | AC28: no address or number kept |
| queue `messaging.send` | an entry holds a contact only until it is sent, then is deleted | AC26 (a refund notice still arrives), AC28 (nothing kept after) |
| `ledger_entries` | erased | AC19, AC23, AC26: credits given up and deleted; whether forfeiting is lawful: `UNVERIFIED`, for a lawyer (research Q41) |
| `billing_payments`, `billing_refunds` | **kept**, with the link to orders and books and the user's contact removed | the payment records the law requires (SPEC F1; AC19, AC28, AC30). Which records, and how long: `UNVERIFIED`, for a lawyer (feature-01 §Out of scope; SPEC §Left to Phase 4) |
| `billing_mandates` | cancelled (AC21); only the provider's mandate and payment ids kept, inside the kept payment record | AC22, AC22a: a debit taken or confirmed later is refunded at once |
| `billing_plans`, `billing_country` | erased | AC23 |
| `images_assets`, `images_guides`, storage `images/` | erased | AC23 (uploads and generated images are the book's files) |
| `validator_reports` | erased | AC30: no sensitive finding of the book left for the admin (R36) |
| `library_books`, `library_versions`, `library_files`, storage `library/` | erased | AC23; AC29: a download fails |
| `generation_jobs`, `generation_attempts` | erased | AC30: they hold topics and instructions |
| `orders_orders`, `orders_previews`, `edits_requests`, `fixes_requests` | erased | AC30: they hold topics, instructions and complaints |
| `admin_actions` | anonymised: user and book removed, the action and date kept | AC30 (author's choice: the owner keeps a record of grants and refunds) |
| `closure_requests` | erased, as the last step, contact, language and final-notice facts with it | AC28, AC29: nothing but payment records remains |
| storage `closure/`, `closure/erasures/`, `library/erasures/` | records hold ids only and expire by themselves after 8 days | ADR 0006 (proposed): a restore cannot bring an erased user or book back; lawful for 8 days: `UNVERIFIED`, its LQ2 |
| every other queue (`*.events`, `billing.renewals`, `generation.attempts`, `library.remake`, `closure.steps`) | entries carry ids, never content or addresses; a step for an erased id does nothing | AC24: running work has ended before erasure |

## Core-first slice

The owner's slice (HANDOFF §Decisions, 2026-12-23): **order, pay, download the PDF, in English and Hindi**;
the rest follows to the same standard. Which modules and how much of each that needs is the author's reading,
for Phase 5 to plan from; the owner has not ruled on it.

| Module | In the core | What a later feature adds to it |
|---|---|---|
| `db`, `jobs`, `blob-store`, `book-model`, `ui-kit`, `metering`, `ai-text`, `writer` | all of it | nothing but new purposes or parts when a feature needs them |
| `validator` | free checks, AI judge, readability limits for English and Hindi | F12: limits for the other seven; F7: judging only a rewritten part |
| `languages` | English and Hindi: scripts, characters, every message | F12: the other seven languages, Urdu right to left (Urdu's native reader before it ships, owner 2026-12-23) |
| `accounts` | email link and Google sign-in, app language, admin role | F1: password and phone with one-time code |
| `catalog` | tiers, per-book prices in ₹ and $, quotes | F9: packs, the plan, sign-up credits |
| `messaging` | email | F1/F3: text messages for phone-only accounts |
| `notifications` | in-app notices; email through `messaging` | nothing |
| `content-policy` | refused topics, topic check, dated disclaimer wording (C6 applies from the first sale) | nothing |
| `layout`, `render` | the four types' screen PDF | F8: print-ready interior, wrap cover, EPUB (reflowing and fixed) |
| `images` | generated images in one style guide; preset styles; image model per tier | F6: uploads, restyle, "keep original"; F7: paid swaps |
| `billing` | per-book payment, refund, receipt, billing country | F9: packs, the plan, mandates, renewals |
| `library` | list, versions with the cross-version rules, download of the screen PDF, file remake | F8: delete a book; more formats; F1: the credit balance on the library screen (from `ledger`) |
| `generation` | order jobs | previews, rewrite, check and fix jobs |
| `orders` | form, topic check, quote, pay, deadlines, delay notice, refund | F2: free previews; paying with credits |
| `admin` | prices, not-ended orders, cost per book, refunds, disclaimer wording | F11: users, credits, fixes, styles, sensitive findings |
| `ledger`, `edits`, `fixes`, `account-closure` | not in the core | F9, F7, F10, F1 deletion |
| `app` | the routes of the above | the routes of each later feature |

## Ports the map does not decide

Each port is an interface in vendor-neutral types, declared and implemented by **one** module; its adapters
live inside that module (`<module>/adapters/<vendor>/`) and are never exported. Every port has a fake for tests.
The web app's hosting is not a port: Next.js on Vercel is locked (SPEC C1, KICKOFF §3).

| Port | Declared in | What the core sees | Decided by | Evidence |
|---|---|---|---|---|
| Job runner (long jobs beyond one request) | `jobs` | queues, delays, resumable steps | `p4-06` → `adr/0002-hosting-and-jobs.md` | `p4-07`; research R1 (`pdf-rendering` C1.1, C9.2) |
| Where rendering runs | `render` | `render(content, format)` | `p4-06` (its AC1 "the render service") | `p4-07`, research R2 |
| Render engine (PDF; EPUB later) | `render` | the same | `p4-13` (ADR 0003) | `p4-03`, `p4-04`, `p4-07`, `p4-10` |
| Payment provider | `billing` | `pay`, `refund`, mandates, provider events | `p4-05` → `adr/0001-payment-provider.md` | research R5; owner: individual seller (2026-12-23) |
| Text AI provider and models per tier | `ai-text` | `complete(...) → {json, usage}` | `p4-14` (ADR 0004) | `p4-08` (cost, quality); `p4-11` uses it |
| Image AI provider and image model per tier | `images` | `make`, `restyle`, `checkUpload` | `p4-15` (ADR 0005) | `p4-09` |
| File storage | `blob-store` | `put`, `get`, `signedUrl` | `p4-16` (ADR 0006) | none |
| Database | `db` | `tx`, `query`, `migrate` | `p4-16` (ADR 0006) | none |
| Sign-in (Google, email link, phone code) | `accounts` | `signIn(method, proof)` | `p4-17` (ADR 0007) | none |
| Email and text messages | `messaging` | `send(contact, lang, kind, params)` | `p4-18` (ADR 0008) | none |

## Boundary test

One user-visible behaviour change, the one module it touches. A row needing two modules would be a High
finding against this map.

| Behaviour change | Module |
|---|---|
| A theme's body type size, or the spine text threshold of 80 pages | `layout` |
| The back-cover description's character cap (owner 2026-12-23: sized to the theme's type) | `layout` (`fieldLimits`; `edits` reads it, the schema points to it) |
| A type's section order, or which extras it takes | `book-model` |
| The order's 3 retries, its 30-minute delay notice, or its 24-hour end | `orders` (passes the policy to `generation`) |
| 3 free previews a month | `orders` |
| The 7-day fix window | `fixes` |
| A rewrite's 5-minute notice or its 3 retries | `edits` |
| Readability limits for one level and language, or what the AI judge scores | `validator` |
| Add a refused topic; change the disclaimer wording | `content-policy` |
| The Hindi wording of any screen or message, or an SMS's wording with its DLT template id | `languages` |
| The text model used by Basic | `ai-text` |
| The image model used by Basic | `images` |
| A rule across a book's versions (same profile, numbering, `madeFrom`, a kept disclaimer page, a kind raced in) | `library` |
| Which disclaimer wording a book ordered on a given date carries | `content-policy` |
| When a deletion starts or stops waiting, and stopping its free previews | `account-closure` |
| Basic's image count or maximum pages | `catalog` |
| What a failed renewal does to the plan | `billing` |
| Whether pack credits may expire (Q41, a lawyer) | `ledger` |
| The order form's fields or their layout | `orders` |
| The library list, or remaking a missing file | `library` |

**What is not one module, on purpose.** Adding a tenth language touches `languages`, `layout` (a font) and
`validator` (readability limits): it is a new feature, and the nine are fixed in v1. A fifth book type is out of
scope (SPEC §Scope), so no plugin system is built for it (`design-principles.md` §No premature abstraction).
A new message or screen touches its feature module and `languages`, because all wording lives in one place.

## Rules every module keeps

1. No import of another module's internal files; only `index.ts`. Checked by the code reviewer against this map.
2. A module reads and writes only its own tables and storage prefix; no SQL across modules, no shared table.
   Its migrations live in its own folder and are run by `db.migrate`.
3. A vendor SDK type never appears in an `index.ts`; vendor code stays in `<module>/adapters/`.
4. Model calls, the network and the clock are injected, so tests run on fakes (`design-principles.md`
   §Determinism over cleverness).
5. Money is `{minor, currency: 'INR' | 'USD'}`; a price is charged as quoted (`catalog_quotes`, R7).
6. A version's structured content is the source of truth; its files can always be remade from it (C2).
   **Cross-version rules**, all `library.addVersion`'s, which refuses a version that breaks one. Each is checked
   against **all** the book's versions in `library_versions`, never against `madeFrom` alone: every version's
   `profile` equals version 1's; `library` gives the number, the book's highest plus one, so numbers have no gap;
   `madeFrom` is any version of the same book (always numbered lower). **Once any version of the book has had a
   disclaimer page, every later version carries one, with every kind and wording any version had** (f04 AC27,
   f07 AC15), whatever `madeFrom` holds: an edit of V1 made after rewrite V2 added the page keeps it. A kind added
   for the first time carries `content-policy.disclaimer(kind, lang, profile.orderedAt)` (f04 AC12, D2).
   `library.disclaimerOf(bookId)` returns the book's kinds and wordings so far, so `generation` and `edits` put the
   page in before they call `addVersion` (`book-schema.md` §What the schema does not check). `addVersion` checks
   under a lock on the book's row. **If another job added a kind meanwhile**, `addVersion` itself adds the missing
   kinds with their wordings, re-renders through `render` and re-counts, under the same lock; this is not a failed
   attempt. A rewrite still ends as its own version made from V (f07 AC19): only the page is added (f04 AC27). Only
   if the count then leaves N to N+2 does it refuse, with the count: a rewrite or fix regenerates the parts it may
   change in the same attempt, and fails it if it cannot (f10 AC11, AC18); a user's save is refused (f07 AC12).
7. A change to a public interface here, or a new module, is a change to this map, reviewed as one.
8. A new table, storage prefix or queue gets its row in [Account deletion](#account-deletion), and an `eraseUser` when it holds a user's or a book's data.

## Choices this map makes

None of these is the owner's; each is the author's (A1-A7 p4-01, 2026-12-23; A8-A10 p4-01.m1, A11 p4-01.m2, 2026-12-24) and open to review.

- **A1** Modules under `src/modules/`, routes under `src/app/` only, as Next.js allows ([nx]).
- **A2** All wording in nine languages in `languages`, so the Hindi native reader (owner 2026-12-23) reviews one place.
- **A3** Ranks and events instead of mutual calls, so no cycle can form.
- **A4** Retries and deadlines are the caller's policy; `generation` only enforces them, and stops attempts at the end.
- **A5** The back-cover cap's value lives in `layout`, because the owner tied it to the theme's type size; the book
  schema (`p4-02`) names the field and points here for the number.
- **A6** The core reading of the owner's slice (the table above): per-book payment only, the screen PDF only,
  generated images only, no previews, edits, fixes, credits or account deletion. Whether account deletion must
  exist at launch is a legal question no research covered (`UNVERIFIED`), for the owner or a lawyer.
- **A7** Cost per book is recorded in its own module, `metering`, so that N1 can be checked at launch.
- **A8** `messaging` (rank 1) sends and keeps nothing, so `accounts` can send sign-in messages and wording stays in
  `languages`; `notifications` (rank 3) keeps notices. Beat: notices in `accounts` (two reasons to change).
- **A9** The deletion-waiting flag lives in `accounts`, which every refusing module may read; the progress stays in
  `closure_requests`. Beat: an event to each module (four copies of one fact).
- **A10** `library` owns the cross-version rules: it holds the versions. Beat: `book-model` (sees one version only).
- **A11** `addVersion` completes a page raced by another job's new kind (rule 6), so one module holds that policy.
  Beat: each caller re-reads and retries (two modules); failing the attempt (the user pays for a race).

## Gaps

- No ADR is accepted on 2026-12-24. ADRs 0006-0008 are `proposed`; their adapter details here (erasure records,
  `handle`, DLT ids) follow them as proposed. ADR 0001 names this map's `billing` `payments`: one name must win.
- `p4-02`, `p4-11` and `p4-12` add files to `architecture/` but do not list `architecture/INDEX.md` in `modules`.

[nx]: https://nextjs.org/docs/app/getting-started/project-structure
